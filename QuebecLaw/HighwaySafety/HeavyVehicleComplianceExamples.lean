import QuebecLaw.HighwaySafety.HeavyVehicleCompliance

namespace QuebecLaw.HighwaySafety.HeavyVehicleCompliance

example : ownerDefectNoticeFine 350 false True True := by simp [ownerDefectNoticeFine]

example : ¬ ownerDefectNoticeFine 350 true True True := by simp [ownerDefectNoticeFine]

example : ¬ operationWithDefectFine 500 48 false True True := by simp [operationWithDefectFine]

example : operationWithDefectFine 500 49 false True True := by simp [operationWithDefectFine]

example : operationWithDefectFine 700 0 true True False := by simp [operationWithDefectFine]

example : ¬ wrongPlateFine 499 True := by simp [wrongPlateFine]

end QuebecLaw.HighwaySafety.HeavyVehicleCompliance
