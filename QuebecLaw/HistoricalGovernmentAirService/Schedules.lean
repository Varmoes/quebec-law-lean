namespace QuebecLaw.HistoricalGovernmentAirService.Schedules

/-- F-3.2.2 repeal schedule. The predecessor is revised chapter S-6.1 as in force on March 1, 2006. -/
def repealsPredecessorChapter
    (predecessorIsRevisedS6_1AsInForceMarch1_2006 revisedF3_2_2InForce
      verifiedHistoricalScheduleApplies : Prop) : Prop :=
  verifiedHistoricalScheduleApplies ∧ predecessorIsRevisedS6_1AsInForceMarch1_2006 ∧
    revisedF3_2_2InForce

end QuebecLaw.HistoricalGovernmentAirService.Schedules
