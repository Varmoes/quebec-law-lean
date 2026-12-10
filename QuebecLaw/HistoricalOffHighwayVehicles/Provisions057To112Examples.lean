import QuebecLaw.HistoricalOffHighwayVehicles.Provisions057To112

namespace QuebecLaw.HistoricalOffHighwayVehicles.Provisions057To112

example : ¬ towedUnitsWithinLimit ⟨False⟩ 1 := by
  simp [towedUnitsWithinLimit]

example : ¬ protectedPlaceSpeedWithinLimit ⟨True⟩ 29 31 := by
  simp [protectedPlaceSpeedWithinLimit]

example : protectedPlaceSpeedWithinLimit ⟨True⟩ 30 50 := by
  simp [protectedPlaceSpeedWithinLimit]

example : arbitrationRequestAvailable ⟨True⟩ True 120 := by
  simp [arbitrationRequestAvailable]

example : ¬ arbitrationRequestAvailable ⟨True⟩ True 121 := by
  simp [arbitrationRequestAvailable]

end QuebecLaw.HistoricalOffHighwayVehicles.Provisions057To112
