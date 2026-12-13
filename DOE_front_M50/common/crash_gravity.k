*KEYWORD
$ ---------------------------------------------------------------------------
$ GRAVITY, CONSTANT FROM t = 0 (crash)
$ Same load as settle_gravity.k but without the ramp: the settled
$ occupant already carries its weight. Starting gravity from zero again
$ would let the body unload and bounce.
$ ---------------------------------------------------------------------------
*DEFINE_CURVE
$#    lcid      sidr       sfa       sfo      offa      offo    dattyp     lcint
     10000         0       1.0       1.0       0.0       0.0         0         0
$#                a1                  o1
                 0.0             0.00981
              5000.0             0.00981
*LOAD_BODY_Z
$#    lcid        sf    lciddr        xc        yc        zc       cid
     10000       1.0         0                                       0
*END
