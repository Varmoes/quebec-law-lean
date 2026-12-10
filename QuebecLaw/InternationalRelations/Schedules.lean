namespace QuebecLaw.InternationalRelations.Schedules

/-- M-25.1.1 repeal schedule for revised chapter M-21.1 as in force on March 1, 1997. -/
def repealScheduleRepealsPredecessor
    (specifiedPredecessorEdition revisedChapterInForce verifiedScheduleApplicability : Prop) : Prop :=
  verifiedScheduleApplicability ∧ specifiedPredecessorEdition ∧ revisedChapterInForce

end QuebecLaw.InternationalRelations.Schedules
