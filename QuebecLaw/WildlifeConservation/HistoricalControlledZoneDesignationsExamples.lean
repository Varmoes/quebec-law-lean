import QuebecLaw.WildlifeConservation.HistoricalControlledZoneDesignations

open QuebecLaw.WildlifeConservation.HistoricalControlledZoneDesignations

example : historicalControlledZoneDesignation .capChat 20221213 True True := by
  simp [historicalControlledZoneDesignation, historicalEditionApplies, replacementDate]

example : ¬ historicalControlledZoneDesignation .capChat 20221214 True True := by
  simp [historicalControlledZoneDesignation, historicalEditionApplies, replacementDate]

example : ¬ historicalControlledZoneDesignation .riviereSaintJeanDuSaguenay 20140226 True True := by
  simp [historicalControlledZoneDesignation, historicalEditionApplies, replacementDate]

example : ¬ historicalControlledZoneDesignation .fremont 20221213 False True := by
  simp [historicalControlledZoneDesignation, historicalEditionApplies, replacementDate]

example : predecessorRegulation .lievre = some 124 := rfl

example : anseSaintJeanTerritoryInDescription False True := by
  simp [anseSaintJeanTerritoryInDescription]

example : ¬ lievreWaterBoundaryUsesNaturalHighWaterMark True True := by
  simp [lievreWaterBoundaryUsesNaturalHighWaterMark]

example : riverScheduleTerritoryIncludes False True := by
  simp [riverScheduleTerritoryIncludes]
