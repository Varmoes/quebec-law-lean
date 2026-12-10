namespace QuebecLaw.UniversiteDuQuebec.Schedules

/-- U-1 repeal schedule, covering S.Q. 1968, c. 66 as in force on December 31, 1977. -/
def repealScheduleRepealsSection (predecessorSection : Nat)
    (sectionInSpecifiedPredecessorEdition revisedChapterInForce verifiedScheduleApplicability : Prop) :
    Prop :=
  verifiedScheduleApplicability ∧ sectionInSpecifiedPredecessorEdition ∧ revisedChapterInForce ∧
    predecessorSection ≠ 59 ∧ predecessorSection ≠ 61

end QuebecLaw.UniversiteDuQuebec.Schedules
