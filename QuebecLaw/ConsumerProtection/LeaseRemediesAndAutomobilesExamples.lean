import QuebecLaw.ConsumerProtection.LeaseRemediesAndAutomobiles

namespace QuebecLaw.ConsumerProtection.LeaseRemediesAndAutomobiles

example : ¬ canRepossessUnderSpecifiedSections True True False 50 100 := by
  simp [canRepossessUnderSpecifiedSections]

example : usedAutomobileClass 48 80000 = .a := rfl

example : usedAutomobileClass 48 80001 = .b := rfl

example : usedAutomobileWarrantyLimits .c = some (1, 1700) := rfl

example : ¬ extraRepairAuthorizationComplies True True False := by
  simp [extraRepairAuthorizationComplies]

example : ¬ repairGuaranteeAppliesSinceDelivery 2 5000 := by
  simp [repairGuaranteeAppliesSinceDelivery]

end QuebecLaw.ConsumerProtection.LeaseRemediesAndAutomobiles
