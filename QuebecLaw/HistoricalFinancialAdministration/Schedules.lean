namespace QuebecLaw.HistoricalFinancialAdministration.Schedules

/-- Under R-3, s. 17, the December 31, 1977 version of S.Q. 1970, c. 17
    is repealed on commencement of revised A-6, except sections 101–104 and 106. -/
def predecessorSectionRepealed (revisedChapterCommenced sectionInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  revisedChapterCommenced ∧ sectionInVersion ∧
    ¬ (101 ≤ sectionNumber ∧ sectionNumber ≤ 104) ∧ sectionNumber ≠ 106

end QuebecLaw.HistoricalFinancialAdministration.Schedules
