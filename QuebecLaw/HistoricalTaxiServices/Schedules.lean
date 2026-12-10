namespace QuebecLaw.HistoricalTaxiServices.Schedules

def april2002VersionRepealed (revisedChapterCommenced sectionInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  revisedChapterCommenced ∧ sectionInVersion ∧ sectionNumber ≠ 152

def april2003VersionRepealed (chapterUpdateCommenced sectionInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  chapterUpdateCommenced ∧ sectionInVersion ∧
    ((1 ≤ sectionNumber ∧ sectionNumber ≤ 34) ∨ (48 ≤ sectionNumber ∧ sectionNumber ≤ 71) ∨
      (79 ≤ sectionNumber ∧ sectionNumber ≤ 134) ∨ (139 ≤ sectionNumber ∧ sectionNumber ≤ 151))

end QuebecLaw.HistoricalTaxiServices.Schedules
