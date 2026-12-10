import QuebecLaw.HistoricalRoads.Provisions041To080

namespace QuebecLaw.HistoricalRoads.Provisions041To080

example : ¬ regionalHighway False True True True := by
  simp [regionalHighway]

example : ministerMaintainedRoad True False False True True := by
  simp [ministerMaintainedRoad]

example : ¬ municipalDispositionAllowed True True True True False := by
  simp [municipalDispositionAllowed]

example : ¬ ditchAccessReferral True True True False True := by
  simp [ditchAccessReferral]

example : substituteRepairRequired True True True False False := by
  simp [substituteRepairRequired]

example : ¬ writtenMaintenanceContractRequired True True True True 5000 := by
  simp [writtenMaintenanceContractRequired]

example : writtenMaintenanceContractRequired True True True True 5001 := by
  simp [writtenMaintenanceContractRequired]

example : crossingOrderDepositedTimely True False False 15 := by
  simp [crossingOrderDepositedTimely]

example : ¬ crossingOrderDepositedTimely True False False 16 := by
  simp [crossingOrderDepositedTimely]

example : ¬ mainRoadNoticeCompliant True True True True True False := by
  simp [mainRoadNoticeCompliant]

end QuebecLaw.HistoricalRoads.Provisions041To080
