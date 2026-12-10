import QuebecLaw.Railways.Provisions031To060

namespace QuebecLaw.Railways.Provisions031To060

example : interimDecisionAvailable True True := ⟨trivial, trivial⟩
example : ¬ awardFormComplies True False := fun h => h.2
example : subjectEligibleForRegulation .competenceAndMediationFees := by
  unfold subjectEligibleForRegulation authorizedRegulationSubjects
  decide
example : statutoryFineInRange True 6000 := ⟨trivial, by decide, by decide⟩
example : ¬ statutoryFineInRange True 6001 := fun h => (by decide : ¬ 6001 ≤ 6000) h.2.2
example : competenceObligationAppliesToTransitionCompany True 19940701 :=
  ⟨trivial, by decide⟩

end QuebecLaw.Railways.Provisions031To060
