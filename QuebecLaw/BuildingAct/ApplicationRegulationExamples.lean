import QuebecLaw.BuildingAct.ApplicationRegulation

namespace QuebecLaw.BuildingAct.ApplicationRegulation

example : ontarioContractorSkillsExemption True True True True .legalPerson 0 5 := by
  simp [ontarioContractorSkillsExemption]

example : ¬ ontarioContractorSkillsExemption True True True True .other 2 5 := by
  simp [ontarioContractorSkillsExemption]

example : ¬ newBrunswickContractorSkillsExemption True True True True
    .plumbingOrElectrical 5 4 8 := by
  simp [newBrunswickContractorSkillsExemption]

example : newBrunswickContractorSkillsExemption True True True True .specifiedHeating 5 0 5 := by
  simp [newBrunswickContractorSkillsExemption]

example : unsuccessfulTenderReimbursementRequired True True True True 15 := by
  simp [unsuccessfulTenderReimbursementRequired]

example : ¬ tenderReimbursementTimely True True 16 := by
  simp [tenderReimbursementTimely]

example : ¬ newfoundlandOrLabradorContractorSkillsExemption True True True True
    .soleProprietorshipOrCoveredPartnership 4 := by
  simp [newfoundlandOrLabradorContractorSkillsExemption]

example : ¬ petroleumInstallationCertificateExemption False True True True := by
  simp [petroleumInstallationCertificateExemption]

end QuebecLaw.BuildingAct.ApplicationRegulation
