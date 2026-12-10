namespace QuebecLaw.HistoricalStatutesConsolidation.Schedules

/-- R-3 repeal schedule. The predecessor is S.Q. 1976, c. 11 as in force on December 31, 1977. -/
def repealScheduleRepealsSection (predecessorSection : Nat)
    (sectionInSpecifiedPredecessorEdition revisedChapterInForce
      verifiedHistoricalScheduleApplies : Prop) : Prop :=
  verifiedHistoricalScheduleApplies ∧ sectionInSpecifiedPredecessorEdition ∧ revisedChapterInForce ∧
    predecessorSection ≠ 26

end QuebecLaw.HistoricalStatutesConsolidation.Schedules
