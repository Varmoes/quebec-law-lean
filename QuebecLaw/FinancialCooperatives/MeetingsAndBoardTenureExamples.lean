import QuebecLaw.FinancialCooperatives.MeetingsAndBoardTenure

open QuebecLaw.FinancialCooperatives.MeetingsAndBoardTenure

example : ¬ remoteMeetingTermsAvailable True False True True := by
  simp [remoteMeetingTermsAvailable]

example : ¬ chairDeclarationPrimaFacieEvidence True True True := by
  simp [chairDeclarationPrimaFacieEvidence]

example : requisitionBusinessExcluded False False True False False := by
  simp [requisitionBusinessExcluded]

example : resignationRecipientsComply True True False True := by
  simp [resignationRecipientsComply]

example : ¬ boardNoticeWaived False True True := by
  simp [boardNoticeWaived]

example : boardDecisionCarried 4 4 True := by
  simp [boardDecisionCarried]
