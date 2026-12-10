import QuebecLaw.CreeInuitNaskapiEducation.Provisions801To835

namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions801To835

example : committeeComposition 4 1 5 := by
  unfold committeeComposition
  decide

example : ¬ qualifiedVoterOrMember True True True 17 := by
  simp [qualifiedVoterOrMember]

example : committeeMemberTerm true = 1 := rfl

example : committeeMemberTerm false = 2 := rfl

example : ¬ electedVacancyMinisterMayAppoint True 60 := by
  simp [electedVacancyMinisterMayAppoint]

example : electedVacancyMinisterMayAppoint True 61 := by
  simp [electedVacancyMinisterMayAppoint]

example : ¬ secondaryLevelGate True False 3 := by
  simp [secondaryLevelGate]

example : ¬ inApplicableEdition False (provisionalAgreementMeasures True) := by
  simp [inApplicableEdition]

end QuebecLaw.CreeInuitNaskapiEducation.Provisions801To835
