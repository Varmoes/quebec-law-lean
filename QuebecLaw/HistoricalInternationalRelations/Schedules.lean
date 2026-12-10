namespace QuebecLaw.HistoricalInternationalRelations.Schedules

/-- M-25.1 repeal schedule for revised chapter M-21 as in force on March 1, 1985. -/
def repealScheduleRepealsPredecessor
    (specifiedPredecessorEdition revisedChapterInForce verifiedScheduleApplicability : Prop) : Prop :=
  verifiedScheduleApplicability ∧ specifiedPredecessorEdition ∧ revisedChapterInForce

end QuebecLaw.HistoricalInternationalRelations.Schedules
