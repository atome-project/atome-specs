# atome-specs

Ecosystem-wide continuous physical, mathematical, and numerical specifications for the **[ATOME Project](https://github.com/atome-project)** — covering all six software repositories (`atome-core`, `atome-ndgen`, `atome-mc`, `atome-nuclear`, `atome-astro`, and `atome-results`).

Keeping these specifications in their own Typst-only repository separates ecosystem-level theory and API contracts from individual solver crates (`atome-nuclear`, `atome-mc`, `atome-astro`) and empirical benchmark reports (`atome-results`).

## Specifications

| ID | Entry Point | Output PDF | Scope |
| :--- | :--- | :--- | :--- |
| **`ATOME-SPEC-01`** | [`atome-spec-01-physics.typ`](atome-spec-01-physics.typ) | `export/atome-spec-01-physics.pdf` | Continuous physical & mathematical models: deterministic reactor physics (`SP3`/`P1`, 3D `S_N P_L`), nuclear data (`atome-ndgen`), continuous-energy MC & D–T fusion (`atome-mc`/`atome-continuous-mc`), and cosmology & relativistic astrophysics (`atome-astro`). |
| **`ATOME-SPEC-02`** | [`atome-spec-02-numerics.typ`](atome-spec-02-numerics.typ) | `export/atome-spec-02-numerics.pdf` | Discrete algorithms, FVM/NEM/`DGFEM-P1` solvers, CUDA kernels, event-based MC, GRRT/LBVH/SPH numerics, ecosystem API contracts, and 5-layer formal verification census. |

## Build

Requires [Typst](https://typst.app/).

```sh
make build      # Compile both PDFs into export/
make physics    # Build export/atome-spec-01-physics.pdf
make numerics   # Build export/atome-spec-02-numerics.pdf
make clean      # Remove export/
```

## Layout

| Path | Contents |
| :--- | :--- |
| `atome-spec-01-physics.typ` | Root Typst entrypoint for `ATOME-SPEC-01` |
| `atome-spec-02-numerics.typ` | Root Typst entrypoint for `ATOME-SPEC-02` |
| `sections_physics/` | Chapters 1–9 of `ATOME-SPEC-01` |
| `sections_numerics/` | Chapters 1–7 (incl. `05b`–`05d`) of `ATOME-SPEC-02` |
| `common/` | Shared Typst layout (`template.typ`) and notation (`notation.typ`) |
| `assets/` | Shared vector logo (`logo_atome.svg`) |
| `references.yml` | Hayagriva YAML bibliography |

*Note:* Future releases may split domain-specific specifications (core, Monte Carlo, nuclear, astrophysics) directly within this repository.

## Contact

- **Email:** [contact@atome-project.org](mailto:contact@atome-project.org) · **Website:** [atome-project.org](https://atome-project.org)

## License

- **Documentation & specifications:** Creative Commons Attribution 4.0 ([`LICENSE`](LICENSE)).
- **Build scripts & CI:** MIT License.
