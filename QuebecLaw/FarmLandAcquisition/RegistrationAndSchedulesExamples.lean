import QuebecLaw.FarmLandAcquisition.RegistrationAndSchedules

namespace QuebecLaw.FarmLandAcquisition.RegistrationAndSchedules

private def completeDocuments : AuthorizationDocuments := ⟨True, True, True, True, True, True⟩

example : ¬ originalRepealApplies 37 True True := by simp [originalRepealApplies]
example : ¬ declarationClauseComplies True False := by simp [declarationClauseComplies]
example : submissionPackageComplies completeDocuments True False := by
  simp [submissionPackageComplies, completeDocuments]
example : ¬ submissionPackageComplies completeDocuments False False := by
  simp [submissionPackageComplies, completeDocuments]
example : ¬ applicantInformationComplete .corporationWithShareCapital True True False True := by
  simp [applicantInformationComplete]
example : applicantInformationComplete .corporationWithoutShareCapital False True False True := by
  simp [applicantInformationComplete]

end QuebecLaw.FarmLandAcquisition.RegistrationAndSchedules
