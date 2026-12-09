import QuebecLaw.Family.SupportObligation

namespace QuebecLaw.Family

example : article585MutualDuty .firstDegreeDirectLineRelatives = true := rfl
example : article585MutualDuty .other = false := rfl
example : article586MayClaimForMinor .custodian true = true := rfl
example : article586ParentMayClaimForAdultChild true true true = false := rfl
example : article586CourtMayDirectPayment .parentWhoInstitutedProceedingForAdultChild =
    true := rfl
example : article587RequiredFactorsConsidered ⟨true, true, false, true⟩ = false := rfl
example : article587_1BasicContributionPresumedAdequateAndProportionate true = true := rfl
example : article587_1EligibleExpenseIncrease true false = false := rfl
example : article587_2OrdinarySupport 80 20 = 100 := rfl
example : article587_2CourtMayVary .hardshipFromSupportForChildrenOutsideApplication = true := rfl
example : article587_2CourtMayVary .none = false := rfl
example : article587_3DepartingAgreementCondition true false = false := rfl
example : article588CourtMayAward .provisionForCosts true = true := rfl
example : article589SupportFormAvailable (.lumpSum true) false = false := rfl
example : article589SupportFormAvailable (.lumpSum true) true = true := rfl
example : article589LumpSumPaymentModes = [.allAtOnce, .instalments] := rfl
example : article590JanuaryIndexation true 10 false (some (.alternate 4)) = some 10 := rfl
example : article590JanuaryIndexation true 10 true (some (.alternate 4)) = some 4 := rfl
example : article590JanuaryIndexation true 10 true (some .noIndexation) = none := rfl
example : article591CourtMayOrderAssurance .trustForPayment true = true := rfl
example : article592FullOrPartialDispensationAvailable true false = false := rfl
example : article593MayPursueDebtors 2 = true := rfl
example : article593CourtFixesAmountFor true = true := rfl
example : article594ReviewAvailable true true true = false := rfl
example : article594ReviewAvailable true false true = true := rfl
example : article595ChildPastNeedsClaimAvailable true true true = true := rfl
example : article595ChildPastNeedsClaimAvailable true true false = false := rfl
example : article595NonChildPastNeedsReach true true false true = .fromDateOfDefault := rfl
example : article595NonChildPastNeedsReach true true true false = .provenPastNeedsWithinYear :=
  rfl
example : article595NonChildPastNeedsReach true false true true = .unavailable := rfl
example : article596ArrearsReliefAvailable true true true false = false := rfl
example : article596ArrearsReliefAvailable true true true true = true := rfl
example : article596_1DisclosureRequired true false false = false := rfl
example : article596_1DisclosureRequired false false true = true := rfl
example : article596_1DisclosureCompliant true false = false := rfl
example : article596_1OtherParentMayDemand .legalCosts true false = true := rfl
example : article596_1OtherParentMayDemand .damagesForInjuryIncludingProfessionalFeesAndDisbursements
    true false = false := rfl

end QuebecLaw.Family
