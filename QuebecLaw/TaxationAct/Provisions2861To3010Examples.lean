import QuebecLaw.TaxationAct.Provisions2861To3010

namespace QuebecLaw.TaxationAct.Provisions2861To3010

example : ordinaryExplorationRateAfter20250325 True True True 20250326 0 := by
  unfold ordinaryExplorationRateAfter20250325
  decide

example : ¬ ordinaryExplorationRateAfter20250325 True True True 20250326 1000 := by
  unfold ordinaryExplorationRateAfter20250325
  decide

example : ¬ ordinaryExplorationRateAfter20250325 False True True 20250326 0 := by
  unfold ordinaryExplorationRateAfter20250325
  decide

example : surfaceExplorationOffsetRateBranch2 True True 2083 := by
  unfold surfaceExplorationOffsetRateBranch2
  decide

example : ¬ historicalElectionDesignationAmendmentBar True 100 111 True := by
  unfold historicalElectionDesignationAmendmentBar
  decide

example : historicalElectionDesignationAmendmentBar True 100 110 True := by
  unfold historicalElectionDesignationAmendmentBar
  decide

example : capitalGainsResidenceDeeming True True False True := by
  unfold capitalGainsResidenceDeeming
  decide

example : ¬ capitalGainsResidenceDeeming True True False False := by
  unfold capitalGainsResidenceDeeming
  decide

example : historicalElectionPenaltyFormula True 10 9000 300 := by
  unfold historicalElectionPenaltyFormula
  decide

example : ¬ capitalGainsDeductionFilingMisconductBar True True False True True := by
  unfold capitalGainsDeductionFilingMisconductBar
  decide

end QuebecLaw.TaxationAct.Provisions2861To3010
