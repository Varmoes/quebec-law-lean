import QuebecLaw.HistoricalLandTransfer.Provisions031To059

namespace QuebecLaw.HistoricalLandTransfer.Provisions031To059

example : ¬ historicalDeferredDutyCancellationRequired True 19960510 True True := by
  simp [historicalDeferredDutyCancellationRequired, historicalQuebecTransferScope]

example : historicalDeferredDutyCancellationRequired True 19960509 True True := by
  simp [historicalDeferredDutyCancellationRequired, historicalQuebecTransferScope]

example : ¬ historicalSmallConsiderationTransferExemptionGate True 19900101 True 500 := by
  simp [historicalSmallConsiderationTransferExemptionGate]

example : historicalLandTransferActCessationApplies True 19960510 := by
  simp [historicalLandTransferActCessationApplies]

end QuebecLaw.HistoricalLandTransfer.Provisions031To059
