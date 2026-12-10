import QuebecLaw.HistoricalTaxiServices.Provisions064To126

namespace QuebecLaw.HistoricalTaxiServices.Provisions064To126

example : ¬ minorReportedTaxiDefectRepairedTimely 20201010 True True 48 := by
  simp [minorReportedTaxiDefectRepairedTimely, historicallyApplicable]
example : minorReportedTaxiDefectRepairedTimely 20201009 True True 48 := by
  simp [minorReportedTaxiDefectRepairedTimely, historicallyApplicable]
example : taxiLicenceSuspensionDurationSatisfied 20190901 True True True 1 30 := by
  simp [taxiLicenceSuspensionDurationSatisfied, historicallyApplicable]
example : ¬ taxiLicenceSuspensionDurationSatisfied 20190901 True True True 1 7 := by
  simp [taxiLicenceSuspensionDurationSatisfied, historicallyApplicable]
example : ¬ commissionHistoricTaxiPermitPowerAvailable 20020629 True True True := by
  simp [commissionHistoricTaxiPermitPowerAvailable, historicallyApplicable]
example : historicTaxiDecisionPriorNoticeSatisfied 20201009 True False True 0 := by
  simp [historicTaxiDecisionPriorNoticeSatisfied, historicallyApplicable]

end QuebecLaw.HistoricalTaxiServices.Provisions064To126
