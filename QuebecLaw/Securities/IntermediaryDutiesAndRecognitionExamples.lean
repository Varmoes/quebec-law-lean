import QuebecLaw.Securities.IntermediaryDutiesAndRecognition

namespace QuebecLaw.Securities.IntermediaryDutiesAndRecognition

example : ¬ commissionSharingCompliant True .other True True := by
  simp [commissionSharingCompliant, CommissionRecipient.allowed]
example : ¬ dealerVotingCompliant True True True False True := by simp [dealerVotingCompliant]
example : ¬ complaintRegistrationNoticeCompliant True 11 := by simp [complaintRegistrationNoticeCompliant]
example : ¬ conciliationOrMediationCompliant True False True 61 := by
  simp [conciliationOrMediationCompliant]
example : financialSectorSectionApplies .processorOrMatchingUtility 80 := by
  simp [financialSectorSectionApplies, TransposedRuleCategory.applies]
example : ¬ financialSectorSectionApplies .qualifyingExchangeClearingDepositaryOrSettlement 80 := by
  simp [financialSectorSectionApplies, TransposedRuleCategory.applies]

end QuebecLaw.Securities.IntermediaryDutiesAndRecognition
