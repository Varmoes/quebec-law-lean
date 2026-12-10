import QuebecLaw.EducationMinistry.Provisions028To055

namespace QuebecLaw.EducationMinistry.Provisions028To055

example : ¬ educationInformationResourceUseRequirementAvailable True True True True True False := by
  simp [educationInformationResourceUseRequirementAvailable]

example : ¬ educationHumanResourcesDisclosureGate True True True True True True False True := by
  simp [educationHumanResourcesDisclosureGate]

example : ¬ educationHumanResourcesDisclosureGate True True True True True False True False := by
  simp [educationHumanResourcesDisclosureGate]

example : educationHumanResourcesDisclosureGate True True True True True False False False := by
  simp [educationHumanResourcesDisclosureGate]

example : ¬ educationDeputySubdelegationAvailable True True False := by
  simp [educationDeputySubdelegationAvailable]

example : ¬ educationDepartmentOrdinarySignatureRequirementSatisfied True False True True True False := by
  simp [educationDepartmentOrdinarySignatureRequirementSatisfied]

example : educationDepartmentOrdinarySignatureRequirementSatisfied True False True False True False := by
  simp [educationDepartmentOrdinarySignatureRequirementSatisfied]

example : ¬ educationDepartmentFacsimileSignatureValid True True False := by
  simp [educationDepartmentFacsimileSignatureValid]

example : ¬ educationArchiveCertifiedCopyAuthentic False True True := by
  simp [educationArchiveCertifiedCopyAuthentic]

end QuebecLaw.EducationMinistry.Provisions028To055
