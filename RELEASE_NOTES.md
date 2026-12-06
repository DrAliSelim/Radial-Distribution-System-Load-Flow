# Radial Distribution System Load Flow — v1.0.0

## Overview

Initial software edition of a MATLAB-based backward/forward sweep load flow package for radial distribution networks, supporting reproducible research in distribution system analysis and optimization.

## Key features

- Original backward/forward sweep MATLAB solver, unchanged from the March 2019 archived implementation.
- Three radial distribution test systems: 10-, 33-, and 69-bus networks, retaining the original selected network data and function interface.
- Network single-line diagrams, voltage profiles, reference active and reactive power losses, and bus-level voltage CSV files.
- Benchmark comparisons with published research, academic citation metadata, and documented data sources.

## Numerical verification

Independent base-case reference calculations were checked for branch voltage-drop consistency and power balance. These reference results are not MATLAB execution logs. Network data variants and comparisons with MATPOWER reference cases are documented in [DATA_SOURCES.md](DATA_SOURCES.md).

## Licensing and attribution

The original MATLAB solver is distributed under [BSD-3-Clause](LICENSE-SOFTWARE.md), to the extent of the author's rights. The author confirms permission to redistribute the included network data. Network datasets and reproduced figures are subject to their respective rights and attribution requirements; see [DATA_SOURCES.md](DATA_SOURCES.md).
