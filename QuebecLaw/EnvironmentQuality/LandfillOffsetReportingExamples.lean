import QuebecLaw.EnvironmentQuality.LandfillOffsetReporting

namespace QuebecLaw.EnvironmentQuality.LandfillOffsetReporting

example : ¬ emittedMethaneAccounting33 True True False False True False := by
  simp [emittedMethaneAccounting33]
example : reportingPeriodDuty36 True False True 7 30 := by simp [reportingPeriodDuty36]
example : ¬ verifierIndependenceGate44 True True False 3 := by simp [verifierIndependenceGate44]
example : ¬ significantRelativeDifference49 50 1000 := by simp [significantRelativeDifference49]
example : significantRelativeDifference49 51 1000 := by simp [significantRelativeDifference49]
example : ¬ positiveOpinion51 True False True := by simp [positiveOpinion51]
example : qualifiedPositiveOpinion51 True True True True := by simp [qualifiedPositiveOpinion51]
example : fineBoundsDollars56 true = (3000, 100000) := rfl
example : ¬ legacyProtocols62 True True := by simp [legacyProtocols62]

end QuebecLaw.EnvironmentQuality.LandfillOffsetReporting
