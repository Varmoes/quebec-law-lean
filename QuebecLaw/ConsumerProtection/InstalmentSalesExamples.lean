import QuebecLaw.ConsumerProtection.InstalmentSales

namespace QuebecLaw.ConsumerProtection.InstalmentSales

example : courtPermissionRequired True 50 80 20 := by simp [courtPermissionRequired]
example : ¬ courtPermissionRequired True 49 80 20 := by simp [courtPermissionRequired]

example : ¬ defaultRemedyAvailable True (.acceleration False True) := by
  simp [defaultRemedyAvailable, DefaultRemedy.conditionsSatisfied]

example : remedySwitchAvailable .acceleration .repossession True := by
  simp [remedySwitchAvailable]

example : longTermGoodsLease True 3 True := by simp [longTermGoodsLease]

example : ¬ usageChargeMayBeClaimed True True
    (.surrenderOrRepossession False True True 80 100 20) := by
  simp [usageChargeMayBeClaimed, UsageChargeEvent.eligible]

example : usageChargeMayBeClaimed True True
    (.surrenderOrRepossession True True True 80 100 20) := by
  simp [usageChargeMayBeClaimed, UsageChargeEvent.eligible]

end QuebecLaw.ConsumerProtection.InstalmentSales
