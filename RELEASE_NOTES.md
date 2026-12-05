# Release notes — v1.0.0

Prepared for initial software dissemination.

## Included

- Original backward/forward sweep MATLAB solver, byte-identical to the archived March 2019 source.
- Reduced network-data edition retaining the original 10-, 33- and 69-bus case blocks without numeric or interface changes.
- Three network diagrams, three independent voltage profiles, per-bus CSV data and a consolidated numerical reference table.
- Author and citation metadata, original-source provenance and documented benchmark comparisons.

## Verification

The author reported on 2026-12-05 that the code works. No MATLAB version, execution log or per-case output was supplied in this exchange; this statement is recorded as author confirmation, not an independently witnessed MATLAB runtime test. The independent reference results were numerically checked for voltage-drop consistency and power balance. The 33-bus archive includes the commented alternative impedance of branch 7–8. Exact differences relative to MATPOWER reference cases are recorded in [DATA_SOURCES.md](DATA_SOURCES.md).

## Licensing and attribution

The original solver is covered by [BSD-3-Clause](LICENSE-SOFTWARE.md) within the author's rights. The author confirms permission to redistribute the included data. Benchmark citations, data variants and figure attribution are described in [DATA_SOURCES.md](DATA_SOURCES.md). The software license does not extend to third-party datasets or figures.

A permanent DOI and official release date are assigned only upon publication.
