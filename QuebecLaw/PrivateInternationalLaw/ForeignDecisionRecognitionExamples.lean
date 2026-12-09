import QuebecLaw.PrivateInternationalLaw.ForeignDecisionRecognition

namespace QuebecLaw.PrivateInternationalLaw

example : Article3155DecisionFacts.refusalGrounds
    ⟨true, false, true, true, false, none, false, false⟩ = [] := rfl
example : Article3155DecisionFacts.refusalGrounds
    ⟨false, true, false, false, true, some .pendingInQuebecFirstSeized, true, true⟩ =
      [.lackOfInternationalJurisdiction, .ordinaryRecourseOrNotFinalOrNotEnforceable,
        .fundamentalProceduralBreach, .parallelDispute .pendingInQuebecFirstSeized,
        .manifestInternationalPublicOrderConflict, .foreignTaxObligations] := rfl
example : article3156DefaultDecisionEffect true false true = .mustRefuseForUnprovenService := rfl
example : article3156DefaultDecisionEffect true true true =
    .mayRefuseForInabilityToLearnOfActOrDefend := rfl
example : article3156DefaultDecisionEffect true true false = .noDefaultGroundForRefusal := rfl
example : article3157DifferentLawAloneCannotJustifyRefusal true true = true := rfl
example : article3158ReviewConfinedToTitleRequirements true true = false := rfl
example : article3159PartialRecognitionOrEnforcementAvailable true true = true := rfl
example : article3159PartialRecognitionOrEnforcementAvailable false true = false := rfl
example : article3160SupportPaymentWithinRecognitionScope true .due = true := rfl
example : article3160SupportPaymentWithinRecognitionScope true .toBecomeDue = true := rfl
example : article3161ExchangeRateDate (10 : Nat) = 10 := rfl
example : article3161CanadianAmount 1200 5 4 = some ⟨6000, 4⟩ := rfl
example : article3161CanadianAmount 1200 5 0 = none := rfl
example : article3161RenditionAuthorityLawGovernsInterest false = true := rfl
example : article3162ReciprocalTaxRecognitionAndEnforcement true false = false := rfl
example : article3162ReciprocalTaxRecognitionAndEnforcement true true = true := rfl
example : article3163ForeignSettlementRecognitionRequirementsMet false true = false := rfl
example : article3163ForeignSettlementRecognitionRequirementsMet true true = true := rfl

end QuebecLaw.PrivateInternationalLaw
