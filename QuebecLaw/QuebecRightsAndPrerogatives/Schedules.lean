namespace QuebecLaw.QuebecRightsAndPrerogatives.Schedules

/-- E-20.2 repeal schedule for S.Q. 2000, c. 46 as in force on April 1, 2001. -/
def repealScheduleRepealsSection (predecessorSection : Nat)
    (specifiedPredecessorEdition revisedChapterInForce verifiedScheduleApplicability : Prop) : Prop :=
  verifiedScheduleApplicability ∧ specifiedPredecessorEdition ∧ revisedChapterInForce ∧
    predecessorSection ≠ 14

end QuebecLaw.QuebecRightsAndPrerogatives.Schedules
