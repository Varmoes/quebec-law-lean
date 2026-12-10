import QuebecLaw.SupplementalPensions.Provisions001To115

namespace QuebecLaw.SupplementalPensions.Provisions001To115

private def verified : Context := ⟨fun _ => True⟩

example : planEffectiveDate verified 101 100 100 :=
  ⟨trivial, rfl⟩

example : terminatedPlanDeemedRevocation verified True 130 120 190 :=
  ⟨trivial, trivial, rfl⟩

example : ordinaryEmployeeEligibility verified True False 0 70000 700 :=
  ⟨trivial, trivial, id, Or.inr (by decide)⟩

example : ¬ smallAccruedValueRefund verified True 10000 50000 := by
  intro h
  exact (by decide : ¬ (10000 : Std.Internal.Rat) * 5 < 50000) h.2.2

example : smallAccruedValueRefund verified True 9999 50000 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ pensionAlreadyPaidProtection ⟨fun _ => False⟩ 1 2 := by
  intro h
  exact h.1

end QuebecLaw.SupplementalPensions.Provisions001To115
