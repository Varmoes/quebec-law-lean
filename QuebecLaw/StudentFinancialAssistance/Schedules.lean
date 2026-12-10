namespace QuebecLaw.StudentFinancialAssistance.Schedules

/-- A-13.3 repeal schedule for S.Q. 1990, c. 11 as in force on September 1, 1990. -/
def repealScheduleRepealsSection (predecessorSection : Nat)
    (sectionInSpecifiedPredecessorEdition revisedChapterA13_3InForce
      verifiedScheduleApplicability : Prop) : Prop :=
  verifiedScheduleApplicability ∧ sectionInSpecifiedPredecessorEdition ∧
    revisedChapterA13_3InForce ∧ predecessorSection ≠ 67

end QuebecLaw.StudentFinancialAssistance.Schedules
