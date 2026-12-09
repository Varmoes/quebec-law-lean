/-!
# Shared foundations

Conventions used across the library:

* Each legal rule is a definition carrying a docstring that cites its source
  (e.g. `C.c.Q. art. 153`).
* Provisions that call for judicial discretion ("reasonable", "serious reason", ...)
  are modelled as explicit parameters or hypotheses, never silently decided.
-/

namespace QuebecLaw

/-- A citation to a provision of Quebec law. -/
structure Citation where
  instrument : String
  article    : String
  deriving Repr, DecidableEq

end QuebecLaw
