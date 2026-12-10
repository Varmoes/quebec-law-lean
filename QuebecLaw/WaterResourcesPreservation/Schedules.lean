namespace QuebecLaw.WaterResourcesPreservation.Schedules

/-- R-3, s. 9. The predecessor S.Q. 1999, c. 63 as in force April 1, 2002
    was repealed on commencement of revised P-18.1, except for section 5. -/
def predecessorSectionRepealed (matchesPredecessorVersion revisedChapterCommenced : Prop)
    (sectionNumber : Nat) : Prop :=
  matchesPredecessorVersion ∧ revisedChapterCommenced ∧ sectionNumber ≠ 5

end QuebecLaw.WaterResourcesPreservation.Schedules
