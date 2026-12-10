namespace QuebecLaw.HistoricalTaxiTransport.Schedules

/-- The January 1984 version of S.Q. 1983, c. 46 is repealed upon commencement
    of revised T-11.1, except for sections 106, 107 and 128. -/
def january1984VersionRepealed (revisedChapterCommenced sectionInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  revisedChapterCommenced ∧ sectionInVersion ∧
    sectionNumber ≠ 106 ∧ sectionNumber ≠ 107 ∧ sectionNumber ≠ 128

end QuebecLaw.HistoricalTaxiTransport.Schedules
