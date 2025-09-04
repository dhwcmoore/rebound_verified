# rebound_verified

Formal, machine-checked Coq proofs that back the paper:

**“Formal Verification and the End of a Thirty-Year Controversy: Market-Conditional Validity in Energy Rebound Analysis.”**

This repo contains a compact, dependency-light proof suite that shows:
- **Wei backfire equivalence:** `WeiBackfire sigma eta <-> sigma + eta > 1`.
- **Market-conditional validity:** in Saunders-type markets, contextual backfire iff `sigma + eta > 1`.
- **Capital amplification / damping:** extending Wei’s θ with a capital term increases or decreases rebound risk as expected.

All files compile **without any `Admitted`** and use only Coq's standard library.

## Layout

```
rebound_verified/
├── src/
│   ├── Core.v                  # Market structure, energy econ core, Wei & Saunders primitives
│   ├── Markets.v               # Contextual rebound + market-conditional validity theorem
│   ├── Capital.v               # Capital adjustment results + simple policy toy
│   └── AppendixCoqSnippets.v   # Small snippets mirrored in the paper's appendix
├── _CoqProject                 # Logical path and file list
├── README.md
├── LICENSE
└── .gitignore
```

## Build (quick start)

You need Coq installed (any reasonably recent 8.17+ or 8.18/8.19 should work).

### Option A: compile files one-by-one

From the repo root:
```bash
coqc -Q src Rebound src/Core.v
coqc -Q src Rebound src/Markets.v
coqc -Q src Rebound src/Capital.v
coqc -Q src Rebound src/AppendixCoqSnippets.v
```

### Option B: use coq_makefile (recommended)

From the repo root:
```bash
coq_makefile -f _CoqProject -o Makefile
make -j
```

This will build all `.vo` files in `src/` under the logical prefix `Rebound`.

## Mapping: Paper Propositions → Coq Identifiers

| Paper label | Coq definition / theorem (module) |
| --- | --- |
| Wei backfire equivalence | `wei_backfire_iff` (*TheoreticalFrameworks* in `Core.v`) |
| Market-conditional validity | `market_conditional_validity` (*MarketConditionalValidity* in `Markets.v`) |
| Capital amplifies rebound | `capital_amplifies_rebound` (*CapitalAdjustment* in `Capital.v`) |
| Capital dampens rebound | `capital_dampens_rebound` (*CapitalAdjustment* in `Capital.v`) |

> **Note on small-gain Saunders ⇔ Wei correspondence:** The repo includes a **commented proof sketch** in `Core.v` describing an MVT-based approach to show that a positive Saunders threshold at \(g>1\) implies `sigma + eta - 1 > 0`. This is optional and not needed for compilation.

## Reproducibility

- Coq standard library only; no external plugins.
- Logical path used: `-Q src Rebound`.
- The appendix snippets in the paper are exact subsets of the code in this repo.

## License

MIT. See `LICENSE`.

