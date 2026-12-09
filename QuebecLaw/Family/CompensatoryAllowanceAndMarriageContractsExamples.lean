import QuebecLaw.Family.CompensatoryAllowanceAndMarriageContracts

namespace QuebecLaw.Family

example : courtMayOrderCompensatoryAllowance .death true = true := rfl
example : compensatoryAllowanceFactorsConsidered .death true true false = false := rfl
example : compensatoryAllowanceFactorsConsidered .divorce true true false = true := rfl
example : allowanceMayBeClaimedWhenCooperationEnds true true .forcedLiquidation = true := rfl
example : allowanceMayBeClaimedWhenCooperationEnds true true .other = false := rfl
example : cooperatingSpouseMayUseAnyMeansToProveContribution = true := rfl
example : courtFixesAllowanceAmount true true = false := rfl
example : allowanceAwardAppliesSectionsTwoAndThree .familyResidence true = true := rfl
example : spousesMayAgreeOnPartialAllowancePayment true = true := rfl
example : allowanceAfterAgreedPartialPayment 100 30 = some 70 := rfl
example : allowanceAfterAgreedPartialPayment 100 120 = none := rfl
example : marriageContractStipulationPermitted true false = false := rfl
example : partnershipOfAcquestsAppliesByDefault false = true := rfl
example : matrimonialRegimeEffectiveDate 100 = 100 := rfl
example : regimeChangeEffectiveDate 200 = 200 := rfl
example : minorMayMakePremaritalMatrimonialAgreement true true true false = false := rfl
example : minorMayApplyAloneForAgreementAuthorization = true := rfl
example : unauthorizedMinorAgreementMayBeChallenged true true true = false := rfl
example : ProtectedAdultMatrimonialAgreement.meetsArticle436
    ⟨true, true, true, true, false⟩ = false := rfl
example : protectedAdultAgreementMayBeChallenged true false true = false := rfl
example : intendedSpousesMayChangeMatrimonialAgreements true false true true = false := rfl
example : spousesMayChangeMarriageContractGift true true false = false := rfl
example : creditorMaySeekDeclarationOfNonOpposability true true = true := rfl
example : spousesRepresentUnbornChildForGiftChangeOrCancellation true true = true := rfl
example : marriageContractAbsolutelyNullForDefectOfForm false = true := rfl
example : MarriageContractChangeNotice.meetsArticle441 ⟨true, false⟩ = false := rfl
example : marriageContractChangeNotationComplies true true true true false = false := rfl
example : marriageContractNoticeMustBeRegisteredOnNotarysRequisition = true := rfl

end QuebecLaw.Family
