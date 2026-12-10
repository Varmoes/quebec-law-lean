namespace QuebecLaw.DamSafety.Schedules

/-- The April 2003 version of S.Q. 2000, c. 9 is repealed on commencement of the revised
    chapter, except for section 50. -/
def predecessorSectionRepealed (revisedChapterCommenced sectionInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  revisedChapterCommenced ∧ sectionInVersion ∧ sectionNumber ≠ 50

end QuebecLaw.DamSafety.Schedules
