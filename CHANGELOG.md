# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## [0.10.0] - 2026-04-08

### Added
- `\contactinfo` command replacing the original `\address` system, with automatic diamond separators and `\contactinfosep` customisation
- `xcolor` and `hyperref` packages for coloured, clickable hyperlinks
- `example.tex` — a complete sample résumé
- `README.md` with usage guide
- `.gitignore` for LaTeX build artifacts
- `LICENSE` (MIT)
- `CHANGELOG.md`

### Changed
- Replaced low-level `\def` with `\newcommand` for public commands (`\contactinfo`, `\printname`, `\printcontactinfo`)
- `rSubsection`: changed from two-line layout (title + dates on first line, role + location on second line) to single-line layout (all four arguments on one line)

### Removed
- `\address` command and `\printaddress` (replaced by `\contactinfo` / `\printcontactinfo`)
- `\addressSep` and `\addressskip` (replaced by `\contactinfosep`)
- `\nofiles` directive (`.aux` files are now generated normally)

## [0.9] - 2010-07-10

### Added
- Initial release of `resume.cls` by Trey Hunner.