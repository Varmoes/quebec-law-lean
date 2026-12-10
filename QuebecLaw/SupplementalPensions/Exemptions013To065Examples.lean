import QuebecLaw.SupplementalPensions.Exemptions013To065

namespace QuebecLaw.SupplementalPensions.Exemptions013To065

private def verified : Context := ⟨fun _ => True⟩

example : earliestDeferralEnd verified True 100 120 100 :=
  ⟨trivial, trivial, rfl⟩

example : employerWithdrawalNotice verified True True False False :=
  ⟨trivial, trivial, trivial, id⟩

example : mergerStatementDeadline verified True 22 52 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : ¬ mergerStatementDeadline verified True 22 53 := by
  intro h
  exact (by decide : ¬ 53 ≤ 22 + 30) h.2.2.2

example : auditExemptionCategories verified False False 4999999 :=
  ⟨trivial, Or.inr (Or.inr (by decide))⟩

example : ¬ auditExemptionCategories verified False False 5000000 := by
  rintro ⟨_, h | h | h⟩
  · exact h
  · exact h
  · exact (by decide : ¬ (5000000 : Std.Internal.Rat) < 5000000) h

example : ¬ connectedPlanEligibility ⟨fun _ => False⟩ True True False False := by
  intro h
  exact h.1

end QuebecLaw.SupplementalPensions.Exemptions013To065
