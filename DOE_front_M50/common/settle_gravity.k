*KEYWORD
$ ---------------------------------------------------------------------------
$ GRAVITY WITH RAMP (settle)
$ Units mm-ms-kg-kN: g = 9.81 m/s^2 = 0.00981 mm/ms^2.
$ Ramped from 0 to full value in 10 ms, so the occupant is loaded smoothly
$ and does not drop at t = 0. A positive value on *LOAD_BODY_Z pulls toward
$ -Z (down). No part set: gravity acts on the whole model.
$ ---------------------------------------------------------------------------
*DEFINE_CURVE
$#    lcid      sidr       sfa       sfo      offa      offo    dattyp     lcint
     10000         0       1.0       1.0       0.0       0.0         0         0
$#                a1                  o1
                 0.0                 0.0
                10.0             0.00981
              5000.0             0.00981
*LOAD_BODY_Z
$#    lcid        sf    lciddr        xc        yc        zc       cid
     10000       1.0         0                                       0
*END
