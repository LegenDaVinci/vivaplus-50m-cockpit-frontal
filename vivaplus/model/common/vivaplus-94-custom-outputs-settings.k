*KEYWORD
$ ---------------------------------------------------------------------------
$ CUSTOM OUTPUT SETTINGS - outputs the original model does not write
$ Included in vivaplus-50M.key after vivaplus-93 (no IDs in this file).
$   SBTOUT : belt force, retractor pull-out, pretensioner, slipring slip
$   ABSTAT : airbag volume, pressure, gas mass, vent flow
$   SECFORC: forces/moments of the cross sections (DOE_front_M50/common/
$            hbm_sections.k, outside VIVA+: node IDs must not be transformed)
$ 0.1 ms because belt, airbag and load cell peaks last only a few ms and
$ CFC filtering (SAE J211) needs >= 10 kHz sampling.
$ ---------------------------------------------------------------------------
*PARAMETER
$    PRMR1|     VAL1|
$Set Output Frequencies
R DT_Rstr        0.1
R DT_Sect        0.1
*DATABASE_SBTOUT
$       DT|   BINARY|     LCUR|    IOOPT|
&DT_Rstr          2                    
*DATABASE_ABSTAT
$       DT|   BINARY|     LCUR|    IOOPT|
&DT_Rstr          2                    
*DATABASE_SECFORC
$       DT|   BINARY|     LCUR|    IOOPT|
&DT_Sect          2                    
*END
