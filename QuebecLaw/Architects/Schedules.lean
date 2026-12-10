namespace QuebecLaw.Architects.Schedules

/-- A-21 repeal schedule. Section numbering is that of S.Q. 1973, c. 59. -/
def predecessorSectionExcepted (sectionNumber : Nat) : Prop :=
  (23 ≤ sectionNumber ∧ sectionNumber ≤ 29) ∨ sectionNumber = 31

/-- The schedule's effect on a provision in force on the specified historical date. -/
def repealScheduleRepealsSection (sectionNumber : Nat)
    (sectionOfChapter59InForceOnDecember31_1977 revisedChapterA21InForce
      verifiedScheduleApplicability : Prop) : Prop :=
  verifiedScheduleApplicability ∧ sectionOfChapter59InForceOnDecember31_1977 ∧
    revisedChapterA21InForce ∧ ¬ predecessorSectionExcepted sectionNumber

end QuebecLaw.Architects.Schedules
