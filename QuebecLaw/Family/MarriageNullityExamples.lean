import QuebecLaw.Family.MarriageNullity

namespace QuebecLaw.Family

example : article380ApplicationMayProceed true true false false true = false := rfl
example : article380ApplicationMayProceed true true false true true = true := rfl
example : ChildMarriageNullityProtection.parentalRightsAndDuties ∈ article381ProtectionsPreserved :=
  by decide
example : articles382To384PatrimonialEffects true true false =
    .presumeAndLiquidatePatrimonialRights := rfl
example : articles382To384PatrimonialEffects false false false =
    .bothTakeBackTheirProperty := rfl
example : articles382To384PatrimonialEffects true false false =
    .soleGoodFaithSpouseMayRetakePropertyOrSeekLiquidation := rfl
example : articles385And386GiftEffect .interVivos true .deferInterVivosPayment =
    .qualifyingGiftPaymentDeferred := rfl
example : articles385And386GiftEffect .mortisCausaFromOneSpouseToOther true .noModification =
    .nullUnderArticle386 := rfl
example : article387PresumedGoodFaith false = true := rfl
example : article388CourtDetermines .childCustodyMaintenanceAndEducation false = true := rfl
example : article389SupportStatus true (.claimReserved true true false) =
    .rightToClaimReserved := rfl
example : article389SupportStatus true (.claimReserved true true true) = .extinguished := rfl
example : article389SupportStatus false .none = .extinguished := rfl
example : article390CourtMayDeclareSupportExtinguished true true = true := rfl

end QuebecLaw.Family
