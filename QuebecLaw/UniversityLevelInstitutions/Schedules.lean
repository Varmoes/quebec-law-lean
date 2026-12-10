namespace QuebecLaw.UniversityLevelInstitutions.Schedules

/-- E-14.1 repeal schedule, covering S.Q. 1989, c. 18 as in force on March 1, 1990. -/
def repealScheduleRepealsSection (predecessorSection : Nat)
    (sectionInSpecifiedPredecessorEdition revisedChapterInForce verifiedScheduleApplicability : Prop) :
    Prop :=
  verifiedScheduleApplicability ∧ sectionInSpecifiedPredecessorEdition ∧ revisedChapterInForce ∧
    predecessorSection ≠ 8 ∧ predecessorSection ≠ 9 ∧ predecessorSection ≠ 11

end QuebecLaw.UniversityLevelInstitutions.Schedules
