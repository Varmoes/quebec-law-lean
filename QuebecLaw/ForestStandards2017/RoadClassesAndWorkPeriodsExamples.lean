import QuebecLaw.ForestStandards2017.RoadClassesAndWorkPeriods

namespace QuebecLaw.ForestStandards2017.RoadClassesAndWorkPeriods

example : rightOfWayTableEntry .otherPath = .strictlyBelowCm 300 := rfl
example : roadwayWidthBand .class1 = some (850, some 910) := rfl
example : roadwayWidthBand .class2 = some (800, some 850) := rfl
example : ¬ roadWorkListed True .winterRoad .bridge := by simp [roadWorkListed, listedRoadWorks]
example : roadWorkListed True .winterRoad .removableStructure := by simp [roadWorkListed, listedRoadWorks]
example : ¬ roadWorkListed False .winterRoad .removableStructure := by simp [roadWorkListed]
example : ordinaryWorkWindowSatisfied True True False .region1 .speciesOfInterest 0315 := by
  simp [ordinaryWorkWindowSatisfied, listedPeriod, regionPeriods, withinMonthDayPeriod]
example : ¬ ordinaryWorkWindowSatisfied True True False .region1 .speciesOfInterest 0401 := by
  simp [ordinaryWorkWindowSatisfied, listedPeriod, regionPeriods, withinMonthDayPeriod]
example : ¬ ordinaryWorkWindowSatisfied True True False .region10North .salmonids 0801 := by
  simp [ordinaryWorkWindowSatisfied, listedPeriod, regionPeriods, withinMonthDayPeriod]
example : ordinaryWorkWindowSatisfied True True False .region10South .salmonids 0801 := by
  simp [ordinaryWorkWindowSatisfied, listedPeriod, regionPeriods, withinMonthDayPeriod]
example : ¬ ordinaryWorkWindowSatisfied True True True .region8 .salmonOrOuananiche 0801 := by
  simp [ordinaryWorkWindowSatisfied]
example : jointFishClassWorkWindowSatisfied True False True True := by
  simp [jointFishClassWorkWindowSatisfied]

example : fishCalendarClass .sauger = .speciesOfInterest := rfl
example : fishCalendarClass .ouananiche = .salmonOrOuananiche := rfl
example : occurrenceWithinScheduleZone True True False True := by
  simp [occurrenceWithinScheduleZone]

end QuebecLaw.ForestStandards2017.RoadClassesAndWorkPeriods
