namespace QuebecLaw.RegulationsAct.Schedules

/-- R-18.1 repeal schedule. The predecessor is S.Q. 1986, c. 22 as in force on September 1, 1986. -/
def repealScheduleRepealsSection (predecessorSection : Nat)
    (sectionInSpecifiedPredecessorEdition revisedChapterInForce verifiedScheduleApplicability : Prop) :
    Prop :=
  verifiedScheduleApplicability ∧ sectionInSpecifiedPredecessorEdition ∧ revisedChapterInForce ∧
    predecessorSection ≠ 33

end QuebecLaw.RegulationsAct.Schedules
