namespace QuebecLaw.CivilProcedure.HagueService

inductive ConventionServiceDocument where
  | judicial
  | extrajudicial
  deriving Repr, DecidableEq

/-- Assumes a service relationship to which the Convention otherwise applies.
Article 1 excludes a case when the addressee's address is unknown. -/
def article1ConventionApplies
    (civilOrCommercialMatter documentToBeTransmittedForServiceAbroad addresseeAddressKnown : Bool)
    (_document : ConventionServiceDocument) : Bool :=
  civilOrCommercialMatter && documentToBeTransmittedForServiceAbroad && addresseeAddressKnown

structure Article2CentralAuthorityFacts where
  contractingStateDesignatedCentralAuthority : Bool
  receivesRequestsFromOtherContractingStates : Bool
  processesRequestsAccordingToArticlesThreeThroughSix : Bool
  organizedUnderDomesticLaw : Bool
  deriving Repr

def Article2CentralAuthorityFacts.requirementsMet (facts : Article2CentralAuthorityFacts) : Bool :=
  facts.contractingStateDesignatedCentralAuthority && facts.receivesRequestsFromOtherContractingStates &&
    facts.processesRequestsAccordingToArticlesThreeThroughSix && facts.organizedUnderDomesticLaw

structure Article3RequestFacts where
  forwardedByAuthorityOrOfficerCompetentUnderLawOfStateOfOrigin : Bool
  forwardedToCentralAuthorityOfStateAddressed : Bool
  conformsToConventionModel : Bool
  documentOrCopyAnnexed : Bool
  requestFurnishedInDuplicate : Bool
  documentFurnishedInDuplicate : Bool
  deriving Repr

def Article3RequestFacts.requirementsMet (facts : Article3RequestFacts) : Bool :=
  facts.forwardedByAuthorityOrOfficerCompetentUnderLawOfStateOfOrigin &&
    facts.forwardedToCentralAuthorityOfStateAddressed && facts.conformsToConventionModel &&
    facts.documentOrCopyAnnexed && facts.requestFurnishedInDuplicate &&
    facts.documentFurnishedInDuplicate

def article3LegalisationOrEquivalentFormalityRequired : Bool :=
  false

def article4CentralAuthorityMustNotifyObjections
    (centralAuthorityConsidersRequestNoncompliantWithConvention : Bool) : Bool :=
  centralAuthorityConsidersRequestNoncompliantWithConvention

def article4ObjectionNoticeRequirementsMet (applicantPromptlyInformed objectionsSpecified : Bool) :
    Bool :=
  applicantPromptlyInformed && objectionsSpecified

inductive Article5OrdinaryServiceMethod where
  | addressedStateDomesticMethodForPersonsInTerritory
  | applicantsParticularMethod (compatibleWithAddressedStateLaw : Bool)
  deriving Repr, DecidableEq

def article5OrdinaryServiceMethodPermitted : Article5OrdinaryServiceMethod → Bool
  | .addressedStateDomesticMethodForPersonsInTerritory => true
  | .applicantsParticularMethod compatible => compatible

def article5OrdinaryServiceActorAuthorized
    (centralAuthorityServesOrArrangesServiceByAppropriateAgency : Bool) :
    Bool :=
  centralAuthorityServesOrArrangesServiceByAppropriateAgency

/-- Delivery to an addressee who accepts it is subject to the particular
method rule in article 5(1)(b). -/
def article5VoluntaryDeliveryPermitted
    (addresseeAcceptsVoluntarily particularRequestedMethodGoverns : Bool) : Bool :=
  addresseeAcceptsVoluntarily && !particularRequestedMethodGoverns

def article5MayRequireOfficialLanguage (servedUnderFirstParagraph : Bool) : Bool :=
  servedUnderFirstParagraph

def article5OfficialLanguageRequirementMet
    (centralAuthorityRequiredOfficialLanguage writtenOrTranslatedIntoAnOfficialLanguageOfAddressedState :
      Bool) : Bool :=
  !centralAuthorityRequiredOfficialLanguage || writtenOrTranslatedIntoAnOfficialLanguageOfAddressedState

def article5SummaryServiceRequirementMet (modelRequestSummaryServedWithDocument : Bool) :
    Bool :=
  modelRequestSummaryServedWithDocument

inductive Article6CertificateIssuer where
  | addressedStateCentralAuthority
  | dulyDesignatedJudicialAuthority
  | dulyDesignatedNonJudicialAuthority
  deriving Repr, DecidableEq

inductive Article6ServiceOutcome where
  | served (methodPlaceDateAndRecipientStated : Bool)
  | notServed (reasonsPreventingServiceStated : Bool)
  deriving Repr, DecidableEq

def article6CertificateRequirementsMet (_issuer : Article6CertificateIssuer)
    (certificateConformsToConventionModel forwardedDirectlyToApplicant : Bool)
    (outcome : Article6ServiceOutcome) : Bool :=
  certificateConformsToConventionModel && forwardedDirectlyToApplicant &&
    match outcome with
    | .served details | .notServed details => details

def article6ApplicantMayRequireCountersignature
    (issuer : Article6CertificateIssuer) : Bool :=
  issuer == .dulyDesignatedNonJudicialAuthority

/-- Either a Central Authority or a judicial authority may countersign. -/
def article6CountersignatureAcceptedWhenRequired
    (applicantRequiredCountersignature countersignedByCentralOrJudicialAuthority : Bool) : Bool :=
  !applicantRequiredCountersignature || countersignedByCentralOrJudicialAuthority

def article7PrintedTermsRequirementMet (printedInFrenchOrEnglish : Bool) : Bool :=
  printedInFrenchOrEnglish

def article7AdditionalPrintedLanguagePermitted (officialLanguageOfStateOfOrigin : Bool) :
    Bool :=
  officialLanguageOfStateOfOrigin

inductive Article7BlankLanguage where
  | languageOfStateAddressed
  | french
  | english
  | other
  deriving Repr, DecidableEq

def article7BlankLanguagePermitted (language : Article7BlankLanguage) : Bool :=
  language != .other

end QuebecLaw.CivilProcedure.HagueService
