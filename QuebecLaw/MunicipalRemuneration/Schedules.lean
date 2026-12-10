namespace QuebecLaw.MunicipalRemuneration.Schedules

/-- The provision must belong to S.Q. 1988, c. 30 as in force on March 1, 1989.
    The repeal under R-3, s. 9, is triggered by commencement of revised T-11.001. -/
def predecessorSectionRepealed
    (matchesPredecessorVersion revisedChapterCommenced : Prop)
    (sectionNumber : Nat) : Prop :=
  matchesPredecessorVersion ∧ revisedChapterCommenced ∧
    sectionNumber ≠ 40 ∧ sectionNumber ≠ 68

end QuebecLaw.MunicipalRemuneration.Schedules
