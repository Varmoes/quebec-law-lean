namespace QuebecLaw.HistoricalSharedServices.Schedules

/-- C-8.1.1 repeal schedule for S.Q. 2005, c. 7 as in force on March 1, 2006. -/
def repealScheduleRepealsSection (predecessorSection : Nat)
    (sectionInSpecifiedPredecessorEdition revisedChapterInForce
      verifiedHistoricalScheduleApplicability : Prop) : Prop :=
  verifiedHistoricalScheduleApplicability ∧ sectionInSpecifiedPredecessorEdition ∧
    revisedChapterInForce ∧ predecessorSection ≠ 110

end QuebecLaw.HistoricalSharedServices.Schedules
