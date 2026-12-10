import QuebecLaw.PrivateEducation.Provisions001To061

namespace QuebecLaw.PrivateEducation.Provisions001To061

example : ¬ privateEducationSmallIndependentInstructionExcluded True True True True 5 := by
  simp [privateEducationSmallIndependentInstructionExcluded]

example : privateEducationSmallIndependentInstructionExcluded True True True True 4 := by
  simp [privateEducationSmallIndependentInstructionExcluded]

example : ¬ conservatoireExcludedFromPrivateEducationAct True False True := by
  simp [conservatoireExcludedFromPrivateEducationAct]

example : ¬ privateEducationAdmissionMaximumCompliant True True True 50 49 := by
  simp [privateEducationAdmissionMaximumCompliant]

example : ordinaryPrivateEducationPermitTermMatches True true 5 := by
  simp [ordinaryPrivateEducationPermitTermMatches]

example : ¬ privateEducationPermitRefusalProcedureCompliant True True True 9 := by
  simp [privateEducationPermitRefusalProcedureCompliant]

example : ¬ privateEducationPermitDecisionContestTimely True True True 61 := by
  simp [privateEducationPermitDecisionContestTimely]

example : ordinaryPrivateSchoolAdmissionAgeMet True true 4 := by
  simp [ordinaryPrivateSchoolAdmissionAgeMet]

example : ¬ earlyPrivateElementaryAdmissionAvailable True True True True True False False := by
  simp [earlyPrivateElementaryAdmissionAvailable]

example : ¬ privateAdultEducationHumanitarianExemptionAvailable True True True True False := by
  simp [privateAdultEducationHumanitarianExemptionAvailable]

example : ¬ privateStudentTransferInformationDisclosureRequired True True True False := by
  simp [privateStudentTransferInformationDisclosureRequired]

end QuebecLaw.PrivateEducation.Provisions001To061
