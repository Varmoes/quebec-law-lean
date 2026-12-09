# quebec-law-lean

Incremental formalization of Quebec law in Lean 4.

Not "all of Quebec law" — a growing library, one module per area of law, with each
rule citing its source provision. Discretionary standards are explicit parameters.

## Layout
- `QuebecLaw/Basic.lean` — shared conventions
- `QuebecLaw/CivilCode/` — Civil Code of Québec (starting with Persons, art. 153)

## Build
    lake build

Status: scaffold only; not yet compiled (Lean toolchain wasn't available in the authoring environment).
