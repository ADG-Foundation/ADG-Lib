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

## Origin of the problems

The problems were translated from the sources below. The header of each file gives the source, the original name of
the problem and the references (fields `Source` and `Refs`).

| Source | `Theorems/` | `Unknown/` |
|---|---|---|
| Examples of [Java Geometry Expert](https://github.com/kovzol/Java-Geometry-Expert) (JGEX), by Ye, Chou and Gao | 348 | 48 |
| Problem sets of [Newclid](https://github.com/Newclid/Newclid), by Sicca et al., which include those of [AlphaGeometry](https://github.com/google-deepmind/alphageometry), by Trinh et al.: IMO, IMO shortlist and USAMO problems, JGEX examples, and others | 237 | 191 |
| Collection of theorems of [GCLC](https://github.com/janicicpredrag/gclc), by Janičić, mostly gathered by Predović | 53 | 32 |
| [Geometry Machine Revisited](https://doi.org/10.1007/s10472-026-10016-2), by Janičić and Narboux: theorems of Gelernter, Goldstein and Flenner | 15 | 0 |
| Official statements of the [International Mathematical Olympiad](https://www.imo-official.org), formalised for this corpus | 8 | 11 |
| **Total** | **661** | **282** |

Some formulations of IMO problems in the Newclid row were corrected or rewritten after the official statements; their
headers cite both sources.

The corpus was copied from `TPTP-ADGlib` in the Tarski2IMO repository, by Predrag Janičić and Julien Narboux, commit
1786e19a0; only the paths of the `include` directives were changed.

## License

This corpus (the TPTP files and the axioms) is free: you can redistribute it and/or modify it under the terms of the
GNU General Public License, version 3 or later (`GPL-3.0-or-later`); see [LICENSE](LICENSE).

This license is compatible with those of the sources: JGEX is under the GPL, Newclid and AlphaGeometry are under the
Apache License 2.0, and GCLC is under the MIT License. Their notices are in [NOTICE.md](NOTICE.md).
