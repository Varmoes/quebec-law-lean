namespace QuebecLaw.HistoricalForestAct

/-- Territorial findings for the map referenced in Schedule I and section 95.7.
    An established northern limit means the ministerial limit was effective on the relevant date. -/
structure ScheduleITerritoryFindings where
  historicalVersionApplies : Prop
  ministerialNorthernLimitEstablished : Prop
  withinMappedTerritory : Prop
  withinMinisterialNorthAndMappedEastSouthWest : Prop

def scheduleITerritoryApplies (findings : ScheduleITerritoryFindings) : Prop :=
  findings.historicalVersionApplies ∧
    ((¬ findings.ministerialNorthernLimitEstablished ∧ findings.withinMappedTerritory) ∨
      (findings.ministerialNorthernLimitEstablished ∧
        findings.withinMinisterialNorthAndMappedEastSouthWest))

/-- The repeal schedule concerns chapter 108 as it stood on September 1, 1987.
    The trigger is the coming into force of the revised chapter F-4.1. -/
def repealScheduleRepeals
    (scheduleApplies revisedChapterInForce sectionInNamedVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  scheduleApplies ∧ revisedChapterInForce ∧ sectionInNamedVersion ∧
    sectionNumber ≠ 238 ∧ sectionNumber ≠ 241 ∧ sectionNumber ≠ 258

end QuebecLaw.HistoricalForestAct
