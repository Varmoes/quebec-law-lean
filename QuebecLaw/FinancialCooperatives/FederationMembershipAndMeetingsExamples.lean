import QuebecLaw.FinancialCooperatives.FederationMembershipAndMeetings

namespace QuebecLaw.FinancialCooperatives.FederationMembershipAndMeetings

example : ParticipatingAuxiliaryVotesWithinCaps True 30 100 := by
  simp [ParticipatingAuxiliaryVotesWithinCaps]

example : ¬ ParticipatingAuxiliaryVotesWithinCaps True 31 100 := by
  simp [ParticipatingAuxiliaryVotesWithinCaps]

example : ¬ ExpulsionCanTakeEffect True False True False False False False := by
  simp [ExpulsionCanTakeEffect]

example : MeetingApprovalThreshold true 20 30 := by
  simp [MeetingApprovalThreshold]

example : SpecialMeetingRequisitionSatisfied True False 30 90 45 := by
  simp [SpecialMeetingRequisitionSatisfied]

end QuebecLaw.FinancialCooperatives.FederationMembershipAndMeetings
