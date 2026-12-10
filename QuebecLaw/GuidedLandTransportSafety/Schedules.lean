namespace QuebecLaw.GuidedLandTransportSafety.Schedules

/-- The March 1990 version of S.Q. 1988, c. 57 was repealed on commencement
    of the revised chapter, except for section 89. -/
def march1990VersionRepealed (revisedChapterCommenced partInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  revisedChapterCommenced ∧ partInVersion ∧ sectionNumber ≠ 89

/-- The April 2001 update singles out the first paragraph of section 63.
    For the other listed sections the schedule applies to the entire section. -/
def april2001VersionRepealed (chapterUpdateCommenced partInVersion firstParagraph : Prop)
    (sectionNumber : Nat) : Prop :=
  chapterUpdateCommenced ∧ partInVersion ∧
    ((4 ≤ sectionNumber ∧ sectionNumber ≤ 18) ∨ sectionNumber = 23 ∨ sectionNumber = 27 ∨
      sectionNumber = 29 ∨ sectionNumber = 36 ∨ (44 ≤ sectionNumber ∧ sectionNumber ≤ 47) ∨
      (49 ≤ sectionNumber ∧ sectionNumber ≤ 62) ∨ (sectionNumber = 63 ∧ firstParagraph) ∨
      (64 ≤ sectionNumber ∧ sectionNumber ≤ 68))

end QuebecLaw.GuidedLandTransportSafety.Schedules
