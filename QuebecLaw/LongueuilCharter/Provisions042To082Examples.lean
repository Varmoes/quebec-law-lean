import QuebecLaw.LongueuilCharter.Provisions042To082

namespace QuebecLaw.LongueuilCharter.Provisions042To082

example : ¬ executiveCommitteeContractBelowThreshold 100000 100000 := by
  simp [executiveCommitteeContractBelowThreshold]

example : executiveDelegationVoteSatisfied 8 12 := by simp [executiveDelegationVoteSatisfied]
example : ¬ executiveDelegationVoteSatisfied 7 12 := by simp [executiveDelegationVoteSatisfied]
example : ¬ artsCouncilAuditTimely 121 True := by simp [artsCouncilAuditTimely]
example : officePresidentAppointmentVoteSatisfied True 2 3 := by
  simp [officePresidentAppointmentVoteSatisfied]
example : ¬ additionalCommissionerAppointmentGate False True 9 9 := by
  simp [additionalCommissionerAppointmentGate]
example : ¬ officeRoleDisqualified False True False := by simp [officeRoleDisqualified]

end QuebecLaw.LongueuilCharter.Provisions042To082
