# Network data sources and verification

The three case blocks in the reduced `FB_system_Data.m` are unchanged excerpts from the author's March 2019 archive. The following comparisons identify benchmark provenance and variant differences; they do not establish that the archived file was copied from MATPOWER or grant permission to redistribute third-party material.

## Source references

| Case | Original benchmark reference | Independently available comparison |
| --- | --- | --- |
| 10-bus | Y. Baghzouz and S. Ertem, "Shunt capacitor sizing for radial distribution feeders with distorted substation voltages," IEEE Transactions on Power Delivery, 5(2), 650–657, 1990. [DOI](https://doi.org/10.1109/61.53067). | [MATPOWER case10ba](https://github.com/MATPOWER/matpower/blob/master/data/case10ba.m) |
| 33-bus | M. E. Baran and F. F. Wu, "Network reconfiguration in distribution systems for loss reduction and load balancing," IEEE Transactions on Power Delivery, 4(2), 1401–1407, 1989. [DOI](https://doi.org/10.1109/61.25627). | [MATPOWER case33bw](https://github.com/MATPOWER/matpower/blob/master/data/case33bw.m) |
| 69-bus | M. E. Baran and F. F. Wu, "Optimal capacitor placement on radial distribution systems," IEEE Transactions on Power Delivery, 4(1), 725–734, 1989. [DOI](https://doi.org/10.1109/61.19265). | [MATPOWER case69](https://github.com/MATPOWER/matpower/blob/master/data/case69.m) |

A later open-access benchmark compilation is H. R. E. H. Bouchekara, "Comprehensive Review of Radial Distribution Test Systems," TechRxiv preprint, 2020, [DOI](https://doi.org/10.36227/techrxiv.12578648.v1), distributed under CC BY 4.0. Its license applies to material the author is entitled to license; it is not assumed to clear every underlying dataset.

## Comparison with MATPOWER case files

Comparison date: 2026-12-05. Compared load P and Q (kW/kVAr), and energized branch endpoints and R/X (ohms), using the raw case-file values before per-unit conversion. Open ties, MATPOWER generator/cost settings, and other metadata were excluded. The candidate uses a 100 MVA base; the comparison is in physical units.

- 10-bus: all 10 load rows and 9 energized branches agree.
- 33-bus: all 33 load rows and 32 energized branch endpoint pairs agree; three branch rows differ in impedance.
- 69-bus: all 68 branch endpoint pairs agree; seven load rows and two branch impedance rows differ.

### IEEE 33-bus: impedance differences (ohms)

| Branch | Archived R | Archived X | MATPOWER R | MATPOWER X |
| --- | ---: | ---: | ---: | ---: |
| 1–2 | 0.0922 | 0.0477 | 0.0922 | 0.047 |
| 7–8 | 1.7114 | 1.2351 | 0.7114 | 0.2351 |
| 9–10 | 1.040 | 0.740 | 1.044 | 0.740 |

The alternative 7–8 impedance is already commented in the archive; the independent 202.6666 kW calculation changes only that impedance, not the other differences. It is not claimed to be an exact reproduction of the MATPOWER case.

### IEEE 69-bus: load differences (kW/kVAr)

| Bus | Archived P | Archived Q | MATPOWER P | MATPOWER Q |
| --- | ---: | ---: | ---: | ---: |
| 13 | 8 | 5 | 8 | 5.5 |
| 22 | 5 | 3.5 | 5.3 | 3.5 |
| 36 | 26 | 18.55 | 26 | 18.6 |
| 37 | 26 | 18.55 | 26 | 18.6 |
| 45 | 39.22 | 26.3 | 39.2 | 26.3 |
| 46 | 39.22 | 26.3 | 39.2 | 26.3 |
| 53 | 4.35 | 3.5 | 4.3 | 3.5 |

### IEEE 69-bus: impedance differences (ohms)

| Branch | Archived R | Archived X | MATPOWER R | MATPOWER X |
| --- | ---: | ---: | ---: | ---: |
| 13–14 | 1.044 | 0.345 | 1.044 | 0.34 |
| 51–52 | 0.331 | 0.1114 | 0.3319 | 0.114 |

No values have been changed. The archived variants are retained to support reproducibility of the associated research.

## Redistribution status

Public availability and numerical agreement are not proof of permission to redistribute the archived compilation. MATPOWER's BSD license covers its code, not automatically its case data. See its [license](https://matpower.org/license/) and [user's manual](https://matpower.org/docs/MATPOWER-manual.pdf). Dataset ownership, applicable database rights and any required third-party permission must be resolved before public release.

The reproduced 33- and 69-bus figures are attributed to Selim et al., IEEE Access (2020), Figures 3 and 9, [DOI](https://doi.org/10.1109/ACCESS.2020.2980245). The original article was rechecked: its first page explicitly states CC BY 4.0, and the two figure captions identify the network diagrams. [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) permits reuse with appropriate attribution, subject to third-party material exceptions. These notices do not license the separate MATLAB network-data file.

**Rights review, 2026-12-05:** the benchmark references and numerical provenance are documented above. MATPOWER's license terms exclude its case data from the code's BSD grant; the open-access review's CC BY grant covers only material within its licensor's rights. No source-specific permission covering the complete archived 10-, 33- or 69-bus data variants has been established. These datasets and their associated derived results remain private pending clearance. The author-authorized [software-only BSD-3-Clause grant](LICENSE-SOFTWARE.md) does not extend to them.

The independent voltage profiles and results are derived from the archived data. They are not MATLAB execution logs. No general license over all files is asserted.
