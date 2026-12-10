import QuebecLaw.UtilityCompanies.Provisions001To051

open QuebecLaw.UtilityCompanies.Provisions001To051

example : ¬ registeredJointStockCompany (archivedEditionApplies False) True True := by
  simp [registeredJointStockCompany, archivedEditionApplies]

example : formationNumericalLimitsComply false 5 15000 50 := by
  simp [formationNumericalLimitsComply, shareFaceValueDollars, authorizedCapitalCapDollars]

example : ¬ formationNumericalLimitsComply false 5 15001 50 := by
  simp [formationNumericalLimitsComply, shareFaceValueDollars, authorizedCapitalCapDollars]

example : formationNumericalLimitsComply true 5 30000 50 := by
  simp [formationNumericalLimitsComply, shareFaceValueDollars, authorizedCapitalCapDollars]

example : ¬ directorsHaveQuorum 4 8 := by simp [directorsHaveQuorum]
example : tenDayNoticeTimely 10 := by simp [tenDayNoticeTimely]
example : ¬ tenDayNoticeTimely 9 := by simp [tenDayNoticeTimely]

example : ¬ prohibitedDividendLiabilityApplies True True True True True := by
  simp [prohibitedDividendLiabilityApplies]

example : ¬ stockTransferEffectiveForOrdinaryPurposes True False := by
  simp [stockTransferEffectiveForOrdinaryPurposes]

example : stockTransferEffectiveForDebtLiability True True := by
  simp [stockTransferEffectiveForDebtLiability]
