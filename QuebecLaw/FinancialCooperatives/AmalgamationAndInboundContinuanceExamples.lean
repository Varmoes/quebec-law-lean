import QuebecLaw.FinancialCooperatives.AmalgamationAndInboundContinuance

namespace QuebecLaw.FinancialCooperatives.AmalgamationAndInboundContinuance

example : ¬ affiliationAllowsAmalgamation [some 1, none, some 2] :=
  fun h => (by decide : 1 ≠ 2) (h 1 2 (by decide) (by decide))
example : absorptionThresholdMet 25 100 := by unfold absorptionThresholdMet; decide
example : ¬ absorptionThresholdMet 26 100 := by unfold absorptionThresholdMet; decide
example : ¬ simpleAbsorptionApprovalCompliant True True False := fun h => h.2.2
example : continuanceEligible True True False False True True :=
  ⟨trivial, trivial, Or.inr trivial, trivial⟩
example : ¬ continuanceReportMustBeForwarded True False := And.right
example : continuanceEffectsAttach True 5 5 := ⟨trivial, Nat.le_refl _⟩
example : ¬ continuanceHeadOfficeDeemedAtFederationOffice True False := And.right

end QuebecLaw.FinancialCooperatives.AmalgamationAndInboundContinuance
