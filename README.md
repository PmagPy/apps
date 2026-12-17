# PmagPy apps

**Not yet running. Placeholder for now.**

**<https://pmagpy.github.io/apps/>** runs PmagPy's applications in the browser. Nothing is installed, and files are not sent to a server: Python runs on the visitor's computer.

- **Convert** (`/apps/convert/`): laboratory measurement files to [MagIC](https://earthref.org/MagIC) tables, with site and location metadata, validation and a file for upload to MagIC.
- **Directions** (`/apps/directions/`): fits to demagnetization data, site means and poles, written back to the MagIC tables.
- **Intensity** (`/apps/intensity/`): paleointensity experiments, from Arai plots and selection criteria to sample and site results.
- **Rock Magnetism** (`/apps/rockmag/`): hysteresis, backfield, thermomagnetic and low-temperature experiments, coercivity unmixing.
- **Anisotropy** (`/apps/anisotropy/`): anisotropy tensors and their principal axes.

Convert and Directions take a directions study from laboratory files to a MagIC contribution with every level: measurements, specimen fits, site means and poles. Each application has an example study to try it with. What needs a local installation of PmagPy (Stan for BiCEP, statsmodels and dynesty for some rock magnetic methods) is said on each application's first page.

The applications are a beta version. Report problems with "Send feedback" at the top of each page, which opens an issue in [PmagPy](https://github.com/PmagPy/PmagPy/issues).

## This repository

It publishes the site and holds no code of it. The applications, their build and their tests are in [PmagPy](https://github.com/PmagPy/PmagPy) (`programs/pmagpy_apps/WEB.md`).

| File | Contents |
|---|---|
| `PMAGPY_REF` | the PmagPy tag or commit the site is built from |
| `.github/workflows/publish.yml` | builds the site from that PmagPy, checks it in Chromium, Firefox and WebKit, and publishes it |
| `scripts/resolve_ref.sh` | turns a tag or short commit into a full commit |

## Publishing

1. Change `PMAGPY_REF` to the PmagPy release tag (or commit) to publish, in a pull request. The pull request builds and checks that version without publishing it.
2. Merge it, then Actions > *publish* > *Run workflow*. The site is replaced only if every check passes. The workflow summary names the PmagPy commit published.

A particular version can also be published from the *Run workflow* form, by entering its tag or commit; `PMAGPY_REF` then no longer names what is published, so prefer the pull request.

**How often:** validation uses the MagIC data model, method codes and vocabularies cached in the PmagPy version the site is built from. PmagPy refreshes these monthly, so publish at least with each PmagPy release.
