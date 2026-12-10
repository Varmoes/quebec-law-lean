import QuebecLaw.DepositProtection.CooperativeResolutionTransactions

namespace QuebecLaw.DepositProtection.CooperativeResolutionTransactions

example : articlesSufficient40_27 ⟨true,true,true,false,false,false,false,false⟩ = false := by decide
example : nameForExercise40_30 true = .predecessorCooperativeOrFund := by decide
example : amalgamationWindingUpConditions40_32 true false false = false := by decide
example : contemplatedAssetManagementTransfer40_37 true true = false := by decide
example : realRightPurged40_42 true false true true = false := by decide
example : realRightPurged40_42 true false true false = true := by decide
example : transactionDeemedMadeWithBridge40_43 false true true = false := by decide
example : temporaryProtectionContinues40_46 true false 89 = true := by decide
example : temporaryProtectionContinues40_46 true false 90 = false := by decide
example : transferEffective40_49 true false = false := by decide
example : indemnityEligible40_51 true false = false := by decide
example : divisionCeasesToApply40_54 true false = false := by decide

end QuebecLaw.DepositProtection.CooperativeResolutionTransactions
