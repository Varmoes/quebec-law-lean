import QuebecLaw.Successions.CollateralDevolutionAndSupport

namespace QuebecLaw.Successions

example : ordinaryCollateralLineAllocationAtTier true true = .ascendancyAtTier := rfl
example : ordinaryCollateralLineAllocationAtTier false false = .continueSearching := rfl
example : relativesInOneLineInheritEntireSuccession false true = true := rfl
example : collateralRelativeWithinSuccessionDegree 8 = true := by decide
example : collateralRelativeWithinSuccessionDegree 9 = false := by decide
example : supportCreditorMayClaimFromSuccession true true true = false := rfl
example : successionSupportFixingRoute true true true true =
    .exceptionForFormerSpouseReceivingSupport := rfl
example : successionSupportFixingRoute false false true false = .courtAbsentAgreement := rfl
example : SuccessionSupportFactors.considered
    ⟨true, true, true, false, true, true, true, true, true⟩ = true := rfl
example : liberalityIncludedForSpouseOrDescendantSupport .spouseOrDescendant false true = true :=
  rfl
example : spouseOrDescendantSupportContributionWithinLimit 15 101 36 = false := by decide
example : spouseOrDescendantSupportContributionWithinLimit 14 101 36 = true := by decide
example : cappedContributionIsWholeUnitMaximum .formerSpouse 21 100 50 215 = true :=
  by decide
example : cappedContributionIsWholeUnitMaximum .otherSupportCreditor 60 100 50 1000 =
    false := by decide
example : courtMayReduceLiberalityForSupport .spouseOrDescendant true true true = false := rfl
example : receivedLiberalityImputedToSupportClaim .spouseOrDescendant true = true := rfl
example : transactionPresumedLiberality .charge true true = true := rfl
example : successionBenefitTreatedAsLiberality .insuranceOfPersons true false = false := rfl
example : successionBenefitRightsTransferableOrSeizableForSupport .insuranceOfPersons true =
    true := rfl
example : successionCustomaryExpenseExcludedFromLiberalities .customaryGift true = false := rfl
example : reductionMayProceedAgainstBeneficiaries 3 = true := by decide
example : courtMaySetReductionShareForBeneficiary true false = false := rfl

end QuebecLaw.Successions
