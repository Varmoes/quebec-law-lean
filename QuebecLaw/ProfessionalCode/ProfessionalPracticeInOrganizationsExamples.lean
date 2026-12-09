import QuebecLaw.ProfessionalCode.ProfessionalPracticeInOrganizations

namespace QuebecLaw.ProfessionalCode.ProfessionalPracticeInOrganizations

example : ¬ professionalPracticeWithinOrganizationPermitted True True True True True True False :=
  by simp [professionalPracticeWithinOrganizationPermitted]

example : professionalPracticeWithinOrganizationPermitted True True True True True False False :=
  by simp [professionalPracticeWithinOrganizationPermitted]

example : ¬ organizationalLiabilitySecurityComplies True False True := by
  simp [organizationalLiabilitySecurityComplies]

example : frenchLlpDesignationRecognized "S.E.N.C.R.L." := by
  simp [frenchLlpDesignationRecognized]

example : llpMemberShieldApplies True True True True := by
  simp [llpMemberShieldApplies]

example : ¬ continuationConsequencesComply True True False := by
  simp [continuationConsequencesComply]

example : ¬ nonQuebecOrganizationalPracticePermitted True True True True False := by
  simp [nonQuebecOrganizationalPracticePermitted]

end QuebecLaw.ProfessionalCode.ProfessionalPracticeInOrganizations
