namespace QuebecLaw.SustainableDevelopment.Schedules

/-- The January 2007 version of S.Q. 2006, c. 3 is repealed on commencement
    of revised D-8.1.1, except for section 38. -/
def predecessorSectionRepealed (revisedChapterCommenced sectionInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  revisedChapterCommenced ∧ sectionInVersion ∧ sectionNumber ≠ 38

end QuebecLaw.SustainableDevelopment.Schedules
