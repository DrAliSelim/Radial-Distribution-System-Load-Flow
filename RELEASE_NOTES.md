# Release notes — proposed v1.0.0

Private release candidate; not an issued release.

## Included

- Original backward/forward sweep MATLAB solver, byte-identical to the archived March 2019 source.
- Reduced network-data edition retaining the original 10-, 33- and 69-bus case blocks without numeric or interface changes.
- Three network diagrams, three independent voltage profiles, per-bus CSV data and a consolidated numerical reference table.
- Author and citation metadata, original-source provenance and documented benchmark comparisons.

## Verification

The author reported on 2026-12-05 that the code works. No MATLAB version, execution log or per-case output was supplied in this exchange; this statement is recorded as author confirmation, not an independently witnessed MATLAB runtime test. The independent reference results were numerically checked for voltage-drop consistency and power balance. The 33-bus archive includes the commented alternative impedance of branch 7–8. Exact differences relative to MATPOWER reference cases are recorded in [DATA_SOURCES.md](DATA_SOURCES.md).

## Release gates

- Confirm the copyright holder(s) and permission to redistribute the three datasets.
- The author authorized the scoped BSD-3-Clause grant on 2026-12-05; see [LICENSE-SOFTWARE.md](LICENSE-SOFTWARE.md). It covers only the author's rights in the original solver. The three archived network datasets remain uncleared.
- Keep the private full archive and its earlier Git objects out of any public distribution. A release branch does not sanitize repository history. The author authorized history cleanup after a safe backup on 2026-12-05. No independent complete Git backup has been verified, so no branch has been removed or history rewritten. A local Git mirror and restore-tested bundle, independent of this repository, are required before destructive changes. Even after ref cleanup, old GitHub commit objects may remain addressable; verify their disposition before any public visibility.
- Obtain the author's explicit approval before public visibility, tagging an official release or depositing on external services.

No official version tag, release date or DOI is assigned.
