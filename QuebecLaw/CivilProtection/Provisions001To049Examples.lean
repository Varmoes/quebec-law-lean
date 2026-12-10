import QuebecLaw.CivilProtection.Provisions001To049

namespace QuebecLaw.CivilProtection.Provisions001To049

example : municipalEmergencyPeriodPermitted ⟨True⟩ True True True True 10 := by
  simp [municipalEmergencyPeriodPermitted]

example : ¬ municipalEmergencyPeriodPermitted ⟨True⟩ True True True True 11 := by
  simp [municipalEmergencyPeriodPermitted]

example : ¬ mayoralEmergencyPeriodPermitted ⟨True⟩ True True 49 := by
  simp [mayoralEmergencyPeriodPermitted]

example : ¬ ministerMayOrderCorrectiveMeasures ⟨True⟩ True True False True := by
  simp [ministerMayOrderCorrectiveMeasures]

example : ¬ municipalExtraordinaryPowerGate ⟨False⟩ True True True True True := by
  simp [municipalExtraordinaryPowerGate]

end QuebecLaw.CivilProtection.Provisions001To049
