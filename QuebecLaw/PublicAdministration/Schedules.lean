namespace QuebecLaw.PublicAdministration.Schedules

/-- The April 2001 version of S.Q. 2000, c. 8 is repealed at commencement
    of revised A-6.01, except for the listed sections. -/
def april2001VersionRepealed (revisedChapterCommenced sectionInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  revisedChapterCommenced ∧ sectionInVersion ∧
    ¬ (228 ≤ sectionNumber ∧ sectionNumber ≤ 231) ∧ sectionNumber ≠ 242 ∧ sectionNumber ≠ 255

def april2002RepealSections : List Nat :=
  List.range' 24 4 ++ [37, 99, 101, 102] ++ List.range' 106 3 ++ [110, 111] ++
    List.range' 113 7 ++ [124, 150, 151] ++ List.range' 154 3 ++ [174, 176, 183, 184, 185,
    187, 189, 190] ++ List.range' 193 8 ++ List.range' 202 17 ++
    [220, 223, 232, 233, 234, 235, 237, 241]

/-- The second clause takes effect on commencement of the April 2002 update. -/
def april2002VersionRepealed (chapterUpdateCommenced sectionInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  chapterUpdateCommenced ∧ sectionInVersion ∧ april2002RepealSections.contains sectionNumber = true

end QuebecLaw.PublicAdministration.Schedules
