import QuebecLaw.NaturalHeritage.Provisions055To108

namespace QuebecLaw.NaturalHeritage.Provisions055To108

example : ¬ informationPeriodSufficient 29 True True True := by simp [informationPeriodSufficient]
example : informationPeriodSufficient 30 True True True := by simp [informationPeriodSufficient]
example : ¬ consultationTimingCompliant 13 30 True := by simp [consultationTimingCompliant]
example : ¬ protectedStatusChangeCore True True True True False := by simp [protectedStatusChangeCore]
example : biodiversityElectricityTransmissionExclusion True 43999 := by
  simp [biodiversityElectricityTransmissionExclusion]
example : ¬ marineElectricityTransmissionExclusion True 44000 := by
  simp [marineElectricityTransmissionExclusion]
example : ¬ ecologicalReserveAuthorizedActivity True False False True := by
  simp [ecologicalReserveAuthorizedActivity]
example : landscapeTermAllowed none := by simp [landscapeTermAllowed]
example : ¬ landscapeTermAllowed (some 24) := by simp [landscapeTermAllowed]
example : landscapeTermAllowed (some 25) := by simp [landscapeTermAllowed]
example : ¬ landscapeTerminationAvailable False True True True True True := by
  simp [landscapeTerminationAvailable]

end QuebecLaw.NaturalHeritage.Provisions055To108
