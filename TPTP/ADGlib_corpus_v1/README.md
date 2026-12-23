# ADGlib corpus, version 1

Conjectures of Euclidean plane geometry in TPTP format (FOF), and the axioms (lemmas) used to prove them.

| Directory | Content |
|---|---|
| `Theorems/` | 661 conjectures proved automatically |
| `Unknown/` | 282 conjectures not proved so far (for two of them, only some parts are proved) |
| `Axioms/` | the axioms, split by geometry: neutral or Euclidean, in any dimension or in the plane (`_2D`); the `ADGlib_unused_*` files hold additional axioms, which only a few conjectures include |

The predicate and function symbols are described in the
[ADGlib signature](https://adg-foundation.github.io/ADG-Lib/).

The `include` directives are relative to this directory (`include('Axioms/ADGlib_neutral.ax')`), so give it to the
provers as the include path: the option `--include` for Vampire, the environment variable `TPTP` for E. For example,
from this directory:

```
vampire --include . --mode casc Theorems/gclc_thm_orthocenter.p
TPTP=$PWD eprover --auto -s Theorems/gclc_thm_orthocenter.p
```

Source: `TPTP-ADGlib` in the Tarski2IMO repository, commit 1786e19a0; only the paths of the
`include` directives were changed.
