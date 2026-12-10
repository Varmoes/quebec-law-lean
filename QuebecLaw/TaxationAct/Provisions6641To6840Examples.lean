import QuebecLaw.TaxationAct.Provisions6641To6840

namespace QuebecLaw.TaxationAct.Provisions6641To6840

private def verified : Context := ⟨fun _ => True⟩

example : financialCentreStandaloneExpenseLimit verified False 375000 :=
  ⟨trivial, id, rfl⟩

example : renewableStandaloneCumulativeLimitBalance verified False 25000000 75000000 :=
  ⟨trivial, id, by decide⟩

example : sharedCustodyCareThreshold verified True True 40 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ sharedCustodyCareThreshold verified True True 39 := by
  intro h
  exact (by decide : ¬ (40 : Std.Internal.Rat) ≤ 39) h.2.2.2

example : familyAllowanceBaseYear verified 2026 6 2024 :=
  ⟨trivial, by decide, by decide, rfl⟩

example : familyAllowanceBaseYear verified 2026 7 2025 :=
  ⟨trivial, by decide, by decide, rfl⟩

example : bereavedParentContinuationWindow verified True False True True 12 :=
  ⟨trivial, trivial, id, trivial, trivial, by decide, by decide⟩

example : ¬ familyAllowanceContestSixtyDays ⟨fun _ => False⟩ True 5 65 := by
  intro h
  exact h.1

end QuebecLaw.TaxationAct.Provisions6641To6840
