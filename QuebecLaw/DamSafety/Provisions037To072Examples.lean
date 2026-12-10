import QuebecLaw.DamSafety.Provisions037To072

namespace QuebecLaw.DamSafety.Provisions037To072

example : orderPriorNoticeOrUrgencyGate True False 15 := by
  simp [orderPriorNoticeOrUrgencyGate]

example : ¬ orderPriorNoticeOrUrgencyGate True False 14 := by
  simp [orderPriorNoticeOrUrgencyGate]

example : orderPriorNoticeOrUrgencyGate False True 0 := by
  simp [orderPriorNoticeOrUrgencyGate]

example : delegatedInitialSafetyOrderGate True True false 90 := by
  simp [delegatedInitialSafetyOrderGate]

example : ¬ delegatedInitialSafetyOrderGate True True false 91 := by
  simp [delegatedInitialSafetyOrderGate]

example : ¬ delegatedInitialSafetyOrderGate True True true 90 := by
  simp [delegatedInitialSafetyOrderGate]

example : ¬ orderIssuanceCostClaimSuspended True true := by
  simp [orderIssuanceCostClaimSuspended]

example : section355AdministrativePenaltyDollars true = 250 := rfl
example : section359AdministrativePenaltyDollars false = 10000 := rfl

example : ¬ section42FineWithinBaseRange false 29999 := by
  simp [section42FineWithinBaseRange]

end QuebecLaw.DamSafety.Provisions037To072
