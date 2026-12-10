import QuebecLaw.EnvironmentQuality.LandfillOffsetSchedules

namespace QuebecLaw.EnvironmentQuality.LandfillOffsetSchedules

example : defaultEfficiency .internalCombustionEngine = 936 / 1000 := by decide
example : defaultEfficiency .boiler = defaultEfficiency .networkInjection := by decide
example : ¬ monitoringRecordCoversCoreRows True True False True := by
  simp [monitoringRecordCoversCoreRows]

end QuebecLaw.EnvironmentQuality.LandfillOffsetSchedules
