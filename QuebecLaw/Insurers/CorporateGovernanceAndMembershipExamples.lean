import QuebecLaw.Insurers.CorporateGovernanceAndMembership

open QuebecLaw.Insurers.CorporateGovernanceAndMembership

example : ¬ quebecResidencyThresholdMet 9 3 False := by
  simp [quebecResidencyThresholdMet]

example : quebecResidencyThresholdMet 9 3 True := by
  simp [quebecResidencyThresholdMet]

example : ¬ boardQuorumMet 8 4 := by
  simp [boardQuorumMet]

example : mutualBoardCompositionComplies 8 4 := by
  simp [mutualBoardCompositionComplies]

example : ¬ minimumMembershipConditionMet 91 200 := by
  simp [minimumMembershipConditionMet]

example : mutualMemberVotes true = 1 := rfl

example : ¬ associationMandateComplies 2 True := by
  simp [associationMandateComplies]

example : associationMeetingMayProceed True False True True := by
  simp [associationMeetingMayProceed]
