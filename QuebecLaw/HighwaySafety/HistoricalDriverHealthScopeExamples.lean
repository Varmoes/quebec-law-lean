import QuebecLaw.HighwaySafety.HistoricalDriverHealthScope

namespace QuebecLaw.HighwaySafety.HistoricalDriverHealthScope

private def verified : HistoricalContext := ⟨True⟩
private def unverified : HistoricalContext := ⟨False⟩

example : replacementDateYYYYMMDD = 20151018 := rfl

example : isNonArticulatedHeavyVehicle verified 2 4500 True := by
  simp [isNonArticulatedHeavyVehicle, verified]

example : ¬ generalAcuityEssentiallyInconsistent unverified True True := by
  simp [generalAcuityEssentiallyInconsistent, unverified]

example : ¬ specifiedVehicleFieldEssentiallyInconsistent verified 150 9 19 True True := by
  simp [specifiedVehicleFieldEssentiallyInconsistent, verified]

example : generalFieldEssentiallyInconsistent verified 110 15 25 29 29 True := by
  simp [generalFieldEssentiallyInconsistent, verified]

example : ¬ mustUseDrivingGlassesForFieldMeasurement verified True True 2499 := by
  simp [mustUseDrivingGlassesForFieldMeasurement, verified]

example : cardiacDisturbanceEssentiallyInconsistent verified True := by
  exact ⟨trivial, trivial⟩

end QuebecLaw.HighwaySafety.HistoricalDriverHealthScope
