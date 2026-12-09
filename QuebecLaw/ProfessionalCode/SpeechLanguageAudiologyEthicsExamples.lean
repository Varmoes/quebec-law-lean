import QuebecLaw.ProfessionalCode.SpeechLanguageAudiologyEthics

namespace QuebecLaw.ProfessionalCode.SpeechLanguageAudiologyEthics

example : ¬ conflictResponse True False True := by simp [conflictResponse]
example : ¬ missedAppointmentChargeGate True True False := by simp [missedAppointmentChargeGate]
example : arrearsInterestGate True False False := by simp [arrearsInterestGate]
example : ¬ returnOrTransferRequestTimely 31 := by simp [returnOrTransferRequestTimely]
example : ¬ investigationContactGate True True False := by simp [investigationContactGate]
example : ¬ humanResearchApprovalGate True False := by simp [humanResearchApprovalGate]
example : advertisingRetention 5 := by simp [advertisingRetention]
example : predecessor = "C-26, r. 184" := rfl

end QuebecLaw.ProfessionalCode.SpeechLanguageAudiologyEthics
