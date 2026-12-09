import QuebecLaw.IndustrialAccidents.RevalorizationAndIndemnityPayments

namespace QuebecLaw.IndustrialAccidents

example : annualRevalorizationDate .scheduleV = some (1, 1) := by decide
example : annualCpiSample [104, 105] 1 false = none := by decide
example : annualCpiSample [104, 105] 1 true = some ⟨209, 2⟩ := by decide
example : cpiHistoricalMethodAdjustmentRequired true 1 100 = false := by decide
example : annualCpiRoundedTenths ⟨12005, 100⟩ = some 1201 := by decide
example : revalorizationRatioRoundedThousandths 10005 10000 = some 1001 := by decide
example : revalorizedAmount ⟨100, 1⟩ 1005 false = some ⟨101, 1⟩ := by decide
example : revalorizedAmount ⟨100, 1⟩ 1005 true = some ⟨100500, 1000⟩ := by decide
example : commissionPaysIncomeReplacementUnder124 true false true true 14 = true := by decide
example : commissionPaysIncomeReplacementUnder124 true true true true 14 = false := by decide
example : commissionPaysIncomeReplacementUnder124 true true false false 15 = true := by decide
example : employerAllowanceReimbursementLimit true true 15 500 = 0 := by decide
example : incomeReplacementContinuesDespiteReturn true false true = false := by decide
example : commissionMayAdvanceIncomeReplacement true true false true = true := by decide
example : advancedIncomeReplacementRecoveryLimit true false true 500 300 = 300 := by decide
example : advancedIncomeReplacementRecoveryLimit true true false 500 300 = 500 := by decide
example : directIncomeReplacementDepositAuthorized false true = false := by decide
example : alternativeIncomeReplacementPaymentAuthorized false true false false
    (.representativeCapitalInstalments 13) = false := by decide
example : alternativeIncomeReplacementPaymentAuthorized false true false true
    .partialCapitalPlusPensionBalance = false := by decide

end QuebecLaw.IndustrialAccidents
