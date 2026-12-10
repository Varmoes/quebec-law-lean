import QuebecLaw.FinancialCooperatives.FederationBoardGovernance

open QuebecLaw.FinancialCooperatives.FederationBoardGovernance

example : federationBoardMemberHoldsOver True False := by
  simp [federationBoardMemberHoldsOver]

example : ¬ federationBoardNoticeWaived False True True := by
  simp [federationBoardNoticeWaived]

example : ¬ attendanceAllowanceWithinMaximum 1 1 False True := by
  simp [attendanceAllowanceWithinMaximum]

example : ¬ federationBoardCompositionComplies 6 3 := by
  simp [federationBoardCompositionComplies]

example : federationBoardDecisionCarried 3 3 True := by
  simp [federationBoardDecisionCarried]

example : ¬ federationUnionPersonnelActionGrounds True False False True False := by
  simp [federationUnionPersonnelActionGrounds]
