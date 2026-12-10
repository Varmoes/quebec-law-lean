import QuebecLaw.MunicipalIndustrialImmovables.Provisions001To032

namespace QuebecLaw.MunicipalIndustrialImmovables.Provisions001To032

example : ¬ annualSpendingBylawNeedsVoterApproval false false 10 1000 := by
  unfold annualSpendingBylawNeedsVoterApproval
  decide

example : annualSpendingBylawNeedsVoterApproval false false 11 1000 := by
  unfold annualSpendingBylawNeedsVoterApproval
  decide

example : ¬ annualSpendingBylawNeedsVoterApproval true true 11 1000 := by
  unfold annualSpendingBylawNeedsVoterApproval
  decide

example : nonLoanSpendingDeemedAtFirstUse 250 = 250 := rfl
example : ordinaryAlienationPriceFloor 500 (some 450) = 450 := rfl
example : ordinaryAlienationPriceFloor 500 (some 550) = 500 := rfl
example : ordinaryAlienationPriceFloor 500 none = 500 := rfl

example : netProceedsToGeneralFund 500 300 = 200 := rfl
example : netProceedsToGeneralFund 300 500 = 0 := rfl

example : ¬ reacquiredPropertyTransactionsCovered False True False := by
  simp [reacquiredPropertyTransactionsCovered]

example : ¬ expensesRequireLoanBylaw 500 500 := by
  unfold expensesRequireLoanBylaw
  decide

example : boardLeaseTermAllowed 10 10 := by
  unfold boardLeaseTermAllowed
  decide

example : ¬ earlierActRetainsEffect True True true := by
  simp [earlierActRetainsEffect]

end QuebecLaw.MunicipalIndustrialImmovables.Provisions001To032
