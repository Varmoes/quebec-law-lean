import QuebecLaw.PenalProcedure.StatementService

namespace QuebecLaw.PenalProcedure.StatementService

example : ordinaryMailServiceDeemedComplete True False True False := by
  simp [ordinaryMailServiceDeemedComplete]

example : ¬ warningStatementServiceComplies False False True False True False True := by
  simp [warningStatementServiceComplies]

example : ¬ parentalServiceRequired True True 17 := by
  simp [parentalServiceRequired]

example : ¬ adaptationTerminationConsequencesComply True True False := by
  simp [adaptationTerminationConsequencesComply]

example : notContestingDeemed True True True True True 18 := by
  simp [notContestingDeemed]

example : ¬ notGuiltyPleaDeemed True True True := by
  simp [notGuiltyPleaDeemed]

example : ¬ guiltyPleaPaymentRequired True True True := by
  simp [guiltyPleaPaymentRequired]

example : sentencePronouncementNoticeRequired True False := by
  simp [sentencePronouncementNoticeRequired]

end QuebecLaw.PenalProcedure.StatementService
