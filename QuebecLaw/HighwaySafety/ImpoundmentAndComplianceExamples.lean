import QuebecLaw.HighwaySafety.ImpoundmentAndCompliance

namespace QuebecLaw.HighwaySafety.ImpoundmentAndCompliance

example : ¬ minorDefectNoticeComplies True True 47 := by simp [minorDefectNoticeComplies]

example : ¬ registrationPowerAvailable False True False True := by
  simp [registrationPowerAvailable]

example : ¬ photometricImpoundmentApplies True True True := by
  simp [photometricImpoundmentApplies]

example : ¬ manufacturerDefectDutyTriggered False True True := by
  simp [manufacturerDefectDutyTriggered]

end QuebecLaw.HighwaySafety.ImpoundmentAndCompliance
