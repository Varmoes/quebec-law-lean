import QuebecLaw.EnergyBoard.Provisions047To092

namespace QuebecLaw.EnergyBoard.Provisions047To092

example : ¬ ordinaryReviewOrInjunctionBarApplies True True True True := by
  simp [ordinaryReviewOrInjunctionBarApplies]

example : ¬ inspectionEntryAuthorized False True True True := by
  simp [inspectionEntryAuthorized]

example : ¬ informationMisconductProhibited True False True False := by
  simp [informationMisconductProhibited]

example : ordinaryGasRatePeriodCompliant True 12 True := by
  simp [ordinaryGasRatePeriodCompliant]

example : assetFairValueMatches True 100 30 70 := by
  simp [assetFairValueMatches]

example : ¬ renewableGasExpansionValueWithinCeiling True True True 60 100 50 := by
  unfold renewableGasExpansionValueWithinCeiling
  decide

example : ¬ priorReviewVarianceNoticeTimely True 29 True := by
  simp [priorReviewVarianceNoticeTimely]

example : ¬ domesticRateIncreaseWithinGovernmentCap True True 4 3 := by
  simp [domesticRateIncreaseWithinGovernmentCap]

example : ¬ renewableElectricitySingleConsumerException True True True True True False := by
  simp [renewableElectricitySingleConsumerException]

example : ¬ consumerElectricityDistributionProhibited True True False True := by
  simp [consumerElectricityDistributionProhibited]

end QuebecLaw.EnergyBoard.Provisions047To092
