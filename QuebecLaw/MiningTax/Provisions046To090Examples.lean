import QuebecLaw.MiningTax.Provisions046To090

namespace QuebecLaw.MiningTax.Provisions046To090

open Std.Internal (Rat)

example : ¬ class12FinalDeduction True True 100 0 0 0 0 := by
  unfold class12FinalDeduction
  native_decide
example : class12FinalDeduction True True 100 20 2 4 40 := by
  unfold class12FinalDeduction
  native_decide
example : postTransferCapitalCostSplit True 100 30 100 30 70 := by
  unfold postTransferCapitalCostSplit
  native_decide
example : ¬ postTransferCapitalCostSplit True 100 0 0 0 100 := by
  unfold postTransferCapitalCostSplit
  native_decide
example : letteredClassCostPortion True 1 1000 150 := by
  unfold letteredClassCostPortion
  native_decide
example : ¬ letteredClassCostPortion False 1 1000 150 := by simp [letteredClassCostPortion]
example : postProductionAllowableAmount True 300 365 500 90 := by
  unfold postProductionAllowableAmount
  native_decide
example : postProductionAllowableAmount True 366 1000 250 250 := by
  unfold postProductionAllowableAmount
  native_decide
example : criticalMineralRemainingLimit True 30000000 2000000 0 := by
  unfold criticalMineralRemainingLimit
  native_decide
example : communityConsultationExpensePool True 100 20 10 30 35 := by
  unfold communityConsultationExpensePool
  native_decide

end QuebecLaw.MiningTax.Provisions046To090
