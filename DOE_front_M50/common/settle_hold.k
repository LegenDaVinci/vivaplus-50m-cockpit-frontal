*KEYWORD
$ ===========================================================================
$ HOLD HANDS, HEAD AND PEDALS DURING THE SETTLE
$ VIVA+ is passive (no muscle tone): under gravity alone the arms fall and
$ the head nods forward. A driver holds the wheel and the head with muscles;
$ this file does that job for the settle:
$   hands : rigid carpal bones held in place (all 6 DOF), where they start;
$           at STWANGLE 25 / STWTRANS -40 the hands are 9.7 / 8.4 mm (L / R)
$           from the rim; the fingertips start up to ~5 mm inside the hub
$           shell (no effect: the hands have no contact with the wheel)
$   head  : rigid occipital and maxilla cannot ROTATE but can move down with
$           the body (no nodding, no neck stretch)
$   pedals: no rotation (the feet rest on them without pressing them down)
$ Zero velocity, DEATH = 170 ms = end of the settle. Not used in the crash.
$ VIVA+ part IDs carry the +10 000 000 offset (file read at top level).
$ ===========================================================================
$ zero curve: prescribed velocity = 0
*DEFINE_CURVE_TITLE
Zero velocity for hand / head hold during settling
$#    lcid      sidr       sfa       sfo      offa      offo    dattyp     lcint
   9300020         0       1.0       1.0       0.0       0.0         0         0
$#                a1                  o1
                 0.0                 0.0
              5000.0                 0.0
$ hands: carpal rigid bodies left 10301603 and right 10351603
$ DOF 1,2,3 = x,y,z translation, 5,6,7 = rotation about x,y,z; VAD 0 = velocity
*BOUNDARY_PRESCRIBED_MOTION_RIGID
$#     pid       dof       vad      lcid        sf       vid     death     birth
  10301603         1         0   9300020       1.0         0     170.0       0.0
  10301603         2         0   9300020       1.0         0     170.0       0.0
  10301603         3         0   9300020       1.0         0     170.0       0.0
  10301603         5         0   9300020       1.0         0     170.0       0.0
  10301603         6         0   9300020       1.0         0     170.0       0.0
  10301603         7         0   9300020       1.0         0     170.0       0.0
  10351603         1         0   9300020       1.0         0     170.0       0.0
  10351603         2         0   9300020       1.0         0     170.0       0.0
  10351603         3         0   9300020       1.0         0     170.0       0.0
  10351603         5         0   9300020       1.0         0     170.0       0.0
  10351603         6         0   9300020       1.0         0     170.0       0.0
  10351603         7         0   9300020       1.0         0     170.0       0.0
$ head: rigid occipital 10101603 and rigid maxilla 10101703, rotations only
*BOUNDARY_PRESCRIBED_MOTION_RIGID
$#     pid       dof       vad      lcid        sf       vid     death     birth
  10101603         5         0   9300020       1.0         0     170.0       0.0
  10101603         6         0   9300020       1.0         0     170.0       0.0
  10101603         7         0   9300020       1.0         0     170.0       0.0
  10101703         5         0   9300020       1.0         0     170.0       0.0
  10101703         6         0   9300020       1.0         0     170.0       0.0
  10101703         7         0   9300020       1.0         0     170.0       0.0
$ pedals: rigid pads (merged with their arms) clutch 1001100, brake 1001101,
$ gas 1001102, rotations only
*BOUNDARY_PRESCRIBED_MOTION_RIGID
$#     pid       dof       vad      lcid        sf       vid     death     birth
   1001100         5         0   9300020       1.0         0     170.0       0.0
   1001100         6         0   9300020       1.0         0     170.0       0.0
   1001100         7         0   9300020       1.0         0     170.0       0.0
   1001101         5         0   9300020       1.0         0     170.0       0.0
   1001101         6         0   9300020       1.0         0     170.0       0.0
   1001101         7         0   9300020       1.0         0     170.0       0.0
   1001102         5         0   9300020       1.0         0     170.0       0.0
   1001102         6         0   9300020       1.0         0     170.0       0.0
   1001102         7         0   9300020       1.0         0     170.0       0.0
*END
