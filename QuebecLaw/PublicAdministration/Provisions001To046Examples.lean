import QuebecLaw.PublicAdministration.Provisions001To046

namespace QuebecLaw.PublicAdministration.Provisions001To046

example : ¬ strategicPlanPeriod 12 := by simp [strategicPlanPeriod]
example : strategicPlanPeriod 13 := by simp [strategicPlanPeriod]
example : ¬ strategicPlanForwardingGate True 59 := by simp [strategicPlanForwardingGate]
example : strategicPlanForwardingGate True 60 := by simp [strategicPlanForwardingGate]
example : ¬ treasuryBoardManagementAgreementDelegationGate True True True := by
  simp [treasuryBoardManagementAgreementDelegationGate]
example : annualReportTablingDeadline false 5 15 := by simp [annualReportTablingDeadline]
example : ¬ annualReportTablingDeadline false 5 16 := by simp [annualReportTablingDeadline]
example : ¬ exceptionalAppointmentCompletionGate True True 90 90 365 := by
  simp [exceptionalAppointmentCompletionGate]
example : exceptionalAppointmentCompletionGate True True 89 90 365 := by
  simp [exceptionalAppointmentCompletionGate]
example : ¬ pensionPowerExerciseGate True True True True := by simp [pensionPowerExerciseGate]

end QuebecLaw.PublicAdministration.Provisions001To046
