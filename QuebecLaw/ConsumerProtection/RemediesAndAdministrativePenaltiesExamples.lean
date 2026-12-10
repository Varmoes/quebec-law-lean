import QuebecLaw.ConsumerProtection.RemediesAndAdministrativePenalties

namespace QuebecLaw.ConsumerProtection.RemediesAndAdministrativePenalties

example : holiday false true false false = true := by decide
example : deadline 4 2 0 (fun _ => false) = some 6 := by decide
example : deadline 4 2 2 (fun n => n == 6 || n == 7) = some 8 := by decide
example : deadline 4 2 1 (fun n => n == 6 || n == 7) = none := by decide
example : preservesOtherStatutoryRights true = true := rfl
example : section271DemandAvailable .nullity false true true = true := by decide
example : section271DemandAvailable .cancellationAndRestorationOfCreditCharges true false true =
    false := by decide
example : courtMustGrantSection271Demand true true = false := by decide
example : section272Remedies (section272DemandGrounds true true) |>.contains .punitiveDamages :=
  by decide
example : restitutionForProhibitedCharge true true true 1250 = some 1250 := by decide
example : restitutionForProhibitedCharge true true false 1250 = none := by decide
example : defenceOrCrossDemandAvailable true true = true := by decide
example : administrativePenaltyMayApply true true true true 1750 = true := by decide
example : administrativePenaltyMayApply true true true true 1751 = false := by decide
example : administrativePenaltyMayApply true true true false 3500 = true := by decide
example : continuingFailures true 3 = 3 := by decide
example : continuingFailures false 3 = 0 := by decide
example : noticeOfNonComplianceMayBeSent false = false := rfl
example : noticeOfNonComplianceContents true true true false true = false := by decide

end QuebecLaw.ConsumerProtection.RemediesAndAdministrativePenalties
