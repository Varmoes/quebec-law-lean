import QuebecLaw.EnvironmentalEnforcement.Provisions050To098

namespace QuebecLaw.EnvironmentalEnforcement.Provisions050To098

example : ¬ offenceAttributedToParty True True True := fun h => h.2.2 trivial
example : additionalBenefitFineAllowed True 5000 5000 := ⟨trivial, by decide⟩
example : penalProceedingTimely False True True := Or.inr ⟨trivial, trivial⟩
example : specialClaimIssuerMatches .administrativePenalty 22 := rfl
example : ordinaryInterestAccrualBegins False 31 := ⟨id, by decide⟩
example : ¬ registerInformationPublic True False True := fun h => h.2.2 trivial
example : ¬ reviewDecisionContestationTimely True 31 := fun h => (by decide : ¬ 31 ≤ 30) h.2
example : formerRegulationDeemedUnderAct .soilTraceabilityFees 90 := rfl

end QuebecLaw.EnvironmentalEnforcement.Provisions050To098
