import QuebecLaw.LongueuilCharter.Provisions165To205

namespace QuebecLaw.LongueuilCharter.Provisions165To205

example : ¬ LongueuilTransitionCommitteeQuorumSatisfied 6 3 := by
  simp [LongueuilTransitionCommitteeQuorumSatisfied]

example : LongueuilTransitionFinancialCommitmentApprovalRequired True True True := by
  simp [LongueuilTransitionFinancialCommitmentApprovalRequired]

example : longueuilFirstGeneralElectionDate = 20011104 := rfl

example : longueuilTransitionSections86Through88Point6EndDate = 20211231 := rfl

end QuebecLaw.LongueuilCharter.Provisions165To205
