namespace QuebecLaw.ThreatenedSpecies.Schedules

/-- The March 1, 1990 version of S.Q. 1989, c. 37 is repealed on commencement of revised
    chapter E-12.01, except for section 59. -/
def predecessorSectionRepealed (revisedChapterCommenced sectionInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  revisedChapterCommenced ∧ sectionInVersion ∧ sectionNumber ≠ 59

end QuebecLaw.ThreatenedSpecies.Schedules
