import QuebecLaw.EnvironmentQuality.WaterWithdrawalAuthorizations

namespace QuebecLaw.EnvironmentQuality.WaterWithdrawalAuthorizations

example : GroundwaterInstallationInSensitiveZoneProhibited True False True := by
  simp [GroundwaterInstallationInSensitiveZoneProhibited]

example : ¬ GroundwaterInstallationInSensitiveZoneProhibited True True True := by
  simp [GroundwaterInstallationInSensitiveZoneProhibited]

example : ¬ GroundwaterConstructionReportDutySatisfied True True True True 31 := by
  simp [GroundwaterConstructionReportDutySatisfied]

example : ¬ GeothermalChapterApplies True True False := by
  simp [GeothermalChapterApplies]

end QuebecLaw.EnvironmentQuality.WaterWithdrawalAuthorizations
