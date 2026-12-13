*KEYWORD
$ ===========================================================================
$ VEHICLE RIGID DURING THE SETTLE
$ The vehicle (seat, floor, IP) is taken as already settled: its 14
$ deformable parts are switched to rigid at t = 0 and merged into the BIW
$ 1000000 (held still, DV = 0), so only the occupant settles. The crash
$ uses the original, deformable vehicle.
$ Not switched: airbag fabrics (the cockpit already makes them rigid), belt
$ webbing / 1D belt (locked in settle_belt_lock.k), springs, side-intrusion
$ parts, MAT_NULL contact shells.
$ ===========================================================================
$ Floor front part
*DEFORMABLE_TO_RIGID
   1000401   1000000PART      
$ IP beam elastic
*DEFORMABLE_TO_RIGID
   1000920   1000000PART      
$ Seat - Side member
*DEFORMABLE_TO_RIGID
   1010100   1000000PART      
$ Seat - Tube rear
*DEFORMABLE_TO_RIGID
   1010200   1000000PART      
$ Seat - Seat pan
*DEFORMABLE_TO_RIGID
   1010300   1000000PART      
$ Seat - Tube front
*DEFORMABLE_TO_RIGID
   1010400   1000000PART      
$ Seat - Foam cushion fabric
*DEFORMABLE_TO_RIGID
   1010500   1000000PART      
$ Seat - Foam cushion fabric seat back
*DEFORMABLE_TO_RIGID
   1010550   1000000PART      
$ Seat - Foam cushion
*DEFORMABLE_TO_RIGID
   1010600   1000000PART      
$ Seat - Foam cushion seat back
*DEFORMABLE_TO_RIGID
   1010650   1000000PART      
$ Seat - Seat back frame
*DEFORMABLE_TO_RIGID
   1010655   1000000PART      
$ Seat - Seat spring
*DEFORMABLE_TO_RIGID
   1010800   1000000PART      
$ Seat - Inner belt bracket
*DEFORMABLE_TO_RIGID
   1010900   1000000PART      
$ Belt - Outer anchorage
*DEFORMABLE_TO_RIGID
   1011700   1000000PART      
*END
