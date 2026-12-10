import QuebecLaw.FinancialAdministration.Provisions001To052

namespace QuebecLaw.FinancialAdministration.Provisions001To052

example : fundTransferAuthority true True False := by simp [fundTransferAuthority]
example : ¬ fundTransferAuthority false True False := by simp [fundTransferAuthority]
example : ¬ specifiedPurposeAccountEligibility True True True := by
  simp [specifiedPurposeAccountEligibility]
example : ¬ pensionSinkingFundDepositCap True True 101 100 := by
  simp [pensionSinkingFundDepositCap]
example : deficientGeneralFundSpecialFundDebitGate True False False True := by
  simp [deficientGeneralFundSpecialFundDebitGate]
example : ¬ authorizedSetoffGate True False True := by simp [authorizedSetoffGate]
example : appropriationBalanceGate True 100 100 := by simp [appropriationBalanceGate]
example : ¬ appropriationBalanceGate True 99 100 := by simp [appropriationBalanceGate]
example : overspendCarryforwardAmount 125 100 25 := by simp [overspendCarryforwardAmount]
example : paymentSuspensionNoticeDuty True True True := by simp [paymentSuspensionNoticeDuty]

end QuebecLaw.FinancialAdministration.Provisions001To052
