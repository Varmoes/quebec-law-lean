namespace QuebecLaw.RoadsideAdvertising.Schedules

/-- The March 1, 1990 version of S.Q. 1988, c. 14 is repealed on commencement
    of revised chapter P-44 under R-3, section 9, except for section 38. -/
def predecessorSectionRepealed (revisedChapterCommenced sectionInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  revisedChapterCommenced ∧ sectionInVersion ∧ sectionNumber ≠ 38

end QuebecLaw.RoadsideAdvertising.Schedules
