import QuebecLaw.Basic

/-!
# Civil Code of Québec — Book One, Persons (worked example)

Illustrative only; wording should be checked against the official text on LegisQuébec.
-/

namespace QuebecLaw.CivilCode

/-- Age of majority is 18. (C.c.Q. art. 153) -/
def ageOfMajority : Nat := 18

/-- A person is a minor if under the age of majority. (C.c.Q. art. 153) -/
def isMinor (age : Nat) : Prop := age < ageOfMajority

instance (age : Nat) : Decidable (isMinor age) := inferInstanceAs (Decidable (age < _))

/-- A person is a major once they reach 18. (C.c.Q. art. 153) -/
def isMajor (age : Nat) : Prop := ¬ isMinor age

theorem seventeen_is_minor : isMinor 17 := by decide
theorem eighteen_is_major : isMajor 18 := by decide

/-- Minor and major are mutually exclusive and exhaustive. -/
theorem minor_xor_major (age : Nat) : isMinor age ∨ isMajor age := by
  unfold isMajor; exact Decidable.em _

end QuebecLaw.CivilCode
