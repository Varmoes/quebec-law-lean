namespace QuebecLaw.WaterGovernance.Schedules

/-- The August 2009 version of S.Q. 2009, c. 21 is repealed on commencement of the revised
    chapter, except for section 41. -/
def predecessorSectionRepealed (revisedChapterCommenced sectionInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  revisedChapterCommenced ∧ sectionInVersion ∧ sectionNumber ≠ 41

end QuebecLaw.WaterGovernance.Schedules
