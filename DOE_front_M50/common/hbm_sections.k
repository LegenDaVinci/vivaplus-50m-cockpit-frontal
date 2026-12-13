*KEYWORD
$ ---------------------------------------------------------------------------
$ HBM LOAD CELLS: cross sections of the VIVA+ 50M (secforc)
$ Read by the main deck OUTSIDE the VIVA+ *INCLUDE_TRANSFORM, so every ID is
$ written here as it is in the run: parts and nodes = VIVA+ ID + 10 000 000,
$ sections and part sets 9200102-9200110 (free at top level).
$ Why not inside VIVA+: *INCLUDE_TRANSFORM reads the node IDs XCT / XCH as
$ coordinates and moves them with the transformation (node 5091024 became
$ -5087604, input error "Cannot find node ID"), so the planes must be here.
$ Output interval: *DATABASE_SECFORC, DT_Sect 0.1 ms (vivaplus-94).
$
$ Each plane is a circle (RADIUS < 0) given by two NODES, so the cut follows
$ the body: XCT = node at the centre of the cut, XCH = node the normal points
$ to. The cut elements are picked once, at t = 0. Forces/moments in GLOBAL
$ axes (ID = 0). Node / part IDs below without the +10 000 000:
$   9200102 lumbar: L2 centre 5091024 -> L2 top 5091023, L2 bone only
$   9200103/04 femur L/R: mid-shaft 7123874/7623874 -> femur head
$           7091110/7591110, mid-shaft cortical bone only
$   9200105/06 upper neck: C1 CoG 2091010 -> C2 CoG 2091020; muscle BEAM
$           parts and all other neck parts in TWO sections on the same plane
$           (one section mixing beams and shells/solids gives wrong output).
$           Neck force/moment = 9200105 + 9200106. Hyoid 200101 excluded.
$   9200107/08 tibia L upper/lower, 9200109/10 tibia R upper/lower: shaft
$           cortical 701421/751421 only, cut at 25 % / 75 % of the tibia
$           length (knee centre 7091410 -> malleoli midpoint, 388 mm), i.e.
$           95 mm below the knee and 97 mm above the ankle. Centre nodes
$           7119614/7120252 (L), 7619614/7620252 (R), 1-2 mm from the axis;
$           normal towards the knee (7091410/7591410), < 1 deg from the axis.
$           Tibia index needs Fz + Mx/My of both cells (in global axes here).
$ Expected cut elements (d3hsp): neck 2667 (both cells), lumbar 406,
$ femur 84 each.
$ ---------------------------------------------------------------------------
*SET_PART_LIST_TITLE
AB-L2 vertebra bone (lumbar load cell)
$#     sid
   9200102
$#    pid1      pid2      pid3      pid4      pid5      pid6      pid7      pid8
  10501021  10501022  10501023  10501024
*SET_PART_LIST_TITLE
LX-Femur-L mid-shaft cortical (femur load cell)
$#     sid
   9200103
$#    pid1      pid2      pid3      pid4      pid5      pid6      pid7      pid8
  10701161
*SET_PART_LIST_TITLE
LX-Femur-R mid-shaft cortical (femur load cell)
$#     sid
   9200104
$#    pid1      pid2      pid3      pid4      pid5      pid6      pid7      pid8
  10751161
*SET_PART_LIST_TITLE
NE upper neck - muscle beam parts
$#     sid
   9200105
$#    pid1      pid2      pid3      pid4      pid5      pid6      pid7      pid8
  10200610  10205110  10205140  10205150  10205170  10205180  10205210  10205220
  10205230  10205240  10205260  10205270  10205310  10205320  10205330  10205340
  10205410  10205420  10205430  10205440  10205450  10205460  10205470  10205510
  10205520  10205530  10205540  10205550  10205560  10205610  10205620  10205630
  10205640  10205650  10205660  10205710  10205720  10205730  10205740  10205750
  10205760  10205810  10205820  10205830  10205840  10205910  10205920  10205930
  10205940  10205950  10205960  10205970  10206010  10206020  10206030  10206040
  10206050  10206060  10206070  10206080  10206090  10206110  10206120  10206130
  10206140  10206150  10206160  10206210  10206220  10206230  10206240  10206250
  10206260  10206270  10206310  10206320  10206330  10206360  10206370  10206410
  10206420  10206430  10206440  10206450  10206460  10206470  10206480  10206510
  10206520  10206530  10206540  10206560  10206570  10206600  10206610  10206620
  10206630  10206640  10206650  10206660  10206670  10206680  10206690  10206700
  10206710  10206720  10206730  10206740  10206760  10206770  10206780  10206790
  10206800  10206810  10206820  10206830  10206840  10206850  10206860  10206870
  10206880  10206890  10206910  10206920  10206930  10206960  10206970  10214002
  10255110  10255140  10255150  10255170  10255180  10255210  10255220  10255230
  10255240  10255260  10255270  10255310  10255320  10255330  10255340  10255410
  10255420  10255430  10255440  10255450  10255460  10255470  10255510  10255520
  10255530  10255540  10255550  10255560  10255610  10255620  10255630  10255640
  10255650  10255660  10255710  10255720  10255730  10255740  10255750  10255760
  10255810  10255820  10255830  10255840  10255910  10255920  10255930  10255940
  10255950  10255960  10255970  10256010  10256020  10256030  10256040  10256050
  10256060  10256070  10256080  10256090  10256110  10256120  10256130  10256140
  10256150  10256160  10256210  10256220  10256230  10256240  10256250  10256260
  10256270  10256310  10256320  10256330  10256360  10256370  10256410  10256420
  10256430  10256440  10256450  10256460  10256470  10256480  10256510  10256520
  10256530  10256540  10256560  10256570  10256600  10256610  10256620  10256630
  10256640  10256650  10256660  10256670  10256680  10256690  10256700  10256710
  10256720  10256730  10256740  10256760  10256770  10256780  10256790  10256800
  10256810  10256820  10256830  10256840  10256850  10256860  10256870  10256880
  10256890  10256910  10256920  10256930  10256960  10256970
*SET_PART_LIST_TITLE
NE upper neck - parts without beams
$#     sid
   9200106
$#    pid1      pid2      pid3      pid4      pid5      pid6      pid7      pid8
  10200510  10200520  10200530  10200540  10200550  10200560  10200570  10200580
  10200710  10200720  10200730  10200740  10200750  10200760  10201011  10201012
  10201021  10201022  10201025  10201026  10201031  10201032  10201033  10201034
  10201035  10201036  10201041  10201042  10201043  10201044  10201045  10201046
  10201051  10201052  10201053  10201054  10201055  10201056  10201061  10201062
  10201063  10201064  10201065  10201066  10201071  10201072  10201073  10201074
  10201075  10201076  10201104  10201111  10201112  10201113  10201114  10201121
  10201122  10201123  10201124  10201131  10201132  10201133  10201134  10201141
  10201142  10201143  10201144  10201151  10201152  10201153  10201154  10201161
  10201162  10201163  10201164  10201171  10201172  10201173  10201174  10201521
  10201522  10201523  10201524  10201525  10201531  10201532  10201533  10201534
  10201535  10201541  10201542  10201543  10201544  10201545  10201551  10201552
  10201553  10201554  10201555  10201561  10201562  10201563  10201564  10201565
  10201571  10201572  10201573  10201574  10201575  10202021  10202022  10202031
  10202032  10202041  10202042  10202051  10202052  10202061  10202062  10202071
  10202072  10202121  10202122  10202123  10202124  10202125  10202126  10202131
  10202132  10202133  10202134  10202135  10202136  10202141  10202142  10202143
  10202144  10202145  10202146  10202151  10202152  10202153  10202154  10202155
  10202156  10202161  10202162  10202163  10202164  10202165  10202166  10202171
  10202172  10202173  10202174  10202175  10202176  10203001  10203002  10203003
  10203004  10203010  10250560  10250730  10253001  10253003  10253010
*SET_PART_LIST_TITLE
LX-Tibia-L shaft cortical (tibia upper load cell)
$#     sid
   9200107
$#    pid1      pid2      pid3      pid4      pid5      pid6      pid7      pid8
  10701421
*SET_PART_LIST_TITLE
LX-Tibia-L shaft cortical (tibia lower load cell)
$#     sid
   9200108
$#    pid1      pid2      pid3      pid4      pid5      pid6      pid7      pid8
  10701421
*SET_PART_LIST_TITLE
LX-Tibia-R shaft cortical (tibia upper load cell)
$#     sid
   9200109
$#    pid1      pid2      pid3      pid4      pid5      pid6      pid7      pid8
  10751421
*SET_PART_LIST_TITLE
LX-Tibia-R shaft cortical (tibia lower load cell)
$#     sid
   9200110
$#    pid1      pid2      pid3      pid4      pid5      pid6      pid7      pid8
  10751421
*DATABASE_CROSS_SECTION_PLANE_ID
$#    csid  heading
   9200102AB-Lumbar load cell (L2 mid-height)
$#    psid       xct       yct       zct       xch       ych       zch    radius
   9200102  15091024        0.        0.  15091023        0.        0.    -100.0
$#    xhev      yhev      zhev      lenl      lenm        id     itype
        0.        0.        0.                             0         0
*DATABASE_CROSS_SECTION_PLANE_ID
$#    csid  heading
   9200103LX-Femur load cell left (mid-shaft)
$#    psid       xct       yct       zct       xch       ych       zch    radius
   9200103  17123874        0.        0.  17091110        0.        0.    -100.0
$#    xhev      yhev      zhev      lenl      lenm        id     itype
        0.        0.        0.                             0         0
*DATABASE_CROSS_SECTION_PLANE_ID
$#    csid  heading
   9200104LX-Femur load cell right (mid-shaft)
$#    psid       xct       yct       zct       xch       ych       zch    radius
   9200104  17623874        0.        0.  17591110        0.        0.    -100.0
$#    xhev      yhev      zhev      lenl      lenm        id     itype
        0.        0.        0.                             0         0
*DATABASE_CROSS_SECTION_PLANE_ID
$#    csid  heading
   9200105NE-Upper neck load cell - muscle beams
$#    psid       xct       yct       zct       xch       ych       zch    radius
   9200105  12091010        0.        0.  12091020        0.        0.    -100.0
$#    xhev      yhev      zhev      lenl      lenm        id     itype
        0.        0.        0.                             0         0
*DATABASE_CROSS_SECTION_PLANE_ID
$#    csid  heading
   9200106NE-Upper neck load cell - other parts
$#    psid       xct       yct       zct       xch       ych       zch    radius
   9200106  12091010        0.        0.  12091020        0.        0.    -100.0
$#    xhev      yhev      zhev      lenl      lenm        id     itype
        0.        0.        0.                             0         0
*DATABASE_CROSS_SECTION_PLANE_ID
$#    csid  heading
   9200107LX-Tibia load cell left (upper)
$#    psid       xct       yct       zct       xch       ych       zch    radius
   9200107  17119614        0.        0.  17091410        0.        0.    -100.0
$#    xhev      yhev      zhev      lenl      lenm        id     itype
        0.        0.        0.                             0         0
*DATABASE_CROSS_SECTION_PLANE_ID
$#    csid  heading
   9200108LX-Tibia load cell left (lower)
$#    psid       xct       yct       zct       xch       ych       zch    radius
   9200108  17120252        0.        0.  17091410        0.        0.    -100.0
$#    xhev      yhev      zhev      lenl      lenm        id     itype
        0.        0.        0.                             0         0
*DATABASE_CROSS_SECTION_PLANE_ID
$#    csid  heading
   9200109LX-Tibia load cell right (upper)
$#    psid       xct       yct       zct       xch       ych       zch    radius
   9200109  17619614        0.        0.  17591410        0.        0.    -100.0
$#    xhev      yhev      zhev      lenl      lenm        id     itype
        0.        0.        0.                             0         0
*DATABASE_CROSS_SECTION_PLANE_ID
$#    csid  heading
   9200110LX-Tibia load cell right (lower)
$#    psid       xct       yct       zct       xch       ych       zch    radius
   9200110  17620252        0.        0.  17591410        0.        0.    -100.0
$#    xhev      yhev      zhev      lenl      lenm        id     itype
        0.        0.        0.                             0         0
*END
