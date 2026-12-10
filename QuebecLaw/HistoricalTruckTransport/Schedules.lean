namespace QuebecLaw.HistoricalTruckTransport.Schedules

/-- The March 1988 version of S.Q. 1987, c. 97 is repealed on commencement
    of revised C-5.1, except for section 131. -/
def march1988VersionRepealed (revisedChapterCommenced sectionInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  revisedChapterCommenced ∧ sectionInVersion ∧ sectionNumber ≠ 131

/-- The March 1989 update repeals the six listed provisions of that version. -/
def march1989VersionRepealed (chapterUpdateCommenced sectionInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  chapterUpdateCommenced ∧ sectionInVersion ∧
    ([10, 14, 15, 51, 63, 101] : List Nat).contains sectionNumber = true

end QuebecLaw.HistoricalTruckTransport.Schedules
