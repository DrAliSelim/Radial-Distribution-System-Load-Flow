# Radial Distribution System Load Flow

MATLAB implementation of the backward/forward sweep (BFS) power flow method for radial distribution networks. The package provides a compact computational foundation for distribution system analysis, voltage profile assessment, and studies of distributed energy resource integration.

## Scope

This private release candidate contains three radial test systems: 10-, IEEE 33- and IEEE 69-bus. The original backward/forward sweep solver is unchanged. The network-data file is a reduced edition of the March 2019 archive: only the three selected case blocks are retained, byte for byte. No numerical values, DG settings or solver interface have been changed. Other archived cases are outside this edition. The author reports that the code works. Independent MATLAB execution logs and redistribution clearance have not been supplied.

## Key features

- Iterative backward/forward sweep load flow using complex bus voltages and branch currents.
- Per-unit representation of network impedances and active/reactive power demands.
- Bus voltage magnitude and phase-angle calculations.
- Internal calculation of branch and total active/reactive power losses.
- Built-in data for three radial distribution test networks.
- Standalone MATLAB functions suitable for integration with distribution network planning and optimization studies.

## Test systems

| Number of buses | Base voltage (kV) |
| ---: | ---: |
| 10 | 23 |
| 33 | 12.66 |
| 69 | 12.66 |

All included cases use a 100 MVA power base. Network data are defined in `FB_system_Data.m`.

## Network diagrams

The following original published network diagrams are reproduced from Selim et al., IEEE Access (2020), [DOI: 10.1109/ACCESS.2020.2980245](https://doi.org/10.1109/ACCESS.2020.2980245), under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

### IEEE 33-bus system

![IEEE 33-bus single-line diagram](figures/ieee33_published_figure3.png)

*Source: Selim et al. (2020), Figure 3.*

### IEEE 69-bus system

![IEEE 69-bus single-line diagram](figures/ieee69_published_figure9.jpg)

*Source: Selim et al. (2020), Figure 9.*

### 10-bus system

![10-bus single-line diagram](figures/bus010_diagram.svg)

*Reconstructed from the energized branch endpoints in the archived `FB_system_Data.m`; schematic, not geographic.*

## Base-case reference results

These independently calculated reference cases use the unchanged branch and load data, constant PQ loads, no DG injections, a 1.0 p.u. slack voltage and a complex-current backward/forward sweep with complex-voltage tolerance 10⁻¹² p.u. These are **not execution logs or validation of the archived MATLAB function**. Each candidate reference case was checked for convergence, branch voltage-drop consistency and power balance, and its active losses were compared with a published base-case value. Numerical agreement is not a redistribution license or proof of execution of the archived solver.

| System | Active losses (kW) | Reactive losses (kVAr) | Minimum voltage (p.u.) | Bus | Published active losses (kW) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 10-bus | 783.7785 | 1036.4744 | 0.837504 | 10 | 783.7784 |
| IEEE 33-bus | 210.9876 | 143.1284 | 0.903778 | 18 | 210.9862 |
| IEEE 69-bus | 224.9520 | 102.1466 | 0.909191 | 65 | 224.95 |

[Reference summary and numerical checks](results/basecase_reference_summary.csv).

### 10-bus

![10-bus voltage profile](figures/bus010_voltage_profile.svg)

[Bus voltage CSV](results/bus010_basecase_voltage.csv). Published comparison: [Optimal Reactive Power Injection in Distribution Networks to Maximize Cost Savings Via AOA (2023)](https://dergipark.org.tr/en/pub/ecjse/article/1270783).

### IEEE 33-bus

![IEEE 33-bus voltage profile](figures/ieee33_voltage_profile.svg)

[Bus voltage CSV](results/ieee33_basecase_voltage.csv). Published comparison: [Selim et al., Sustainability (2021), DOI: 10.3390/su13126644](https://doi.org/10.3390/su13126644), Table 2.

### IEEE 69-bus

![IEEE 69-bus voltage profile](figures/ieee69_voltage_profile.svg)

[Bus voltage CSV](results/ieee69_basecase_voltage.csv). Published comparison: [Selim et al., IEEE Access (2020), DOI: 10.1109/ACCESS.2020.2980245](https://doi.org/10.1109/ACCESS.2020.2980245).

### Data variants and verification scope

- IEEE 33-bus: the supplied 7–8 branch uses R = 1.7114 Ω and X = 1.2351 Ω. The alternative values 0.7114 Ω and 0.2351 Ω are commented in the original data. Changing only those values in a separate independent calculation produces 202.6666 kW, 135.2360 kVAr and a minimum voltage of 0.913096 p.u. at bus 18, consistent in active loss and minimum voltage with [Selim et al., IET GTD, DOI: 10.1049/gtd2.12019](https://doi.org/10.1049/gtd2.12019) (202.67 kW, 0.9131 p.u.). The archived configuration is unchanged; the alternative is not an output of the supplied default case.
- The author reported that the code works (2026-12-05). This is author confirmation; no independently observed MATLAB runtime or per-case execution log is claimed.

## MATLAB files

| File | Description |
| --- | --- |
| `FB_load_flow_basecase.m` | Backward/forward sweep load-flow solver for the base operating condition. |
| `FB_system_Data.m` | Bus demands, branch impedances, DG data and network base quantities. |

## Getting started

Clone or download the repository, open MATLAB, and set the repository directory as the current folder. To calculate the voltage profile of the 33-bus distribution system, run:

```matlab
[vbp, P, Q, nob, MVAb] = FB_load_flow_basecase(33);
```

### Function outputs

| Variable | Description | Unit |
| --- | --- | --- |
| `vbp(:,1)` | Bus voltage magnitude | p.u. |
| `vbp(:,2)` | Bus voltage phase angle | degrees |
| `P` | Active load demand vector | p.u. |
| `Q` | Reactive load demand vector | p.u. |
| `nob` | Number of buses | — |
| `MVAb` | Base apparent power | MVA |

The base-case solver represents load demand without active DG injections. Power losses are calculated internally; they are not returned by the existing function interface.

### Voltage profile example

```matlab
[vbp, ~, ~, nob, ~] = FB_load_flow_basecase(33);
plot(1:nob, vbp(:,1), '-o', 'LineWidth', 1.5);
xlabel('Bus number');
ylabel('Voltage magnitude (p.u.)');
grid on;
```

To obtain the minimum bus voltage and its location:

```matlab
[Vmin, bus_min] = min(vbp(:,1));
fprintf('Minimum voltage: %.6f p.u. at bus %d\n', Vmin, bus_min);
```

## Research applications

The package supports base-case analysis and provides a computational starting point for distributed generation allocation, voltage profile improvement, loss minimization, and optimization-based distribution system planning.

## Related publication

A. Selim, S. Kamel, A. S. Alghamdi, and F. Jurado, "Optimal Placement of DGs in Distribution System Using an Improved Harris Hawks Optimizer Based on Single- and Multi-Objective Approaches," *IEEE Access*, 2020. [https://doi.org/10.1109/ACCESS.2020.2980245](https://doi.org/10.1109/ACCESS.2020.2980245).

## Author

**Dr. Ali Selim**  
Associate Professor, Aswan University, Egypt  
Postdoctoral Researcher, University of Jaén, Spain  
Research interests: power systems, active distribution networks, renewable energy integration, and computational intelligence.  
[GitHub profile](https://github.com/DrAliSelim)

[ORCID](https://orcid.org/0000-0002-3034-2592) · [Google Scholar](https://scholar.google.com/citations?user=HrLDECgAAAAJ&hl=en) · [Scopus](https://www.scopus.com/authid/detail.uri?authorId=56992701400) · [University of Jaén research profile](https://investigacion.ujaen.es/investigadores/364098/detalle) · [ResearchGate](https://www.researchgate.net/profile/Ali-Selim-5) · [LinkedIn](https://www.linkedin.com/in/ali-selim-93aa6529b/)

## Dataset sources and redistribution status

See [DATA_SOURCES.md](DATA_SOURCES.md) for the original benchmark references, row-by-row comparison with MATPOWER data, archived variants and redistribution status. No network values have been changed. Published numerical agreement does not itself establish redistribution rights.

## Licensing status

The author has authorized [BSD-3-Clause for the original solver](LICENSE-SOFTWARE.md), limited to the rights held by the author in `FB_load_flow_basecase.m`. It is not a repository-wide license. No redistribution clearance has been established for the archived network-data compilation or associated derived data. The IEEE Access figures retain their CC BY 4.0 attribution, subject to third-party rights. The repository must remain private pending data-rights clearance, a verified independent backup and Git-history cleanup, and explicit publication approval.

See the [proposed v1.0.0 release notes](RELEASE_NOTES.md) for verification scope and remaining release gates.

## Citation

For research using this repository, please acknowledge the software and cite the related publication where applicable.

```bibtex
@article{selim2020ihho,
  author  = {Selim, Ali and Kamel, Salah and Alghamdi, Ali S. and Jurado, Francisco},
  title   = {Optimal Placement of DGs in Distribution System Using an Improved Harris Hawks Optimizer Based on Single- and Multi-Objective Approaches},
  journal = {IEEE Access},
  year    = {2020},
  doi     = {10.1109/ACCESS.2020.2980245}
}
```
