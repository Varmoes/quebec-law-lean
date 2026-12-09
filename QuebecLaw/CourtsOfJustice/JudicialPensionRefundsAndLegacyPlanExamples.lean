import QuebecLaw.CourtsOfJustice.JudicialPensionRefundsAndLegacyPlan

namespace QuebecLaw.CourtsOfJustice.JudicialPensionRefundsAndLegacyPlan

example : ¬ disabledChildBarsHeirRefundFrench 25 True := by
  simp [disabledChildBarsHeirRefundFrench]

example : disabledChildBarsHeirRefundEnglish 25 True := by
  simp [disabledChildBarsHeirRefundEnglish]

example : annualIndexAdjustment 20000101 400 = (400, 2) := by decide

example : annualIndexAdjustment 19991231 400 = (100, 1) := by decide

example : resignationPensionAmountCompliant false 25 20480 True := by
  simp [resignationPensionAmountCompliant, pensionAmount]

example : ¬ spouseBalanceBranchAllowed 91 True True := by simp [spouseBalanceBranchAllowed]

example : ¬ legacyAdmissibilityServiceCounted True False False False True := by
  simp [legacyAdmissibilityServiceCounted]

end QuebecLaw.CourtsOfJustice.JudicialPensionRefundsAndLegacyPlan
