import QuebecLaw.HighwaySafety.ProceedingsAndProof

namespace QuebecLaw.HighwaySafety.ProceedingsAndProof

example : municipalParkingEnforcementActAuthorized True True True := by
  simp [municipalParkingEnforcementActAuthorized]

example : demeritEntryUnaffectedByStatementDefect True True True := by
  simp [demeritEntryUnaffectedByStatementDefect]

example : courtNoticeRequired True .endOfOrder5511 := by
  simp [courtNoticeRequired, CourtNoticeEvent.requiresNotice]

example : alcoholLevelMentionRequired True 160 := by simp [alcoholLevelMentionRequired]

example : ¬ convictionNoticeCompliant 31 True True := by simp [convictionNoticeCompliant]

example : ¬ documentProvesContents True True True := by simp [documentProvesContents]

example : delayDoesNotBarDecision .section51956 True := by
  simp [delayDoesNotBarDecision, DelayProtectedNotice.delayImmaterial]

example : registeredOwnerMayBeConvicted True True False True True False False := by
  simp [registeredOwnerMayBeConvicted]

example : ¬ registeredOwnerMayBeConvicted True True True True True True True := by
  simp [registeredOwnerMayBeConvicted]

end QuebecLaw.HighwaySafety.ProceedingsAndProof
