# vivaplus-50m-cockpit-frontal
LS-DYNA frontal crash model: VIVA+ 50M human body model in a generic vehicle cockpit, prepared for DOE and machine-learning surrogate studies.

## Contents
- `DOE_front_M50/` - main decks: settle once (`settle/settle_main.key`), then one crash run per DOE design (`crash/<variant>/crash_main.key`); see its README
- `vivaplus/` - VIVA+ v2.0.1 human body model (50M seated + common files only)
- `Generic_cockpit_Dyna_ver12/` - generic vehicle interior model v2.1 (50M files only)

Tag `v0-original` = the original files, unchanged. `git diff v0-original` shows every change made since.

## Licences
- VIVA+: GPL-3.0 / LGPL-3.0, see `vivaplus/LICENSE.md`
- Generic cockpit (J. Iraeus): Apache-2.0, see the file headers
- Root `LICENSE` (Apache-2.0) covers only the work added in this repo
