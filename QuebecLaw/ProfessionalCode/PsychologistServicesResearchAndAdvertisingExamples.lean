import QuebecLaw.ProfessionalCode.PsychologistServicesResearchAndAdvertising

namespace QuebecLaw.ProfessionalCode.PsychologistServicesResearchAndAdvertising

example : ¬rawDataTransferProhibited True True True := by simp [rawDataTransferProhibited]
example : ¬missedAppointmentFeePermitted True True 101 100 := by
  simp [missedAppointmentFeePermitted]
example : ¬researchApprovalConditionMet True False True True := by
  simp [researchApprovalConditionMet]
example : researchApprovalConditionMet False False True True := by
  simp [researchApprovalConditionMet]
example : ¬participantConsentCompliant True True False := by simp [participantConsentCompliant]
example : ¬advertisingRetentionCompliant True False False False := by
  simp [advertisingRetentionCompliant]
example : organizationSymbolUsePermitted True False False False := by
  simp [organizationSymbolUsePermitted]

end QuebecLaw.ProfessionalCode.PsychologistServicesResearchAndAdvertising
