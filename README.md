# EPFL Combinational Benchmark LUT-6 Size Records

Seven 6-input LUT (`K <= 6`) combinational networks improving on the EPFL combinational benchmark size records (`lsils/benchmarks`, DAC 2026 table).

All networks were synthesized from the upstream reference `.aig` files without reading `best_results`, and verified for combinational equivalence with Berkeley ABC (`cec`) and structural combinational validity (zero latches/flip-flops, `max_fanin <= 6`) with Yosys.

## Results

| Benchmark | Previous LUT-6 | New LUT-6 | Delta | Levels | File |
|---|---:|---:|---:|---:|---|
| `sin` | 994 | **722** | -272 (-27.4%) | 74 | `circuits/sin.blif` |
| `multiplier` | 4,282 | **3,690** | -592 (-13.8%) | 128 | `circuits/multiplier.blif` |
| `arbiter` | 259 | **238** | -21 (-8.1%) | 61 | `circuits/arbiter.blif` |
| `voter` | 1,145 | **1,065** | -80 (-7.0%) | 18 | `circuits/voter.blif` |
| `square` | 2,894 | **2,865** | -29 (-1.0%) | 139 | `circuits/square.blif` |
| `sqrt` | 2,958 | **2,947** | -11 (-0.4%) | 1,167 | `circuits/sqrt.blif` |
| `div` | 3,082 | **3,071** | -11 (-0.4%) | 1,075 | `circuits/div.blif` |

## Verification

Requires Berkeley `abc`, `yosys` (optional structural check), and the upstream [`lsils/benchmarks`](https://github.com/lsils/benchmarks) checkout:

```bash
git clone https://github.com/lsils/benchmarks /tmp/epfl-benchmarks
./verify.sh /tmp/epfl-benchmarks
```

`verify.sh` checks `SHA256SUMS.txt`, confirms `max_fanin <= 6` and zero sequential elements, and runs `abc -c "cec <ref.aig> <circuits/name.blif>"` on all seven networks.

## Method

Generated autonomously by Continua AI's solver loop combining structural decomposition, folded-ROM cofactor sharing, CaDiCaL SAT-based exact LUT covering, and parallel MFFC window resynthesis over CPU cores.
