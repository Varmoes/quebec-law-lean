import QuebecLaw.HistoricalPublicBuildingSafety.Provisions001To050

namespace QuebecLaw.HistoricalPublicBuildingSafety.Provisions001To050

example : selectedPublicBuildingClassifications True True False False False 10 0 0 0 := by
  simp [selectedPublicBuildingClassifications]

example : ¬ selectedPublicBuildingClassifications True False True False False 0 3 8 0 := by
  simp [selectedPublicBuildingClassifications]

example : ¬ publicBuildingIncidentNotificationTimely True True True 49 := by
  simp [publicBuildingIncidentNotificationTimely]

example : ¬ inspectorEntryEntitlement False True True True := by
  simp [inspectorEntryEntitlement]

example : publicBuildingOwnerFineWithinRange True True false false 625 := by
  simp [publicBuildingOwnerFineWithinRange]

example : ¬ publicBuildingOwnerFineWithinRange True True true true 549 := by
  simp [publicBuildingOwnerFineWithinRange]

example : seriousSafetyEndangermentFineWithinRange True True false true 7325 := by
  simp [seriousSafetyEndangermentFineWithinRange]

example : ¬ penalProceedingTimely True True False := by
  simp [penalProceedingTimely]

example : ¬ pre1908MeasuresContinue True True True := by
  simp [pre1908MeasuresContinue]

end QuebecLaw.HistoricalPublicBuildingSafety.Provisions001To050
