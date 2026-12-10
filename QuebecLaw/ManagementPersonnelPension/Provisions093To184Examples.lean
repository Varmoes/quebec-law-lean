import QuebecLaw.ManagementPersonnelPension.Provisions093To184

namespace QuebecLaw.ManagementPersonnelPension.Provisions093To184

private def verified : Applicability := ⟨True, True⟩
private def unverified : Applicability := ⟨True, False⟩

example : minimumAveragePensionableSalary verified 700000 := by
  simp [minimumAveragePensionableSalary, Applicability.verified, verified]
example : ¬ minimumAveragePensionableSalary unverified 700000 := by
  simp [minimumAveragePensionableSalary, Applicability.verified, unverified]
example : ordinaryActuarialReduction verified 12 100000 6000 True False := by
  simp [ordinaryActuarialReduction, Applicability.verified, verified]
example : ¬ ordinaryActuarialReduction verified 12 100000 6000 True True := by
  simp [ordinaryActuarialReduction, Applicability.verified, verified]
example : earlyCohortAdditionFreeze verified 2023 20161231 True True := by
  simp [earlyCohortAdditionFreeze, Applicability.verified, verified]
example : ¬ earlyCohortAdditionFreeze verified 2024 20161231 True True := by
  simp [earlyCohortAdditionFreeze, Applicability.verified, verified]
example : laterCohortOrdinaryFreeze verified 2026 20190630 True := by
  simp [laterCohortOrdinaryFreeze, Applicability.verified, verified]
example : ¬ laterCohortOrdinaryFreeze verified 2026 20190701 True := by
  simp [laterCohortOrdinaryFreeze, Applicability.verified, verified]
example : laterMaternityLeaveCredits verified 130 True True True := by
  simp [laterMaternityLeaveCredits, Applicability.verified, verified]
example : ¬ laterMaternityLeaveCredits verified 131 True True True := by
  simp [laterMaternityLeaveCredits, Applicability.verified, verified]

end QuebecLaw.ManagementPersonnelPension.Provisions093To184
