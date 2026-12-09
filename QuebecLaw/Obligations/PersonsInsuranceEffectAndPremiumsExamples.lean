import QuebecLaw.Obligations.PersonsInsuranceEffectAndPremiums

namespace QuebecLaw.Obligations

example : article2425LifeInsuranceEffectiveAt (some 4) true true true = some 4 := rfl
example : article2425LifeInsuranceEffectiveAt (some 4) false true true = none := rfl
example : article2425LifeInsuranceEffectiveAt (some 4) true false true = none := rfl
example : article2425LifeInsuranceEffectiveAt (some 4) true true false = none := rfl

example : Article2426PolicyDelivery.accidentOrSicknessInsuranceEffectiveAt
    (.deliveredToPolicyholder 5) = some 5 := rfl
example : Article2426PolicyDelivery.accidentOrSicknessInsuranceEffectiveAt
    (.givenToInsurersRepresentativeForUnconditionalDelivery 8 true) = some 8 := rfl
example : Article2426PolicyDelivery.accidentOrSicknessInsuranceEffectiveAt
    (.givenToInsurersRepresentativeForUnconditionalDelivery 8 false) = none := rfl

example : article2427StatutoryGraceDays = 30 := rfl
example : article2427StatutoryGraceStatus true false true = .initialPremiumOutsideStatutoryGrace :=
  rfl
example : article2427StatutoryGraceStatus false false false = .inForceDuringStatutoryGrace := rfl
example : article2427StatutoryGraceStatus false true true = .paidWithinStatutoryGrace := rfl
example : article2427StatutoryGraceStatus false false true =
    .terminatesForNonpaymentUnderStatutoryPeriod := rfl

example : Article2428BillPresentation.honouredOnFirstPresentation.paymentDeemedMade = true := rfl
example : Article2428BillPresentation.paymentDeemedMade (.dishonouredBecauseOfIssuersDeath true) =
    true := rfl
example : Article2428BillPresentation.paymentDeemedMade (.dishonouredBecauseOfIssuersDeath false) =
    false := rfl

example : article2429GraceRuleBarsInterest .individual true = true := rfl
example : article2429GraceRuleBarsInterest .group true = false := rfl
example : article2429PremiumInterestWithinLimit 900 900 = true := by decide
example : article2429PremiumInterestWithinLimit 901 900 = false := by decide

example : article2430MeetsCancellationNoticeMinimum true 14 = false := by decide
example : article2430MeetsCancellationNoticeMinimum true 15 = true := by decide
example : article2430MeetsCancellationNoticeMinimum false 15 = false := by decide

private def reinstatementFacts : Article2431ReinstatementFacts := ⟨true, true, true, false, false⟩

example : reinstatementFacts.insurerMustReinstate = true := rfl
example : Article2431ReinstatementFacts.insurerMustReinstate
    { reinstatementFacts with surrenderValuePaid := true } = false := rfl
example : Article2431ReinstatementFacts.insurerMustReinstate
    { reinstatementFacts with policyholderElectedReductionOrExtensionOfCoverage := true } =
    false := rfl
example : article2431PolicyholderAmountOwed 80 20 5 = 105 := by decide

example : article2432AmountPayableFromAdvances 900 1000 600 = 600 := by decide
example : article2432AmountPayableFromAdvances 900 500 600 = 500 := by decide
example : article2432AmountPayableFromAdvances 300 500 600 = 300 := by decide

example : article2433MayDemandOverduePremiumsAtSettlement .individual .life = false := rfl
example : article2433MayDemandOverduePremiumsAtSettlement .group .life = true := rfl
example : article2433MayDemandOverduePremiumsAtSettlement .individual .health = true := rfl
example : article2433DeductionFromBenefits .individual 1050 1000 = 1000 := by decide
example : article2433DeductionFromBenefits .group 500 1000 = 0 := rfl

example : article2434RestartedPeriodInYears true .givesEffectToSuicideExclusion = some 2 := rfl
example : article2434RestartedPeriodInYears true
    .annulmentOrReductionForRiskMisrepresentationOrConcealment = some 2 := rfl
example : article2434RestartedPeriodInYears false .givesEffectToSuicideExclusion = none := rfl
example : article2434RestartedPeriodInYears true .other = none := rfl

end QuebecLaw.Obligations
