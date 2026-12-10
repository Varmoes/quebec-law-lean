import QuebecLaw.Cooperatives.RebatesAndAmalgamation

namespace QuebecLaw.Cooperatives.RebatesAndAmalgamation

example : ¬ enhancementRebate1494 True True True True True False := by simp [enhancementRebate1494]
example : alternativeRebateAllocation152 True True True := by simp [alternativeRebateAllocation152]
example : deficitReserveOrder15201 = [.futureRebates, .enhancement, .general] := rfl
example : ¬ memberAssetAcquisitionBarred15202 False True := by simp [memberAssetAcquisitionBarred15202]
example : amalgamationEffectiveDay1521 12 (some 15) = 15 := rfl
example : ¬ solvencyBarWithException1541 False True True := by simp [solvencyBarWithException1541]
example : solvencyBarWithException1541 True True True := by simp [solvencyBarWithException1541]
example : approvalVote157 4 6 := by simp [approvalVote157]
example : ¬ approvalVote157 0 0 := by simp [approvalVote157]
example : absorptionSize164 25 100 999 1000 := by simp [absorptionSize164]
example : ¬ absorptionSize164 26 100 251 1000 := by simp [absorptionSize164]
example : rightsObligationsAndMembershipTransfer172 20 20 := by simp [rightsObligationsAndMembershipTransfer172]

end QuebecLaw.Cooperatives.RebatesAndAmalgamation
