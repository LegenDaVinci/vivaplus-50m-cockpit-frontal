*KEYWORD
$ ===========================================================================
$ GLOBAL MASS DAMPING DURING THE SETTLE (whole model, curve 9300051)
$ Undamped, the occupant bounces on its soft tissue (period ~200 ms) and
$ does not come to rest; a constant damping high enough to stop the bounce
$ brakes the fall from the start (terminal speed g/c), so the body is still
$ sinking at the end. The ramp lets the body fall first and damps it hard
$ only after the head has reached its lowest point (~120 ms undamped):
$     0 -  40 ms  0.01      fall almost freely
$    40 -  70 ms  ramp to 0.05
$    70 - 110 ms  0.05
$   110 - 130 ms  ramp to 0.19942
$   130 - 170 ms  0.19942   bring the body to rest
$ Units 1/ms (mm-ms-kg-kN). The buck is still (DV = 0), so damping the
$ absolute velocity is correct here. Not used in the crash.
$ ===========================================================================
*DAMPING_GLOBAL
$#    lcid    valdmp       stx       sty       stz       srx       sry       srz
   9300051        0.        0.        0.        0.        0.        0.        0.
*DEFINE_CURVE_TITLE
Settle global damping ramp
$#    lcid      sidr       sfa       sfo      offa      offo    dattyp
   9300051         0        1.        1.        0.        0.         0
$#                a1                  o1
                  0.                0.01
                 40.                0.01
                 70.                0.05
                110.                0.05
                130.             0.19942
               1000.             0.19942
*END
