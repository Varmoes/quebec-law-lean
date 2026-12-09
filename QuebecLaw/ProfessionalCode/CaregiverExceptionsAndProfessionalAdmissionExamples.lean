import QuebecLaw.ProfessionalCode.CaregiverExceptionsAndProfessionalAdmission

namespace QuebecLaw.ProfessionalCode.CaregiverExceptionsAndProfessionalAdmission

example : ¬ caregiverExceptionApplies False False True True False := by
  simp [caregiverExceptionApplies]

example : ¬ culturallySafeReservedActivityGate True True True False True := by
  simp [culturallySafeReservedActivityGate]

example : permitQualification False True False False := by
  simp [permitQualification]

example : ¬ admissionRefusalAvailable True False True False False False False True := by
  simp [admissionRefusalAvailable]

example : ¬ formerMemberDirectoryRetentionRequired True False False True := by
  simp [formerMemberDirectoryRetentionRequired]

example : medicalPanelReportTimely False False 90 := by
  simp [medicalPanelReportTimely]

example : ¬ healthDecisionMatchesStatus False .strikeOff := by
  simp [healthDecisionMatchesStatus]

example : ¬ judicialProvisionalMeasureContinues True False False True := by
  simp [judicialProvisionalMeasureContinues]

end QuebecLaw.ProfessionalCode.CaregiverExceptionsAndProfessionalAdmission
