import QuebecLaw.TaxationAct.Provisions851To970

namespace QuebecLaw.TaxationAct.Provisions851To970

example : representationDeductionTenYearElection True True 1000 100 := by
  unfold representationDeductionTenYearElection
  decide

example : ¬ representationDeductionTenYearElection False True 1000 100 := by
  unfold representationDeductionTenYearElection
  decide

example : eligibleShipyardWorkContractWindow True True 20140605 := by
  unfold eligibleShipyardWorkContractWindow
  decide

example : ¬ eligibleShipyardWorkContractWindow True True 20140604 := by
  unfold eligibleShipyardWorkContractWindow
  decide

example : ¬ eligibleShipyardWorkContractWindow True True 20240101 := by
  unfold eligibleShipyardWorkContractWindow
  decide

example : additionalDepreciationProportionalFormula True 60 1 3 20 := by
  unfold additionalDepreciationProportionalFormula
  decide

example : periodicalHalfAdvertisingDeduction True True True 79 100 200 100 := by
  unfold periodicalHalfAdvertisingDeduction
  decide

example : ¬ periodicalHalfAdvertisingDeduction True True True 80 100 200 100 := by
  unfold periodicalHalfAdvertisingDeduction
  decide

example : hybridMismatchRestrictedDeductionCap True True 100 100 := by
  unfold hybridMismatchRestrictedDeductionCap
  decide

example : ¬ hybridMismatchRestrictedDeductionCap True True 100 101 := by
  unfold hybridMismatchRestrictedDeductionCap
  decide

end QuebecLaw.TaxationAct.Provisions851To970
