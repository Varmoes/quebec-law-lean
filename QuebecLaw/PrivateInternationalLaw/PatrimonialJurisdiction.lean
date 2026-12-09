namespace QuebecLaw.PrivateInternationalLaw

structure PatrimonialPersonalActionJurisdictionFacts where
  defendantDomiciledOrResidentInQuebec : Bool
  defendantIsLegalPersonDomiciledOutsideQuebec : Bool
  defendantHasQuebecEstablishment : Bool
  disputeConcernsDefendantsQuebecActivities : Bool
  faultCommittedInQuebec : Bool
  injurySufferedInQuebec : Bool
  injuriousActOrOmissionOccurredInQuebec : Bool
  contractualObligationToBePerformedInQuebec : Bool
  partiesAgreedToQuebecJurisdictionForSpecificRelationship : Bool
  defendantSubmittedToQuebecJurisdiction : Bool
  applicableForeignCourtOrArbitrationAgreement : Bool
  deriving Repr

/-- Assumes a personal action of a patrimonial nature. Other jurisdictional provisions
may supply grounds independent of this article. -/
def PatrimonialPersonalActionJurisdictionFacts.article3148QuebecHasJurisdiction
    (facts : PatrimonialPersonalActionJurisdictionFacts) : Bool :=
  facts.defendantSubmittedToQuebecJurisdiction ||
    (!facts.applicableForeignCourtOrArbitrationAgreement &&
      (facts.defendantDomiciledOrResidentInQuebec ||
        (facts.defendantIsLegalPersonDomiciledOutsideQuebec &&
          facts.defendantHasQuebecEstablishment && facts.disputeConcernsDefendantsQuebecActivities) ||
        facts.faultCommittedInQuebec || facts.injurySufferedInQuebec ||
        facts.injuriousActOrOmissionOccurredInQuebec ||
        facts.contractualObligationToBePerformedInQuebec ||
        facts.partiesAgreedToQuebecJurisdictionForSpecificRelationship))

def article3149QuebecHasJurisdiction (actionBasedOnConsumerOrEmploymentContract
    consumerOrWorkerDomiciledOrResidentInQuebec : Bool) : Bool :=
  actionBasedOnConsumerOrEmploymentContract && consumerOrWorkerDomiciledOrResidentInQuebec

def article3149WaiverInopposable (actionBasedOnConsumerOrEmploymentContract
    consumerOrWorkerDomiciledOrResidentInQuebec waiverByConsumerOrWorker : Bool) : Bool :=
  article3149QuebecHasJurisdiction actionBasedOnConsumerOrEmploymentContract
    consumerOrWorkerDomiciledOrResidentInQuebec && waiverByConsumerOrWorker

structure InsuranceActionJurisdictionFacts where
  actionBasedOnInsuranceContract : Bool
  holderInsuredOrBeneficiaryDomiciledOrResidentInQuebec : Bool
  coveredInsurableInterestSituatedInQuebec : Bool
  lossTookPlaceInQuebec : Bool
  deriving Repr

def InsuranceActionJurisdictionFacts.article3150QuebecHasJurisdiction
    (facts : InsuranceActionJurisdictionFacts) : Bool :=
  facts.actionBasedOnInsuranceContract &&
    (facts.holderInsuredOrBeneficiaryDomiciledOrResidentInQuebec ||
      facts.coveredInsurableInterestSituatedInQuebec || facts.lossTookPlaceInQuebec)

def article3151QuebecHasExclusiveFirstInstanceJurisdiction
    (actionBasedOnArticle3129Liability : Bool) : Bool :=
  actionBasedOnArticle3129Liability

def article3152QuebecHasJurisdiction (realAction propertyInDisputeSituatedInQuebec : Bool) :
    Bool :=
  realAction && propertyInDisputeSituatedInQuebec

structure SuccessionJurisdictionFacts where
  successionOpensInQuebec : Bool
  anyDefendantDomiciledInQuebec : Bool
  deceasedElectedQuebecLawForSuccession : Bool
  deceasedHasPropertyInQuebec : Bool
  rulingConcernsDevolutionOrTransmissionOfThatProperty : Bool
  deriving Repr

def SuccessionJurisdictionFacts.article3153QuebecHasJurisdiction
    (facts : SuccessionJurisdictionFacts) : Bool :=
  facts.successionOpensInQuebec || facts.anyDefendantDomiciledInQuebec ||
    facts.deceasedElectedQuebecLawForSuccession ||
    (facts.deceasedHasPropertyInQuebec && facts.rulingConcernsDevolutionOrTransmissionOfThatProperty)

structure MatrimonialRegimeJurisdictionFacts where
  regimeDissolvedByDeath : Bool
  quebecHasJurisdictionOverDeceasedSpousesSuccession : Bool
  proceedingRelatesOnlyToPropertySituatedInQuebec : Bool
  caseFallsWithinResidualRule : Bool
  eitherSpouseDomiciledOrResidentInQuebecAtFiling : Bool
  deriving Repr

/-- Assumes a matter concerning a matrimonial or civil union regime.
Applicability of the residual rule is supplied as a classified fact. -/
def MatrimonialRegimeJurisdictionFacts.article3154QuebecHasJurisdiction
    (facts : MatrimonialRegimeJurisdictionFacts) : Bool :=
  (facts.regimeDissolvedByDeath && facts.quebecHasJurisdictionOverDeceasedSpousesSuccession) ||
    facts.proceedingRelatesOnlyToPropertySituatedInQuebec ||
    (facts.caseFallsWithinResidualRule && facts.eitherSpouseDomiciledOrResidentInQuebecAtFiling)

end QuebecLaw.PrivateInternationalLaw
