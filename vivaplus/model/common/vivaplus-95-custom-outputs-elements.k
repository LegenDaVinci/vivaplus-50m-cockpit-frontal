*KEYWORD
$ ---------------------------------------------------------------------------
$ CUSTOM ELEMENT OUTPUT: load cells (cross sections) + neck ligament shells
$ Included in vivaplus-50M.key after vivaplus-94: plain VIVA+ IDs, the main
$ deck *INCLUDE_TRANSFORM adds +10 000 000 (sets 9200102-9200130 become
$ 19200102-19200130 in the run, free IDs).
$
$ Cross sections (secforc, interval DT_Sect in vivaplus-94):
$ Each plane is a circle (RADIUS < 0) given by two NODES, so the cut follows
$ the body: XCT = node at the centre of the cut, XCH = node the normal points
$ to. The cut elements are picked once, at t = 0. Forces/moments in GLOBAL
$ axes (ID = 0).
$ NOT VERIFIED: that *INCLUDE_TRANSFORM also offsets the node IDs in XCT/XCH
$ (real fields). If not, input stops with "node not found" (e.g. 5091024);
$ then move the 5 *DATABASE_CROSS_SECTION_PLANE_ID cards to a top-level file
$ with node IDs + 10 000 000 and part set IDs 19200102-19200106.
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
$
$ Neck ligament shells (elout, interval DT_Elem in vivaplus-91): VIVA+ own
$ element sets (vivaplus-92) hold cortical bone only. Set 9200130 = the 46
$ neck ligament SHELL parts (ligament 200610 is beams, not in the set).
$ ---------------------------------------------------------------------------
*SET_PART_LIST_TITLE
AB-L2 vertebra bone (lumbar load cell)
$#     sid
   9200102
$#    pid1      pid2      pid3      pid4      pid5      pid6      pid7      pid8
    501021    501022    501023    501024
*SET_PART_LIST_TITLE
LX-Femur-L mid-shaft cortical (femur load cell)
$#     sid
   9200103
$#    pid1      pid2      pid3      pid4      pid5      pid6      pid7      pid8
    701161
*SET_PART_LIST_TITLE
LX-Femur-R mid-shaft cortical (femur load cell)
$#     sid
   9200104
$#    pid1      pid2      pid3      pid4      pid5      pid6      pid7      pid8
    751161
*SET_PART_LIST_TITLE
NE upper neck - muscle beam parts
$#     sid
   9200105
$#    pid1      pid2      pid3      pid4      pid5      pid6      pid7      pid8
    200610    205110    205140    205150    205170    205180    205210    205220
    205230    205240    205260    205270    205310    205320    205330    205340
    205410    205420    205430    205440    205450    205460    205470    205510
    205520    205530    205540    205550    205560    205610    205620    205630
    205640    205650    205660    205710    205720    205730    205740    205750
    205760    205810    205820    205830    205840    205910    205920    205930
    205940    205950    205960    205970    206010    206020    206030    206040
    206050    206060    206070    206080    206090    206110    206120    206130
    206140    206150    206160    206210    206220    206230    206240    206250
    206260    206270    206310    206320    206330    206360    206370    206410
    206420    206430    206440    206450    206460    206470    206480    206510
    206520    206530    206540    206560    206570    206600    206610    206620
    206630    206640    206650    206660    206670    206680    206690    206700
    206710    206720    206730    206740    206760    206770    206780    206790
    206800    206810    206820    206830    206840    206850    206860    206870
    206880    206890    206910    206920    206930    206960    206970    214002
    255110    255140    255150    255170    255180    255210    255220    255230
    255240    255260    255270    255310    255320    255330    255340    255410
    255420    255430    255440    255450    255460    255470    255510    255520
    255530    255540    255550    255560    255610    255620    255630    255640
    255650    255660    255710    255720    255730    255740    255750    255760
    255810    255820    255830    255840    255910    255920    255930    255940
    255950    255960    255970    256010    256020    256030    256040    256050
    256060    256070    256080    256090    256110    256120    256130    256140
    256150    256160    256210    256220    256230    256240    256250    256260
    256270    256310    256320    256330    256360    256370    256410    256420
    256430    256440    256450    256460    256470    256480    256510    256520
    256530    256540    256560    256570    256600    256610    256620    256630
    256640    256650    256660    256670    256680    256690    256700    256710
    256720    256730    256740    256760    256770    256780    256790    256800
    256810    256820    256830    256840    256850    256860    256870    256880
    256890    256910    256920    256930    256960    256970
*SET_PART_LIST_TITLE
NE upper neck - parts without beams
$#     sid
   9200106
$#    pid1      pid2      pid3      pid4      pid5      pid6      pid7      pid8
    200510    200520    200530    200540    200550    200560    200570    200580
    200710    200720    200730    200740    200750    200760    201011    201012
    201021    201022    201025    201026    201031    201032    201033    201034
    201035    201036    201041    201042    201043    201044    201045    201046
    201051    201052    201053    201054    201055    201056    201061    201062
    201063    201064    201065    201066    201071    201072    201073    201074
    201075    201076    201104    201111    201112    201113    201114    201121
    201122    201123    201124    201131    201132    201133    201134    201141
    201142    201143    201144    201151    201152    201153    201154    201161
    201162    201163    201164    201171    201172    201173    201174    201521
    201522    201523    201524    201525    201531    201532    201533    201534
    201535    201541    201542    201543    201544    201545    201551    201552
    201553    201554    201555    201561    201562    201563    201564    201565
    201571    201572    201573    201574    201575    202021    202022    202031
    202032    202041    202042    202051    202052    202061    202062    202071
    202072    202121    202122    202123    202124    202125    202126    202131
    202132    202133    202134    202135    202136    202141    202142    202143
    202144    202145    202146    202151    202152    202153    202154    202155
    202156    202161    202162    202163    202164    202165    202166    202171
    202172    202173    202174    202175    202176    203001    203002    203003
    203004    203010    250560    250730    253001    253003    253010
*SET_PART_LIST_TITLE
LX-Tibia-L shaft cortical (tibia upper load cell)
$#     sid
   9200107
$#    pid1      pid2      pid3      pid4      pid5      pid6      pid7      pid8
    701421
*SET_PART_LIST_TITLE
LX-Tibia-L shaft cortical (tibia lower load cell)
$#     sid
   9200108
$#    pid1      pid2      pid3      pid4      pid5      pid6      pid7      pid8
    701421
*SET_PART_LIST_TITLE
LX-Tibia-R shaft cortical (tibia upper load cell)
$#     sid
   9200109
$#    pid1      pid2      pid3      pid4      pid5      pid6      pid7      pid8
    751421
*SET_PART_LIST_TITLE
LX-Tibia-R shaft cortical (tibia lower load cell)
$#     sid
   9200110
$#    pid1      pid2      pid3      pid4      pid5      pid6      pid7      pid8
    751421
*DATABASE_CROSS_SECTION_PLANE_ID
$#    csid  heading
   9200102AB-Lumbar load cell (L2 mid-height)
$#    psid       xct       yct       zct       xch       ych       zch    radius
   9200102   5091024        0.        0.   5091023        0.        0.    -100.0
$#    xhev      yhev      zhev      lenl      lenm        id     itype
        0.        0.        0.                             0         0
*DATABASE_CROSS_SECTION_PLANE_ID
$#    csid  heading
   9200103LX-Femur load cell left (mid-shaft)
$#    psid       xct       yct       zct       xch       ych       zch    radius
   9200103   7123874        0.        0.   7091110        0.        0.    -100.0
$#    xhev      yhev      zhev      lenl      lenm        id     itype
        0.        0.        0.                             0         0
*DATABASE_CROSS_SECTION_PLANE_ID
$#    csid  heading
   9200104LX-Femur load cell right (mid-shaft)
$#    psid       xct       yct       zct       xch       ych       zch    radius
   9200104   7623874        0.        0.   7591110        0.        0.    -100.0
$#    xhev      yhev      zhev      lenl      lenm        id     itype
        0.        0.        0.                             0         0
*DATABASE_CROSS_SECTION_PLANE_ID
$#    csid  heading
   9200105NE-Upper neck load cell - muscle beams
$#    psid       xct       yct       zct       xch       ych       zch    radius
   9200105   2091010        0.        0.   2091020        0.        0.    -100.0
$#    xhev      yhev      zhev      lenl      lenm        id     itype
        0.        0.        0.                             0         0
*DATABASE_CROSS_SECTION_PLANE_ID
$#    csid  heading
   9200106NE-Upper neck load cell - other parts
$#    psid       xct       yct       zct       xch       ych       zch    radius
   9200106   2091010        0.        0.   2091020        0.        0.    -100.0
$#    xhev      yhev      zhev      lenl      lenm        id     itype
        0.        0.        0.                             0         0
*DATABASE_CROSS_SECTION_PLANE_ID
$#    csid  heading
   9200107LX-Tibia load cell left (upper)
$#    psid       xct       yct       zct       xch       ych       zch    radius
   9200107   7119614        0.        0.   7091410        0.        0.    -100.0
$#    xhev      yhev      zhev      lenl      lenm        id     itype
        0.        0.        0.                             0         0
*DATABASE_CROSS_SECTION_PLANE_ID
$#    csid  heading
   9200108LX-Tibia load cell left (lower)
$#    psid       xct       yct       zct       xch       ych       zch    radius
   9200108   7120252        0.        0.   7091410        0.        0.    -100.0
$#    xhev      yhev      zhev      lenl      lenm        id     itype
        0.        0.        0.                             0         0
*DATABASE_CROSS_SECTION_PLANE_ID
$#    csid  heading
   9200109LX-Tibia load cell right (upper)
$#    psid       xct       yct       zct       xch       ych       zch    radius
   9200109   7619614        0.        0.   7591410        0.        0.    -100.0
$#    xhev      yhev      zhev      lenl      lenm        id     itype
        0.        0.        0.                             0         0
*DATABASE_CROSS_SECTION_PLANE_ID
$#    csid  heading
   9200110LX-Tibia load cell right (lower)
$#    psid       xct       yct       zct       xch       ych       zch    radius
   9200110   7620252        0.        0.   7591410        0.        0.    -100.0
$#    xhev      yhev      zhev      lenl      lenm        id     itype
        0.        0.        0.                             0         0
*SET_SHELL_GENERAL_TITLE
NE-Ligament shells (elout)
   9200130
PART          200510    200520    200530    200540    200550    200560    200570
PART          200580    200710    200720    200730    200740    200750    200760
PART          201521    201522    201523    201524    201525    201531    201532
PART          201533    201534    201535    201541    201542    201543    201544
PART          201545    201551    201552    201553    201554    201555    201561
PART          201562    201563    201564    201565    201571    201572    201573
PART          201574    201575    250560    250730
*DATABASE_HISTORY_SHELL_SET
$#     id1
   9200130
*END
