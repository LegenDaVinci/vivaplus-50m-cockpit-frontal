"""
make_settled.py  -  turn the dynain of the settle into the start state of the
                    crash runs.   RUN ON THE PC, NOT ON THE HPC.

Usage (from the repo root):
    python tools/make_settled.py                   reads DOE_front_M50/settle/dynain_geo, dynain_ini
    python tools/make_settled.py trial.            reads .../settle/trial.dynain_geo, ... (1 ms trial)
    python tools/make_settled.py "" D:/some/folder reads the dynain from another folder

Reads
    dynain_geo   nodes (all nodes of the model, NDFLAG = 1) + elements
    dynain_ini   stresses / strains of the occupant (springback part set =
                 the 1126 occupant parts)
    (if LS-DYNA wrote one single file "dynain" instead, that one is used)

Writes into vivaplus/model/50M-settled/  (used by every crash run)
    vivaplus_50M-settled_nodes.k   settled positions of all occupant nodes
                                   (global position, IDs >= 10 000 000)
    vivaplus_50M-settled_state.k   stresses and strains (*INITIAL_...) of the occupant

Occupant joints: the two nodes of each VIVA+ joint are moved to their common
midpoint (they drift apart by micrometres during the settle, and LS-DYNA refuses
non-coincident joint nodes when it reads the model).
The vehicle and the belt are not handed over: they are rigid / locked in the
settle and the crash reads the original files.
"""
import os
import sys

HBM_OFFSET = 10_000_000          # occupant node IDs are >= this (ID offset of *INCLUDE_TRANSFORM)
REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SETTLE = sys.argv[2] if len(sys.argv) > 2 else os.path.join(REPO, "DOE_front_M50", "settle")
OUT = os.path.join(REPO, "vivaplus", "model", "50M-settled")
VIVA_JOINTS = os.path.join(REPO, "vivaplus", "model", "common", "vivaplus-joints.k")

# keywords of the dynain file that are copied to vivaplus_50M-settled_state.k
KEEP = ("*INITIAL_STRESS", "*INITIAL_STRAIN")
# *REFERENCE_GEOMETRY (written when RFLAG=1) is NOT copied: it holds the node
# positions from BEFORE settling. Mixed with the settled positions it turned
# 30 593 elements inside out in a crash run (Error 30073). RFLAG = 0 in the settle.


def read_dynain(paths, state_file):
    """Read the dynain file(s). Returns {node id: (x, y, z)}.
    *NODE blocks are collected, KEEP keywords are copied to state_file,
    everything else (elements, sets, ...) is dropped. Prints what it found."""
    nodes = {}
    found = {}                    # keyword -> [number of data lines, action]
    key, action = None, "drop"
    for path in paths:
        with open(path, "r", errors="replace") as f:
            for line in f:
                if line.startswith("*"):
                    key = line.split()[0].upper()
                    if key == "*NODE":
                        action = "node"
                    elif key.startswith(KEEP):
                        action = "keep"
                        state_file.write(line)
                    else:
                        action = "drop"
                    found.setdefault(key, [0, action])
                    continue
                if key is None:
                    continue
                if action == "keep":
                    state_file.write(line)
                if line.startswith("$"):
                    continue
                found[key][0] += 1
                if action == "node":
                    if "," in line:                      # free format
                        p = line.split(",")
                        nid, xyz = int(p[0]), tuple(float(v) for v in p[1:4])
                    else:                                # fixed format I8, 3 x 16
                        nid = int(line[0:8])
                        xyz = (float(line[8:24]), float(line[24:40]), float(line[40:56]))
                    nodes[nid] = xyz
    print("\nContent of the dynain file(s):")
    for k, (n, a) in found.items():
        print(f"  {k:45s} {n:10d} lines   -> {a}")
    return nodes


def joint_node_pairs(path, offset):
    """Node pairs of every *CONSTRAINED_JOINT_... (not STIFFNESS) in a VIVA+ file.
    A joint ties node N1 to N2 (and N3 to N4, N5 to N6). LS-DYNA requires each pair
    to be at the same position when the model is read ("Error 20065: nodes NOT
    coincident"). During settling the pairs drift apart by a few micrometres."""
    pairs, key, line_no = [], None, 0
    with open(path, "r", errors="replace") as f:
        for line in f:
            if line.startswith("$"):
                continue
            if line.startswith("*"):
                key = line.split()[0].upper()
                line_no = 0
                continue
            if not key or not key.startswith("*CONSTRAINED_JOINT") or "STIFFNESS" in key:
                continue
            line_no += 1
            if line_no == 2:                      # card 1 = ID + title, card 2 = nodes
                n = 2 if "SPHERICAL" in key else 6
                ids = [int(line[i:i + 10]) for i in range(0, 10 * n, 10) if line[i:i + 10].strip()]
                ids = [i + offset for i in ids if i > 0]
                pairs += [(ids[i], ids[i + 1]) for i in range(0, len(ids) - 1, 2)]
    return pairs


def main():
    prefix = sys.argv[1] if len(sys.argv) > 1 else ""     # "trial." for the trial run
    geo = os.path.join(SETTLE, prefix + "dynain_geo")
    ini = os.path.join(SETTLE, prefix + "dynain_ini")
    one = os.path.join(SETTLE, prefix + "dynain")
    if os.path.isfile(geo) and os.path.isfile(ini):
        paths = [geo, ini]
    elif os.path.isfile(one):
        paths = [one]
    else:
        sys.exit(f"ERROR: no dynain_geo + dynain_ini (or dynain) found in {SETTLE}")
    print("Reading:", ", ".join(os.path.basename(p) for p in paths))
    os.makedirs(OUT, exist_ok=True)

    # 1) occupant state + all settled node positions
    with open(os.path.join(OUT, "vivaplus_50M-settled_state.k"), "w", newline="\n") as st:
        st.write("*KEYWORD\n$ Occupant stresses/strains after settling.\n"
                 "$ Made by tools/make_settled.py from the dynain of the settle.\n")
        nodes = read_dynain(paths, st)
        st.write("*END\n")
    if not nodes:
        sys.exit("ERROR: no *NODE data found in the dynain file(s)")

    # 2) occupant nodes
    #    first put the two nodes of every joint back on the same point (their midpoint)
    pairs = joint_node_pairs(VIVA_JOINTS, HBM_OFFSET)
    gap_max = 0.0
    for a, b in pairs:
        pa, pb = nodes[a], nodes[b]
        gap_max = max(gap_max, sum((u - v) ** 2 for u, v in zip(pa, pb)) ** 0.5)
        mid = tuple((u + v) / 2 for u, v in zip(pa, pb))
        nodes[a] = nodes[b] = mid
    print(f"\nJoints: {len(pairs)} node pairs put on their midpoint (largest gap was {gap_max:.4f} mm)")
    hbm = sorted(n for n in nodes if n >= HBM_OFFSET)
    with open(os.path.join(OUT, "vivaplus_50M-settled_nodes.k"), "w", newline="\n") as f:
        f.write("*KEYWORD\n$ Settled positions of all VIVA+ nodes (global coordinates, IDs already\n"
                "$ offset by 10 000 000). Made by tools/make_settled.py.\n*NODE\n")
        for n in hbm:
            x, y, z = nodes[n]
            f.write(f"{n:8d}{x:16.9E}{y:16.9E}{z:16.9E}\n")
        f.write("*END\n")
    zs = [nodes[n][2] for n in hbm]
    print(f"\nOccupant: {len(hbm)} nodes written (z from {min(zs):.1f} to {max(zs):.1f} mm)")
    print(f"Other nodes in dynain (vehicle, belt, helper; not used): {len(nodes) - len(hbm)}")
    print(f"\nDone. Files are in {os.path.normpath(OUT)}")


if __name__ == "__main__":
    main()
