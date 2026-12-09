import QuebecLaw.ProfessionalCode.BoardGovernanceAndRegulations

namespace QuebecLaw.ProfessionalCode.BoardGovernanceAndRegulations

example : officeAppointmentCounts 12 = some (3, 2) := by decide
example : ¬appointeeTermAndAllowanceRulesApply True 19840424 := by
  simp [appointeeTermAndAllowanceRulesApply]
example : specialMeetingTriggered False 3 12 := by simp [specialMeetingTriggered]
example : decisionCarries 3 6 True := by simp [decisionCarries]
example : dismissalVoteSufficient 6 9 := by simp [dismissalVoteSufficient]
example : ¬pilotDurationCompliant 2 1 False := by simp [pilotDurationCompliant]
example : ¬paidAccountConciliationTimely 0 40 40 := by simp [paidAccountConciliationTimely]
example : ¬misusedPropertyCompensationRequired True True False True := by
  simp [misusedPropertyCompensationRequired]
example : websiteRegulationEffectiveDay 1 (some 20) = 20 := by decide

end QuebecLaw.ProfessionalCode.BoardGovernanceAndRegulations
