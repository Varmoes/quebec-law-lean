import QuebecLaw.Obligations.ResidentialSalesAndRecourse

namespace QuebecLaw.Obligations

example : article1779WarrantyLimitedToHeirStatus false = true := rfl
example : article1779WarrantyLimitedToHeirStatus true = false := rfl

example : Article1780Amounts.totalToHandOver ⟨10, 50, 70⟩ = 130 := by decide
example : Article1780Amounts.totalToHandOver ⟨0, 50, 0⟩ = 50 := by decide

private def amounts1781 : Article1781Amounts := ⟨10, 20, 30, 80⟩

example : amounts1781.reimbursementToSeller = 60 := by decide
example : amounts1781.successionDebtsBuyerMustPay = 80 := rfl

example : Article1782RightFacts.isLitigious ⟨true, false, false, true, false⟩ = true := rfl
example : Article1782RightFacts.isLitigious ⟨false, false, true, false, true⟩ = true := rfl
example : Article1782RightFacts.isLitigious ⟨true, true, true, false, false⟩ = false := rfl
example : Article1782RightFacts.isLitigious ⟨false, false, false, true, true⟩ = false := rfl

example : article1783SaleIsAbsolutelyNull .judge true = true := rfl
example : article1783SaleIsAbsolutelyNull .advocate true = true := rfl
example : article1783SaleIsAbsolutelyNull .notary true = true := rfl
example : article1783SaleIsAbsolutelyNull .officerOfJustice true = true := rfl
example : article1783SaleIsAbsolutelyNull .other true = false := rfl
example : article1783SaleIsAbsolutelyNull .notary false = false := rfl

private def eligibleWithdrawal : Article1784WithdrawalFacts := ⟨true, true, false, false, false,
  false, false⟩

example : eligibleWithdrawal.mayWithdraw = true := rfl
example : Article1784WithdrawalFacts.mayWithdraw
    { eligibleWithdrawal with rightClaimedAgainstPersonSeekingWithdrawal := false } = false := rfl
example : Article1784WithdrawalFacts.mayWithdraw
    { eligibleWithdrawal with soldToCreditorInPaymentOfWhatIsDue := true } = false := rfl
example : Article1784WithdrawalFacts.mayWithdraw
    { eligibleWithdrawal with soldToCoheirOrCoownerOfRight := true } = false := rfl
example : Article1784WithdrawalFacts.mayWithdraw
    { eligibleWithdrawal with soldToPossessorOfPropertySubjectToRight := true } = false := rfl
example : Article1784WithdrawalFacts.mayWithdraw
    { eligibleWithdrawal with courtAffirmedRightByJudgment := true } = false := rfl
example : Article1784WithdrawalFacts.mayWithdraw
    { eligibleWithdrawal with rightEstablishedAndCaseReadyForJudgment := true } = false := rfl
example : eligibleWithdrawal.dischargedByPaymentToBuyer ⟨200, 20, 10⟩ 230 = true := by decide
example : eligibleWithdrawal.dischargedByPaymentToBuyer ⟨200, 20, 10⟩ 229 = false := by decide

end QuebecLaw.Obligations
