namespace QuebecLaw.RoadsAct.Schedules

/-- Under R-3, s. 9, the September 1993 version of S.Q. 1992, c. 54 was
    repealed on commencement of the revised chapter, except for section 79. -/
def september1993VersionRepealed (revisedChapterCommenced sectionInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  revisedChapterCommenced ∧ sectionInVersion ∧ sectionNumber ≠ 79

end QuebecLaw.RoadsAct.Schedules
