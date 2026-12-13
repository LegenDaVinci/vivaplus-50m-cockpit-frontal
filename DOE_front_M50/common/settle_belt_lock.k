*KEYWORD
$ ===========================================================================
$ SEATBELT LOCKED DURING THE SETTLE
$ The belt is not handed over: the crash starts with the original belt in its
$ original routing, so the occupant must settle against that same belt.
$ Without this the webbing slides through the slip rings and the retractor
$ reels in the slack while the occupant settles; the occupant would be shaped
$ against a tighter belt that the crash does not have (gaps / penetrations at
$ shoulder and lap at the crash start).
$ BELTSLIP + Off = two-way slip ring locked (LS-DYNA manual, SENSOR_CONTROL
$ Remark 3); BELTRETRA + On = retractor locked. Switch 9300010 fires at
$ 1000 ms, i.e. never in the settle.
$ ===========================================================================
*SENSOR_CONTROL
$#  cntlid      type    typeid
   9300001BELTSLIP      100001
Off          9300010
   9300002BELTSLIP      100002
Off          9300010
   9300003BELTSLIP      100003
Off          9300010
   9300004BELTRETRA    1000002
On           9300010
*SENSOR_SWITCH
$#  switid      type    sensid     logic     value
   9300010Time                GT             1000.
*END
