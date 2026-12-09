import QuebecLaw.PrivateInternationalLaw.PatrimonialJurisdiction

namespace QuebecLaw.PrivateInternationalLaw

private def locallyConnected : PatrimonialPersonalActionJurisdictionFacts where
  defendantDomiciledOrResidentInQuebec := false
  defendantIsLegalPersonDomiciledOutsideQuebec := false
  defendantHasQuebecEstablishment := false
  disputeConcernsDefendantsQuebecActivities := false
  faultCommittedInQuebec := false
  injurySufferedInQuebec := true
  injuriousActOrOmissionOccurredInQuebec := false
  contractualObligationToBePerformedInQuebec := false
  partiesAgreedToQuebecJurisdictionForSpecificRelationship := false
  defendantSubmittedToQuebecJurisdiction := false
  applicableForeignCourtOrArbitrationAgreement := false

example : locallyConnected.article3148QuebecHasJurisdiction = true := rfl
example : PatrimonialPersonalActionJurisdictionFacts.article3148QuebecHasJurisdiction
    { locallyConnected with applicableForeignCourtOrArbitrationAgreement := true } = false := rfl
example : PatrimonialPersonalActionJurisdictionFacts.article3148QuebecHasJurisdiction
    { locallyConnected with
      applicableForeignCourtOrArbitrationAgreement := true
      defendantSubmittedToQuebecJurisdiction := true } = true := rfl
example : article3149QuebecHasJurisdiction true false = false := rfl
example : article3149WaiverInopposable true true true = true := rfl
example : InsuranceActionJurisdictionFacts.article3150QuebecHasJurisdiction
    ⟨true, false, true, false⟩ = true := rfl
example : InsuranceActionJurisdictionFacts.article3150QuebecHasJurisdiction
    ⟨false, true, false, false⟩ = false := rfl
example : article3151QuebecHasExclusiveFirstInstanceJurisdiction true = true := rfl
example : article3152QuebecHasJurisdiction true false = false := rfl
example : SuccessionJurisdictionFacts.article3153QuebecHasJurisdiction
    ⟨false, false, false, true, false⟩ = false := rfl
example : SuccessionJurisdictionFacts.article3153QuebecHasJurisdiction
    ⟨false, false, false, true, true⟩ = true := rfl
example : MatrimonialRegimeJurisdictionFacts.article3154QuebecHasJurisdiction
    ⟨true, true, false, false, false⟩ = true := rfl
example : MatrimonialRegimeJurisdictionFacts.article3154QuebecHasJurisdiction
    ⟨false, false, false, true, true⟩ = true := rfl

end QuebecLaw.PrivateInternationalLaw
