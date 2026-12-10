import QuebecLaw.EnvironmentQuality.HistoricalWaterworksServiceAccounts

namespace QuebecLaw.EnvironmentQuality.HistoricalWaterworksServiceAccounts

example : ¬ HistoricalInterruptionReimbursementRequired True 5 20 := by
  simp [HistoricalInterruptionReimbursementRequired]

example : HistoricalInterruptionReimbursementRequired True 6 6 := by
  simp [HistoricalInterruptionReimbursementRequired, HistoricalWaterworksRegulationApplies]

example : ¬ HistoricalSuspensionNoticeGateSatisfied True True True 9 := by
  simp [HistoricalSuspensionNoticeGateSatisfied]

example : ¬ HistoricalServiceAgreementRenews False True False := by
  simp [HistoricalServiceAgreementRenews, HistoricalWaterworksRegulationApplies]

end QuebecLaw.EnvironmentQuality.HistoricalWaterworksServiceAccounts
