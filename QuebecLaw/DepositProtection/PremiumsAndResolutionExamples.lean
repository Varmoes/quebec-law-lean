import QuebecLaw.DepositProtection.PremiumsAndResolution

namespace QuebecLaw.DepositProtection.PremiumsAndResolution

example : premiumAmount 800 1000 = 1000 := by decide
example : ¬ transposedReceivershipPowerAvailable 4 True := by
  simp [transposedReceivershipPowerAvailable]
example : ¬ resolutionContractRestrictionApplies True True False (.preResolutionDefault True) := by
  simp [resolutionContractRestrictionApplies, ProtectedResolutionGround.protected]
example : ¬ securityExemptionMayIssue True True True True := by simp [securityExemptionMayIssue]
example : ¬ specialFinancialControlsApply True True False := by simp [specialFinancialControlsApply]

end QuebecLaw.DepositProtection.PremiumsAndResolution
