import QuebecLaw.TaxationAct.Provisions1371To1510

namespace QuebecLaw.TaxationAct.Provisions1371To1510

example : eligibleCorporationPrimarilyCanadianPeriod True 729 729 := by
  unfold eligibleCorporationPrimarilyCanadianPeriod
  decide

example : ¬ eligibleCorporationPrimarilyCanadianPeriod True 729 728 := by
  unfold eligibleCorporationPrimarilyCanadianPeriod
  decide

example : eligibleCorporationPrimarilyCanadianPeriod True 800 730 := by
  unfold eligibleCorporationPrimarilyCanadianPeriod
  decide

example : ordinaryPersonalUseCostBaseFloor True 900 1000 := by
  unfold ordinaryPersonalUseCostBaseFloor
  decide

example : ¬ ordinaryPersonalUseCostBaseFloor False 900 1000 := by
  unfold ordinaryPersonalUseCostBaseFloor
  decide

example : ¬ principalResidenceYearLimit True True False True 4 := by
  unfold principalResidenceYearLimit
  decide

example : principalResidenceYearLimit True True True True 4 := by
  unfold principalResidenceYearLimit
  decide

example : deemedPartialUseChangeProceeds True 200 1 4 50 50 := by
  unfold deemedPartialUseChangeProceeds
  decide

example : dividendEffectFairValueAdjustment True 80 120 120 := by
  unfold dividendEffectFairValueAdjustment
  decide

example : ordinaryInvestmentExpenseExcess True 75 60 15 := by
  unfold ordinaryInvestmentExpenseExcess
  decide

end QuebecLaw.TaxationAct.Provisions1371To1510
