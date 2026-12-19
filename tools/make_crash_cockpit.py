"""
make_crash_cockpit.py  -  make the time-shifted cockpit copy for the crash runs.
                          RUN ON THE PC, NOT ON THE HPC.

Usage (from the repo root):
    python tools/make_crash_cockpit.py

Reads   Generic_cockpit_Dyna_ver12/Generic_cockpit_R12_50M.key   (repo cockpit)
        DOE_front_M50/crash/base/Generic_cockpit_front_50M_crash.key  (TREST)
Writes  Generic_cockpit_Dyna_ver12/Generic_cockpit_R12_50M_crash.key  (all crash runs)

Run it again whenever Generic_cockpit_R12_50M.key or TREST changes.

The crash run starts with a rest phase of TREST ms (belt and body settle in);
the pulse starts at TREST. So every curve "something versus crash time" is
shifted by TREST:
  1. OFFA (abscissa offset, field 5 of the curve card) is set, and
  2. one point (value 0) is added in front, so the curve is defined from t = 0.
LS-DYNA computes  time = SFA * (value + OFFA).
  pulse curves 9990002-07: SFA = &DUR  -> OFFA = &TSHD (= TREST/DUR, a parameter
                           in Generic_cockpit_front_50M_crash.key, so a DOE change of DUR stays right);
                           front point at -1 (x DUR), before t = 0 for DUR >= TREST
  frontal intrusion 9990008: SFA = 1    -> OFFA = TREST
  lateral intrusion 9990106: SFA = 1000 -> OFFA = TREST/1000
One more change: the seat foam hourglass card 1010600 (cushion and backrest) is
set to type 6, QM 0.5 (original: type 1, QM 0.15). See HG_NEW below.
Nothing else in the cockpit file is touched. The trigger times are shifted by
parameters in Generic_cockpit_front_50M_crash.key (FTRIGG = FTRIG0 + TREST, PTTRIGG, S_TRIGG).
"""
import glob
import os

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = os.path.join(REPO, "Generic_cockpit_Dyna_ver12", "Generic_cockpit_R12_50M.key")
DST = os.path.join(REPO, "Generic_cockpit_Dyna_ver12", "Generic_cockpit_R12_50M_crash.key")


def read_trest(path):
    with open(path) as fp:
        return [float(l.split()[2]) for l in fp if l.split()[:2] == ["R", "TREST"]][0]


# TREST must be the same in every variant: the intrusion shift is a number here
TREST = read_trest(os.path.join(REPO, "DOE_front_M50", "crash", "base", "Generic_cockpit_front_50M_crash.key"))
for f in glob.glob(os.path.join(REPO, "DOE_front_M50", "crash", "*", "Generic_cockpit_front_50M_crash.key")):
    assert read_trest(f) == TREST, f"TREST differs in {f}"
print(f"TREST = {TREST} ms")
SHIFT = {c: "&TSHD" for c in range(9990002, 9990008)}   # pulse: SFA = DUR -> TREST/DUR
SHIFT[9990008] = TREST                                     # frontal intrusion, SFA = 1
SHIFT[9990106] = TREST / 1000.0                            # lateral intrusion, SFA = 1000
FRONT = -1.0                      # pulse curves: extra point at -1 (x DUR)

# Seat foam hourglass control. Type 1 (viscous) took about as much energy as the
# foam itself; type 6 (stiffness form) with QM 0.5 - 1.0 is the LS-DYNA manual's
# advice for foam (*HOURGLASS, Remark 4). Only for the crash: the seat is rigid
# in the settle.
HG_OLD = "   1010600         1      0.15"
HG_NEW = "   1010600         6       0.5"
hg_done = 0

done = set()
pending = None                    # OFFA of the curve whose first point comes next
key = None
with open(SRC, "r", errors="replace", newline="") as fi, open(DST, "w", newline="") as fo:
    for line in fi:
        body = line.rstrip("\r\n")
        eol = line[len(body):]
        if body.startswith("*"):
            key = body.split()[0].upper()
        elif body.startswith("$"):
            pass
        elif pending is not None:                      # first point of a shifted curve
            a, o = float(body[0:20]), float(body[20:40])
            assert a == 0.0 and o == 0.0, f"curve does not start at (0,0): {body}"
            first = FRONT if isinstance(pending, str) else -pending
            fo.write(f"{first:20.6f}{0.0:20.1f}" + eol)      # extra point in front
            pending = None
        elif key in ("*DEFINE_CURVE", "*DEFINE_CURVE_TITLE") and body[0:10].strip().isdigit():
            cid = int(body[0:10])
            if cid in SHIFT and cid not in done and len(body.split()) >= 3 and len(body) > 40:
                off = SHIFT[cid]
                txt = f"{off:<10s}" if isinstance(off, str) else f"{off:10.4g}"
                line = body[:40] + txt + body[50:] + eol               # field 5 = OFFA
                pending = off
                done.add(cid)
                print(f"curve {cid}: OFFA = {off}")
        if key == "*HOURGLASS_TITLE" and body.startswith(HG_OLD):
            fo.write("$ >>> was type 1, QM 0.15" + eol)
            line = HG_NEW + body[len(HG_OLD):] + eol
            hg_done += 1
            print("hourglass 1010600: type 6, QM 0.5")
        fo.write(line)

assert hg_done == 1, f"seat foam hourglass card changed {hg_done} times"
missing = set(SHIFT) - done
assert not missing, f"curves not found: {missing}"
print("written:", os.path.normpath(DST))
