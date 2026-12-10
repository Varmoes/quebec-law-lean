import QuebecLaw.HighwaySafety.HeavyVehicleCircleChecks

namespace QuebecLaw.HighwaySafety.HeavyVehicleCircleChecks

example : maximumOutsizeConvictionsUnderSection519 true false 2 = some 1 := by decide
example : maximumOutsizeConvictionsUnderSection519 true true 2 = none := by decide
example : heavyVehicleTitleAppliesTo true false .shipper = false := by decide
example : heavyVehicleTitleAppliesTo true false .driverServicesSupplier = true := by decide
example : motorCoach true false = false := by decide
example : circleCheckComplies (.designated true) true true true false = false := by decide
example : circleCheckComplies (.designated false) true true true true = false := by decide
example : drivingBarForUntimelyCircleCheck true false = true := by decide
example : drivingBarForUntimelyCoachInspection false false = false := by decide
example : driverReportComplies ⟨true, true, true, true, 1, true, false, true⟩ = false := by decide
example : driverReportComplies ⟨true, true, true, true, 2, false, false, true⟩ = false := by decide
example : onBoardDocumentsComply false true false false = false := by decide
example : requiredReportsOnBoard true false false = true := by decide
example : requiredReportsOnBoard true true false = false := by decide
example : documentsMustBeSurrendered true = true := rfl
example : documentsMustBeReturned true = true := rfl
example : defectReportingDeadline .listedMajor = some .withoutDelay := rfl
example : defectReportingDeadline .listedMinor = some .beforeNextCircleCheck := rfl
example : requiredDefectReportingComplies true true true false = false := by decide
example : drivingBarForMajorDefect true .listedMajor = true := by decide
example : drivingBarForMajorDefect true .listedMinor = false := by decide

end QuebecLaw.HighwaySafety.HeavyVehicleCircleChecks
