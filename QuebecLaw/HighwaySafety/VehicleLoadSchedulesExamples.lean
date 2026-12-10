import QuebecLaw.HighwaySafety.VehicleLoadSchedules
import QuebecLaw.HighwaySafety.VehicleDimensions

namespace QuebecLaw.HighwaySafety.VehicleLoadSchedules

example : maximumSemiTrailerWheelbase 6200 = some 12500 := by decide
example : maximumSemiTrailerWheelbase 6201 = some 12470 := by decide
example : maximumSemiTrailerWheelbase 6300 = some 12470 := by decide
example : maximumSemiTrailerWheelbase 6301 = some 12400 := by decide
example : maximumSemiTrailerWheelbase 7201 = none := by decide
example : maximumTypeBDoubleTrainWheelbaseSum 6200 = some 17000 := by decide
example : maximumTypeBDoubleTrainWheelbaseSum 6201 = some 16530 := by decide
example : maximumTypeBDoubleTrainWheelbaseSum 6800 = some 16100 := by decide
example : maximumTypeBDoubleTrainWheelbaseSum 6801 = none := by decide
example : maximumAxleLoad .e2 true = 16000 := by decide
example : maximumAxleLoad .e14 false = 34000 := by decide
example : maximumAxleLoad .e14 true = 29500 := by decide
example : maximumAxleLoad .e20 true = 24000 := by decide
example : loadedMassLimit 4 3000 = some 32000 := by decide
example : loadedMassLimit 4 2999 = some 31000 := by decide
example : loadedMassLimit 4 2500 = some 30000 := by decide
example : loadedMassLimit 13 9500 = some 47000 := by decide
example : loadedMassLimit 17 12000 = some 53500 := by decide
example : loadedMassLimit 18 12000 = none := by decide

private def semiMeasurements : VehicleDimensions.TractorSemiMeasurements :=
  ⟨22000, 3000, 6201, 16000, 1800, 12470, 4000⟩

example : ∃ limit, maximumSemiTrailerWheelbase semiMeasurements.tractorWheelbase = some limit ∧
    VehicleDimensions.otherTypeOneSemiCompliant semiMeasurements limit :=
  ⟨12470, rfl, by
    unfold VehicleDimensions.otherTypeOneSemiCompliant
      VehicleDimensions.TractorSemiMeasurements.commonLimits
    decide⟩

end QuebecLaw.HighwaySafety.VehicleLoadSchedules
