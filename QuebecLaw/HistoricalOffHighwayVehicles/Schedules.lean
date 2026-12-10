namespace QuebecLaw.HistoricalOffHighwayVehicles.Schedules

/-- Under R-3, s. 9, the April 1998 version of S.Q. 1996, c. 60 was
    repealed on commencement of the revised chapter, except for section 88. -/
def april1998VersionRepealed (revisedChapterCommenced sectionInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  revisedChapterCommenced ∧ sectionInVersion ∧ sectionNumber ≠ 88

/-- The April 2000 update repealed only the second paragraph of section 18. -/
def april2000VersionRepealed (chapterUpdateCommenced paragraphInVersion : Prop)
    (sectionNumber paragraphNumber : Nat) : Prop :=
  chapterUpdateCommenced ∧ paragraphInVersion ∧ sectionNumber = 18 ∧ paragraphNumber = 2

end QuebecLaw.HistoricalOffHighwayVehicles.Schedules
