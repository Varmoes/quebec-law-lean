import QuebecLaw.ProfessionalCode.RespiratoryTherapistCompanyPractice

namespace QuebecLaw.ProfessionalCode.RespiratoryTherapistCompanyPractice

example : ¬continuationAfterNoticePermitted True False 16 := by
  simp [continuationAfterNoticePermitted]
example : requiredProfessionalClass true = .respiratoryTherapists := rfl
example : ¬firmGovernanceCompliant 50 100 3 5 3 5 False True True := by
  simp [firmGovernanceCompliant, strictMajority]
example : ¬jointDeclarationAllowed 1 True := by simp [jointDeclarationAllowed]
example : ¬monetarySecurityMinimumsMet 1000000 999999 := by simp [monetarySecurityMinimumsMet]
example : RequiredDocument.partnerRegister ∈ disclosureDocuments .partnership := by decide
example : ¬transitionComplianceMet 20111201 20131228 := by simp [transitionComplianceMet]

end QuebecLaw.ProfessionalCode.RespiratoryTherapistCompanyPractice
