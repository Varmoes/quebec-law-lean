import QuebecLaw.EnvironmentQuality.IndustrialDischargeFeeSchedules

namespace QuebecLaw.EnvironmentQuality.IndustrialDischargeFeeSchedules

example : dischargeFee2026 [⟨2, 4⟩, ⟨1, 1⟩] = 8595 / 100 := by decide
example : ¬ dischargedIntoSystem True False := by simp [dischargedIntoSystem]
example : tailingsFee2026 .other 1000000 = 26043 := by decide
example : tailingsFee2026 .other 1001000 = 52151 / 2 := by decide
example : tailingsFee2026 .inert 30000000 = 511075 := by decide

end QuebecLaw.EnvironmentQuality.IndustrialDischargeFeeSchedules
