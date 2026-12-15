*KEYWORD
$ ===========================================================================
$ DOE INPUTS: the only values that change between DOE designs.
$ Everything else is fixed in Generic_cockpit_front_50M_crash.key, which
$ uses these names (included after this file by crash_main.key).
$ This is the FULL candidate list: every parameter that can vary without a
$ new settle. A sensitivity study (nDAI / modeFRONTIER) decides which stay
$ variable; an input with little effect is then set to its base value here
$ for the whole DOE.
$ Base = US-NCAP-like reference design. Ranges from Iraeus & Lindquist 2016
$ (AAP 95: 42-56, App. B / Table 4) and Boyle et al. 2024 (IRCOBI
$ IRC-24-137), see TestModel runs/DOE_inputs_outputs.md; "+-2 SD" = mean
$ +- 2 standard deviations. CHECK = sign / scale of the deck not yet
$ confirmed against the paper.
$ Derived, not inputs: BELTLL2 = 1.5 * BELTLL1, FTRIGG = FTRIG0 + TREST,
$ PTTRIGG = PTTRIG0 + TREST, INTRIPL / INTRFL (intrusions) from DV, AIRSCAL
$ from DABPRES / DABRAD.
$ Constraints: DUR >= TREST (50); the pulse must end inside the 180 ms crash
$ part; STWANGLE / STWTRANS only for wheel positions clear of the settled
$ occupant (clearance check before the run).
$ B2OFRC / S2OFRC also act in the settle, which runs with 0.2: a crash
$ value other than 0.2 starts from a body settled with 0.2; the 50 ms rest
$ absorbs the few mm of slip (if they matter, settle at 2-3 levels).
$ Not inputs, because they act in the settle (a change needs a new settle):
$ seat and pedal position, occupant.
$ Not used, as this model is a pure frontal crash: crash angle PDOF_H /
$ PDOF_V, yaw / pitch / roll, side airbags, side intrusion, door.
$ Kept fixed: pulse shape EV1 - EV6 (describes the crash, not the restraint
$ design; DV and DUR cover different crashes). Possible later: IP padding
$ stiffness (needs a new parameter on curve 1000008).
$ ===========================================================================
*PARAMETER
$ --- crash pulse ---
$ delta-V (km/h), range 35 - 65
R DV             56.
$ pulse duration (ms), range 80 - 140 (I&L N(109.6, 16.2))
R DUR           100.
$ --- belt ---
$ shoulder load limiter, first level (kN), range 2 - 5
R BELTLL1         2.
$ pretensioner force scale (-), range 1.0 - 2.9 (I&L N(1.93, 0.47))
R PTFORCE         1.
$ pretensioner / retractor lock trigger, ms after pulse start, range 6 - 40
R PTTRIG0        10.
$ D-ring slip ring friction (-), range 0 - 0.5 (I&L buckle slip ring
$ N(0.18, 0.08); the buckle ring itself is hard-coded 0 in the belt file)
R SLIPFRC       0.02
$ belt to occupant friction (-), range 0.2 - 0.4 (I&L); settle uses 0.2
R B2OFRC         0.2
$ --- driver airbag ---
$ trigger, ms after pulse start, range 6 - 40 (I&L median 21, capped at 40)
R FTRIG0         10.
$ radius (mm), range 296 - 368 (I&L N(332, 18))
R DABRAD        350.
$ pressure (bar), range 1.11 - 1.51 (I&L N(1.31, 0.10))
R DABPRES        1.4
$ vent hole area scale (-), range 0.47 - 0.83: larger = softer bag. Range =
$ base +- 28 % (relative +- 2 SD of the I&L venting factor N(1.27, 0.18))
R DABVENT       0.65
$ airbag (DAB, IC, SAB) to occupant friction (-), range 0.2 - 0.4 (I&L)
R A2OFRC         0.2
$ --- seat ---
$ seat to occupant friction (-), range 0.2 - 0.4 (I&L); settle uses 0.2
R S2OFRC         0.2
$ --- knees / IP ---
$ knee to IP force at 100 mm (kN), range 3 - 17 (I&L N(9.45, 3.86))
R KNEEFRC         5.
$ knee to IP friction (-), range 0.2 - 0.4 (I&L)
R IP2OFRC        0.2
$ --- steering wheel / column ---
$ column collapse force (kN), range 2.9 - 6.6 (I&L N(4.76, 0.94))
R STWCOMP        6.5
$ lower rim deformation force (kN), range 1.2 - 4.4 (I&L N(2.80, 0.80))
R RIMFRC          4.
$ wheel angle (deg), range 23 - 26 (below 23 the rim is inside the thighs;
$ 26 puts the hands 7.9 mm from the rim)
R STWANGLE      25.0
$ wheel longitudinal position (mm), range -40 - -30 (I&L +-30 mm around the
$ mesh; from -20 the rim runs into the hands held in the settle)
R STWTRANS     -40.0
*END
