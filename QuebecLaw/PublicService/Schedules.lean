namespace QuebecLaw.PublicService.Schedules

/-- These clauses govern distinct versions of S.Q. 1983, c. 55. -/
def july1984VersionRepealed (revisedChapterCommenced sectionInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  revisedChapterCommenced ∧ sectionInVersion ∧ sectionNumber ≠ 174

def march1985VersionRepealed (chapterUpdateCommenced sectionInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  chapterUpdateCommenced ∧ sectionInVersion ∧
    ((42 ≤ sectionNumber ∧ sectionNumber ≤ 50) ∨ sectionNumber = 53)

end QuebecLaw.PublicService.Schedules
