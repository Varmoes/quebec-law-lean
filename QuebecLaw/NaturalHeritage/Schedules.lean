namespace QuebecLaw.NaturalHeritage.Schedules

/-- The April 1, 2003 version of S.Q. 2002, c. 74 is repealed on commencement of revised
    chapter C-61.01, except for section 93. -/
def predecessorSectionRepealed (revisedChapterCommenced sectionInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  revisedChapterCommenced ∧ sectionInVersion ∧ sectionNumber ≠ 93

end QuebecLaw.NaturalHeritage.Schedules
