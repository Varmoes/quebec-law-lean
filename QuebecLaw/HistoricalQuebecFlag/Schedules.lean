namespace QuebecLaw.HistoricalQuebecFlag.Schedules

/-- D-13 repeal schedule. The predecessor is R.S.Q. 1964, c. 2 as in force on December 31, 1977. -/
def repealScheduleApplies
    (specifiedPredecessorEdition revisedChapterInForce verifiedHistoricalScheduleApplies : Prop) : Prop :=
  verifiedHistoricalScheduleApplies ∧ specifiedPredecessorEdition ∧ revisedChapterInForce

end QuebecLaw.HistoricalQuebecFlag.Schedules
