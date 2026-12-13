*KEYWORD
$ ---------------------------------------------------------------------------
$ CUSTOM ELEMENT OUTPUT: neck ligament shells
$ Included in vivaplus-50M.key after vivaplus-94: plain VIVA+ IDs, the main
$ deck *INCLUDE_TRANSFORM adds +10 000 000 (set 9200130 becomes 19200130 in
$ the run, a free ID).
$ The HBM load cells (cross sections) are NOT here: *INCLUDE_TRANSFORM moves
$ their node IDs like coordinates, so they are in the DOE file
$ DOE_front_M50/common/hbm_sections.k, outside the transformation.
$
$ Neck ligament shells (elout, interval DT_Elem in vivaplus-91): VIVA+ own
$ element sets (vivaplus-92) hold cortical bone only. Set 9200130 = the 46
$ neck ligament SHELL parts (ligament 200610 is beams, not in the set).
$ ---------------------------------------------------------------------------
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
