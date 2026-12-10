namespace QuebecLaw.HistoricalEconomicDevelopmentMinistry.Schedules

/-- M-30.01 repeal schedule. The predecessor is S.Q. 2003, c. 29 as in force on March 1, 2005. -/
def repealScheduleRepealsSection (predecessorSection : Nat)
    (sectionInSpecifiedPredecessorEdition revisedChapterInForce
      verifiedHistoricalScheduleApplies : Prop) : Prop :=
  verifiedHistoricalScheduleApplies ∧ sectionInSpecifiedPredecessorEdition ∧ revisedChapterInForce ∧
    ¬ (129 ≤ predecessorSection ∧ predecessorSection ≤ 134) ∧ predecessorSection ≠ 179

end QuebecLaw.HistoricalEconomicDevelopmentMinistry.Schedules
