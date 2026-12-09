import QuebecLaw.Family.SpousalMandatesAndAcquestClassification

namespace QuebecLaw.Family

example : article443SpousalMandatePermitted true true = true := rfl
example : article444JudicialMandateAvailable true true = true := rfl
example : article444CourtTermsFixed false = false := rfl
example : article445CourtMayWithdraw true = true := rfl
example : article445MandateCeasesByLaw false true = true := rfl
example : article446ConsumedIncomeIncludedInAccount true = true := rfl
example : article447MaySeekNullity true true = false := rfl
example : article447DeemedPowerAsToThirdPerson true true true true = true := rfl
example : article447DeemedPowerAsToThirdPerson true true false true = false := rfl
example : article448AppliesToHolding false true = true := rfl
example : article449AcquestBasisApplies (.fruitsOrIncomeOfSpousesProperty false) = false := rfl
example : article450PrivatePropertyBasis (.fruitsOrIncomeOfSuccessionOrGift true) = true := rfl
example : article450PrivatePropertyBasis (.fruitsOrIncomeOfSuccessionOrGift false) = false := rfl
example : article450CompensationReservation .necessaryOccupationalInstruments =
    some .whereApplicable := rfl
example : article451MixedFunding 51 100 = ⟨.privateProperty, .due⟩ := rfl
example : article451MixedFunding 50 100 = ⟨.acquest, .due⟩ := rfl
example : article451InsuranceOrAnnuityCost 100 (some 20) = 20 := rfl
example : article452AcquiredUndividedShare 49 100 = .acquiredSharePrivate .whereApplicable := rfl
example : article452AcquiredUndividedShare 50 100 = .resultingHoldingAcquest .due := rfl
example : article453BenefitClassification (.pecuniaryBenefit false true) = some .acquest := rfl
example : article453BenefitClassification .underlyingRight = some .privateProperty := rfl
example : article453CompensationForPaymentsOrPremiums = .none := rfl
example : article454ClaimAndCompensation .moralOrBodilyInjury = .privateProperty := rfl
example : article454CompensationForAmountsPaidFromAcquests .insuranceOrOtherIndemnificationScheme =
    some .none := rfl
example : article455AccessoryOrImprovement true 50 50 = ⟨.acquest, .due⟩ := rfl
example : article455AccessoryOrImprovement true 49 50 = ⟨.privateProperty, .whereApplicable⟩ := rfl
example : article456SecuritiesAndPremiums .redemptionOrEarlyRepaymentPremium =
    ⟨.privateProperty, .none⟩ := rfl
example : article457ReinvestedIncome true true = some ⟨.privateProperty, .none⟩ := rfl
example : article457ReinvestedIncome false true = none := rfl
example : article458PropertyClassification .intellectualOrIndustrialRight = some .privateProperty :=
  rfl
example : article458PropertyClassification (.fruitsOrIncome true) = some .acquest := rfl
example : article459PresumesAcquest true = false := rfl
example : article460PresumesHalfShareEach false = true := rfl

end QuebecLaw.Family
