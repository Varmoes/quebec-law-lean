namespace QuebecLaw.CivilProcedure

inductive CivilRepresentationSubject where
  | minor
  | adult (unrepresentedByTutorOrMandatary courtConsidersIncapable : Bool)
  deriving Repr, DecidableEq

/-- Applies in either type of proceeding and also permits an order on the court's own initiative. -/
def article90CourtMayOrderRepresentation (courtConsidersNecessaryToSafeguardRightsAndInterests :
    Bool) (subject : CivilRepresentationSubject) : Bool :=
  courtConsidersNecessaryToSafeguardRightsAndInterests &&
    match subject with
    | .minor => true
    | .adult unrepresented incapable => unrepresented && incapable

def article91CommonInterestMandateMeetsRequirements
    (personsHaveCommonInterest mandateGivenToOneOfThem mentionedInOriginatingApplicationOrDefence :
      Bool) (numberOfPersons : Nat) : Bool :=
  decide (2 ≤ numberOfPersons) && personsHaveCommonInterest && mandateGivenToOneOfThem &&
    mentionedInOriginatingApplicationOrDefence

/-- Mandators are solidarily liable for legal costs. The English text expressly
includes solidarity with the mandatary. Death or a change of status of a mandator
does not invalidate the mandate. -/
def article91MayRevoke (courtAuthorizedRevocation : Bool) : Bool :=
  courtAuthorizedRevocation

/-- Remedy may operate retroactively at any stage, including appeal. -/
def article92RepresentationalIrregularityHasEffect
    (failureOfRepresentationAssistanceOrAuthorization remedied : Bool) : Bool :=
  failureOfRepresentationAssistanceOrAuthorization && !remedied

inductive CivilPartyNameDesignation where
  | actingPersonally (nameGiven : Bool)
  | actingInAnotherCapacity (nameAndCapacityGiven : Bool)
  | publicOfficeHolder (nameAndCapacityGiven officialTitleSufficientlyIdentifies : Bool)
  | legalPersonGeneralOrLimitedPartnership (constitutedOrIdentifyingNameAndJuridicalFormGiven : Bool)
  | syndicateOfCoOwners (generallyKnownNameGiven nameUnknown immovableAddressGiven : Bool)
  | associationOrOtherUnincorporatedGroup (generallyKnownNameGiven : Bool)
  deriving Repr

def article93DesignationSufficient : CivilPartyNameDesignation → Bool
  | .actingPersonally named | .actingInAnotherCapacity named
  | .legalPersonGeneralOrLimitedPartnership named
  | .associationOrOtherUnincorporatedGroup named => named
  | .publicOfficeHolder capacity title => capacity || title
  | .syndicateOfCoOwners knownName unknown address => knownName || (unknown && address)

def article94AlternativeDesignationSufficient
    (nameUnknownOrUncertain designationClearlyIdentifies
      applicationConcernsBillOfExchangeOrPrivateAct nameOrInitialsOnWritingUsed : Bool) :
    Bool :=
  (nameUnknownOrUncertain && designationClearlyIdentifies) ||
    (applicationConcernsBillOfExchangeOrPrivateAct && nameOrInitialsOnWritingUsed)

def article95LastKnownResidenceSufficient
    (domicileOrResidenceRequired unknown lastKnownResidenceStated : Bool) : Bool :=
  domicileOrResidenceRequired && unknown && lastKnownResidenceStated

/-- Applies to legal persons, partnerships, associations, other unincorporated groups and office holders. -/
def article95EstablishmentOrBusinessAddressSufficient
    (qualifyingParty establishmentOrProfessionalOrBusinessAddressStated : Bool) : Bool :=
  qualifyingParty && establishmentOrProfessionalOrBusinessAddressStated

inductive ProtectedDomicileElection where
  | lawyersFirm
  | courtOffice
  deriving Repr, DecidableEq

/-- Certificate must be filed with the court office and confirm seeking support from
a recognized organization for qualifying violence by another party or a witness. -/
def article95ProtectedDomicileElection (qualifyingCertificateFiled representedByLawyer : Bool) :
    Option ProtectedDomicileElection :=
  if !qualifyingCertificateFiled then none
  else if representedByLawyer then some .lawyersFirm
  else some .courtOffice

/-- Ordinary disclosure exception for the actual domiciliary address, not the certificate. -/
def article95MayCommunicateAddress (courtAuthorized seriousGroundsWarrantDisclosure : Bool) :
    Bool :=
  courtAuthorized && seriousGroundsWarrantDisclosure

def article95AddressAccompaniesJudgmentOrStatement
    (lawRequiresClerkNotificationToPublicRecipient requiredArticle444Statement : Bool) : Bool :=
  lawRequiresClerkNotificationToPublicRecipient || requiredArticle444Statement

inductive CivilPublicDefendant where
  | attorneyGeneralOfQuebec
  | concernedBodyOrPerson
  | otherwiseUnspecified
  deriving Repr, DecidableEq

def article96Defendant (rightsAndObligationsOfGovernment
    concernsPublicBodyOrOfficeHolderCalledToModifyActOrRegister : Bool) : CivilPublicDefendant :=
  if concernsPublicBodyOrOfficeHolderCalledToModifyActOrRegister then .concernedBodyOrPerson
  else if rightsAndObligationsOfGovernment then .attorneyGeneralOfQuebec
  else .otherwiseUnspecified

inductive CivilSuccessionDefendantRoute where
  | liquidator
  | collectivelyDesignatedHeirsLegateesAndSuccessors
  | collectivelyDesignatedHeirsAndParticularLegateesInImmovableAction
  deriving Repr, DecidableEq

def article97OrdinarySuccessionDefendant (liquidatorUnknownOrNotIdentifiableInTime : Bool) :
    CivilSuccessionDefendantRoute :=
  if liquidatorUnknownOrNotIdentifiableInTime then .collectivelyDesignatedHeirsLegateesAndSuccessors
  else .liquidator

def article97ForeignOpeningImmovableActionRoute (successionOpenedOutsideQuebec
    noArticle2998DeclarationRegistered immovableRealActionRelatesToSuccession : Bool) :
    Option CivilSuccessionDefendantRoute :=
  if successionOpenedOutsideQuebec && noArticle2998DeclarationRegistered &&
      immovableRealActionRelatesToSuccession then
    some .collectivelyDesignatedHeirsAndParticularLegateesInImmovableAction
  else none

def article98PropertyDescriptionRequirementsMet (pertainsToIdentifiedProperty clearlyDistinguished
    pertainsToImmovable civilCodePublicationDescriptionComplies : Bool) : Bool :=
  (!pertainsToIdentifiedProperty || clearlyDistinguished) &&
    (!pertainsToImmovable || civilCodePublicationDescriptionComplies)

structure CivilPleadingFormFacts where
  naturePurposeFactsAndReliefStated : Bool
  potentiallySurprisingMattersDisclosed : Bool
  statementsClearPreciseConciseLogicalAndConsecutivelyNumbered : Bool
  courtDistrictRecordNumberNamesAndDateSpecified : Bool
  technologyFormatRequirementApplies : Bool
  standardizedFormatUsed : Bool
  authorIdentifiedBySignatureOrLegalEquivalent : Bool
  deriving Repr

def CivilPleadingFormFacts.article99RequirementsMet (facts : CivilPleadingFormFacts) : Bool :=
  facts.naturePurposeFactsAndReliefStated && facts.potentiallySurprisingMattersDisclosed &&
    facts.statementsClearPreciseConciseLogicalAndConsecutivelyNumbered &&
    facts.courtDistrictRecordNumberNamesAndDateSpecified &&
    (!facts.technologyFormatRequirementApplies || facts.standardizedFormatUsed) &&
    facts.authorIdentifiedBySignatureOrLegalEquivalent

def article100OriginatingApplicationMeetsRequirements (inWriting filedWithCourtByApplicantOrApplicableLawyerOrNotary
    namesAndDomicilesOrResidencesSpecified applicableCapacitySpecified : Bool) : Bool :=
  inWriting && filedWithCourtByApplicantOrApplicableLawyerOrNotary &&
    namesAndDomicilesOrResidencesSpecified && applicableCapacitySpecified

inductive IncidentalCivilApplicationForm where
  | written (statesPresentationDateTimeAndPlace notifiedOtherPartiesAtLeastThreeDaysBefore : Bool)
  | oral (presentedToCourtAtHearingInOtherPartiesPresence : Bool)
  | noteLetterOrNotice (caseManagementOrJudgeRequiresOrJudgeAndPartiesAgree
      natureSubjectRecordNumberAndApplicableReliefStated : Bool)
  deriving Repr, DecidableEq

def article101FormRequirementsMet : IncidentalCivilApplicationForm → Bool
  | .written details notice => details && notice
  | .oral inPresence => inPresence
  | .noteLetterOrNotice qualifying details => qualifying && details

/-- The French text expressly requires writing and an oath for facts without
supporting proof in the file. The English text expressly specifies an affidavit. -/
def article101UnsupportedFactsRequirementsMet
    (allegesFactsUnsupportedInRecord applicationWritten allegingPersonSuppliedAffidavit : Bool) :
    Bool :=
  !allegesFactsUnsupportedInRecord || (applicationWritten && allegingPersonSuppliedAffidavit)

def article101ContestationFormAllowed (oral writtenAuthorizedByCourt : Bool) : Bool :=
  oral || writtenAuthorizedByCourt

/-- Any party may offer relevant proof at the hearing. -/
def article101RelevantEvidenceMayBeSubmitted (atHearing evidenceRelevant : Bool) : Bool :=
  atHearing && evidenceRelevant

inductive PleadingAllegationReply where
  | admits
  | denies (statesReasons : Bool)
  | statesLackOfKnowledge
  | silence
  deriving Repr, DecidableEq

def article102ReplyMeetsRequirements (knowsAllegationTrue : Bool) : PleadingAllegationReply → Bool
  | .admits => true
  | .denies statesReasons => !knowsAllegationTrue && statesReasons
  | .statesLackOfKnowledge => !knowsAllegationTrue
  | .silence => false

/-- An alleged fact may be invoked by reference to the paragraph containing it. -/
def article102SilenceIsAdmission : Bool := false

/-- Applies to a lawyer, notary or bailiff in the professional's pleading. -/
def article103ProfessionalIdentificationComplete (qualifyingNameUsed professionalAddressStated
    officeContactNameAndContactInformationGiven : Bool) : Bool :=
  qualifyingNameUsed && professionalAddressStated && officeContactNameAndContactInformationGiven

end QuebecLaw.CivilProcedure
