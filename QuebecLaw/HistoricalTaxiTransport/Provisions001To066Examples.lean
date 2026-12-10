import QuebecLaw.HistoricalTaxiTransport.Provisions001To066

namespace QuebecLaw.HistoricalTaxiTransport.Provisions001To066

example : taxiDriverMustHoldBothCredentials True 20020629 True True := by
  simp [taxiDriverMustHoldBothCredentials, historicalScope]

example : ¬ taxiDriverMustHoldBothCredentials True 20020630 True True := by
  simp [taxiDriverMustHoldBothCredentials, historicalScope]

example : renewalApplicationAfterRefusalTimely True 20020629 15 := by
  simp [renewalApplicationAfterRefusalTimely, historicalScope]

example : ¬ renewalApplicationAfterRefusalTimely True 20020629 16 := by
  simp [renewalApplicationAfterRefusalTimely, historicalScope]

example : commissionAdverseActionNoticeGate True 20020629 True 10 := by
  simp [commissionAdverseActionNoticeGate, historicalScope]

example : ¬ interimOperationDurationGate True 20020629 7 false := by
  simp [interimOperationDurationGate, historicalScope]

example : interimOperationDurationGate True 20020629 7 true := by
  simp [interimOperationDurationGate, historicalScope]

end QuebecLaw.HistoricalTaxiTransport.Provisions001To066
