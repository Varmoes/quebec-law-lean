namespace QuebecLaw.QuebecFlagAndEmblems.Schedules

/-- D-12.1 repeal schedule. The predecessor is S.Q. 1999, c. 51 as in force on April 1, 2000. -/
def repealScheduleRepealsSection (predecessorSection : Nat)
    (sectionInSpecifiedPredecessorEdition revisedChapterInForce verifiedScheduleApplicability : Prop) :
    Prop :=
  verifiedScheduleApplicability ∧ sectionInSpecifiedPredecessorEdition ∧ revisedChapterInForce ∧
    predecessorSection ≠ 16

end QuebecLaw.QuebecFlagAndEmblems.Schedules
