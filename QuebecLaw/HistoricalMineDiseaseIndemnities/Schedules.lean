namespace QuebecLaw.HistoricalMineDiseaseIndemnities.Schedules

/-- I-7, repeal schedule. The consolidation trigger is independent of the later replacement of I-7. -/
def repealScheduleApplies (verifiedApplicableVersion chapterI7ConsolidationInForceAtRelevantTime : Prop)
    (partOfChapter55Of1975InForceOnDecember311977 : Prop) (sectionNumber : Nat) : Prop :=
  verifiedApplicableVersion ∧ chapterI7ConsolidationInForceAtRelevantTime ∧
    partOfChapter55Of1975InForceOnDecember311977 ∧ sectionNumber ≠ 15

end QuebecLaw.HistoricalMineDiseaseIndemnities.Schedules
