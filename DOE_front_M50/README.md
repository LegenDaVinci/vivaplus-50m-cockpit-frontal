# DOE_front_M50: settle + crash runs for the DOE

VIVA+ 50M driver in the generic cockpit, frontal crash, in two steps:

1. **settle** (once): the occupant sits in the seat under gravity for 170 ms.
2. **crash** (one folder per variant / DOE design): starts from the settled
   occupant, with 50 ms of rest and then 180 ms of crash pulse.

The model files stay where the original model has them (`vivaplus/`,
`Generic_cockpit_Dyna_ver12/`). The decks here only include them, in the same
way as the original example deck `Example_main_front.key` (tag `v0-original`),
which they replace.
A deck reads only the files it names in `*INCLUDE`, so the settle-only files in
`common/` never reach the crash. `settle_gravity.k` and `crash_gravity.k` define
the same curve and load IDs: never include both in one deck.

```
DOE_front_M50/
  common/                         include files; the prefix says which deck reads them
    contacts.key                  all occupant contacts: VIVA+ to interior (original)
                                  + whole occupant to steering wheel (settle + crash)
    hbm_sections.k                HBM load cells (cross sections), settle + crash
    settle_gravity.k              gravity, ramped in 10 ms
    settle_hold.k                 hands, head rotation, pedals held
    settle_vehicle_rigid.k        seat, floor, IP beam, belt anchor rigid
    settle_bones_rigid.k          bones rigid (not C1-C7, pelvis, sacrum)
    settle_belt_lock.k            slip rings + retractor locked
    settle_damping.k              damping ramp, the body comes to rest
    settle_dynain.k               writes the settled occupant (dynain)
    crash_gravity.k               gravity, constant
  settle/
    settle_main.key               main deck
    Generic_cockpit_front_50M_settle.key   cockpit parameters: DV 0, nothing fires
  crash/
    base/                         base design
      crash_main.key              main deck (the same file in every variant)
      doe_inputs.k                DOE inputs: the only values a design changes
      Generic_cockpit_front_50M_crash.key   fixed cockpit parameters + expressions

No HPC job scripts here: the run folders with their .sh files are exported
by the DOE app.

Made on the PC (not in git):
  vivaplus/model/50M-settled/vivaplus_50M-settled_nodes.k, _state.k
      <- python tools/make_settled.py         (after the settle)
  Generic_cockpit_Dyna_ver12/Generic_cockpit_R12_50M_crash.key
      <- python tools/make_crash_cockpit.py   (after cockpit or TREST changes)
```

## Order

1. Settle on the HPC (`settle/settle_main.key`): first a 1 ms check, then the
   full 170 ms (about 4 h on 32 tasks).
2. Copy `dynain_geo` and `dynain_ini` back into `settle/`. Then, on the PC, from
   the repo root, run `python tools/make_settled.py`.
3. On the PC, run `python tools/make_crash_cockpit.py`.
4. Crash on the HPC, one run per variant (`crash/<variant>/crash_main.key`):
   first a 1 ms check, then the full 230 ms (about 7 h).

Crash time = output time - 50 ms.

## New variant / DOE design

1. Copy `crash/base/` to a new folder.
2. Change only the values in its `doe_inputs.k` (base values and ranges are
   in its comments). The other files stay identical in every design.

Rules:
- `TREST` must be the same in every variant.
- The crash part must stay below 182 ms: the side-intrusion curve ends at
  TREST + 182 ms.
- Do not vary the following in the crash, because each needs its own settle:
  seat position, pedal position, occupant posture.
- Seat and belt friction (S2OFRC, B2OFRC) are DOE inputs, but the settle
  uses 0.2: other values start from that settle (the 50 ms rest absorbs it).

## Not verified yet in this repo

- In the settle, the cross sections of VIVA+ file 95 cut bones that are rigid
  there (L2, femur, tibia). Check the d3hsp of the settle trial.
- In the crash, PTTRIGG = PTTRIG0 + TREST. In the d3hsp of the crash trial,
  sensor 1000003 should fire at 60 ms.
- The settled files that are in `50M-settled/` now come from an earlier settle,
  made with the same occupant, seat and holds. Replace them after the first
  settle in this repo.
