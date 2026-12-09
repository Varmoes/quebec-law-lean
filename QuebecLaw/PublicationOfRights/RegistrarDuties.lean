namespace QuebecLaw.PublicationOfRights

def article3007ReceiptMemorialCompliant
    (remittedToPresenter exactPresentationTimestampStated applicationIdentified : Bool) : Bool :=
  remittedToPresenter && exactPresentationTimestampStated && applicationIdentified

def article3007MovableRegisterEntryDutiesMet
    (requiredEntriesMadeDayByDay presentationOrderFollowed allPossibleDiligence : Bool) : Bool :=
  requiredEntriesMadeDayByDay && presentationOrderFollowed && allPossibleDiligence

def article3008ApplicationChecksMet
    (prescribedParticulars legalAndRegulatoryRequirements requiredAccompanyingDocuments : Bool) :
    Bool :=
  prescribedParticulars && legalAndRegulatoryRequirements && requiredAccompanyingDocuments

inductive Article3009Certification where
  | landApplicationByAdvocateOrNotary
  | boundaryMarkingMinutesByLandSurveyor
  | identityCertifiedUnderArticle2990
  | otherRegistrationApplication
  deriving Repr, DecidableEq

inductive Article3009IdentityEffect where
  | heldVerified
  | presumedAccurate
  deriving Repr, DecidableEq

def article3009IdentityEffect : Article3009Certification → Article3009IdentityEffect
  | .landApplicationByAdvocateOrNotary | .boundaryMarkingMinutesByLandSurveyor |
    .identityCertifiedUnderArticle2990 => .heldVerified
  | .otherRegistrationApplication => .presumedAccurate

/-- Certification under article 2990 specifically verifies identity.
Capacity for other applications is held verified under the separate default rule. -/
def article3009CertificationVerifiesCapacity : Article3009Certification → Bool
  | .landApplicationByAdvocateOrNotary | .boundaryMarkingMinutesByLandSurveyor => true
  | .identityCertifiedUnderArticle2990 | .otherRegistrationApplication => false

/-- Within the application classes covered by this article, capacity is held
verified either through certification or under the default rule. -/
def article3009CapacityHeldVerified (_classification : Article3009Certification) : Bool :=
  true

def article3009SummaryHeldAccurate : Article3009Certification → Bool
  | .landApplicationByAdvocateOrNotary => true
  | .boundaryMarkingMinutesByLandSurveyor | .identityCertifiedUnderArticle2990 |
    .otherRegistrationApplication => false

/-- Refusal also requires notice to the applicant of the grounds. -/
def article3010MustRefuseRegistrationAndExplain
    (inadmissible containsInaccuraciesOrIrregularities : Bool) : Bool :=
  inadmissible || containsInaccuraciesOrIrregularities

inductive Article3010_1RedactionItem where
  | nameOrParticularProtectedByPublicationRequirements
  | personName
  | physicalOrPsychologicalImpairmentParticular
  | other
  deriving Repr, DecidableEq

def article3010_1RedactionRequired
    (inLandApplicationOrAccompanyingDocuments writtenRequestByNamedPersonOrSuccessor : Bool)
    (item : Article3010_1RedactionItem) : Bool :=
  inLandApplicationOrAccompanyingDocuments && writtenRequestByNamedPersonOrSuccessor &&
    match item with
    | .personName | .physicalOrPsychologicalImpairmentParticular => true
    | .nameOrParticularProtectedByPublicationRequirements | .other => false

def article3011CertifiedEntryStatementRequired (registrarMadeEntry : Bool) : Bool :=
  registrarMadeEntry

def article3011DuplicateAppendedToApplicationRequired (madeLandRegisterEntry : Bool) : Bool :=
  madeLandRegisterEntry

inductive Article3012Receipt (Timestamp : Type) where
  | individual (receivedAtProperOffice : Timestamp)
  | bulk (lastReceivedAtProperOffice : Timestamp)
  | movableRegistrySameDeliveryOrBearer (commonReceipt : Timestamp)
  | outsidePresentationHoursOrOfficeClosed (activitiesResume : Timestamp)
  deriving Repr

def article3012PresentationTime : Article3012Receipt Timestamp → Timestamp
  | .individual received | .bulk received |
    .movableRegistrySameDeliveryOrBearer received | .outsidePresentationHoursOrOfficeClosed received =>
    received

def article3012HasDeemedSimultaneousPresentation : Article3012Receipt Timestamp → Bool
  | .bulk _ | .movableRegistrySameDeliveryOrBearer _ => true
  | .individual _ | .outsidePresentationHoursOrOfficeClosed _ => false

inductive Article3014Transaction where
  | subrogationOfClaim
  | assignmentOfClaim
  | transmissionOfClaim
  | priorNoticeOfHypothecaryExercise
  | renewalOfPublication
  deriving Repr, DecidableEq

inductive Article3014NumberCheck where
  | noRegistrationNumber
  | verifiedAccurate
  | verifiedInaccurate
  deriving Repr, DecidableEq

def article3014VerificationRequired (_transaction : Article3014Transaction)
    (titleRegistrationNumberExists : Bool) : Bool :=
  titleRegistrationNumberExists

def article3014MustRefuseOnNumberGround
    (_transaction : Article3014Transaction) (check : Article3014NumberCheck) : Bool :=
  check == .verifiedInaccurate

def article3014LandMentionWithNumberRequired (successfulLandRegistration : Bool)
    (transaction : Article3014Transaction) : Bool :=
  successfulLandRegistration && transaction != .priorNoticeOfHypothecaryExercise

def article3014_1LandMentionWithNumberRequired
    (registeredInLandRegisterHypothecOnClaimSecuredByImmovableHypothec : Bool) : Bool :=
  registeredInLandRegisterHypothecOnClaimSecuredByImmovableHypothec

inductive Article3015NameChangeNotice where
  | movableRegistry (proofDocumentCopyAccompanies : Bool)
  | landRegister (refersToProofDocument statesDate identifiesImmovable
      professionallyCertifiedOrSignedNotarialNotice : Bool)
  deriving Repr, DecidableEq

/-- A qualifying notice requires an entry linking the old and new names
and indicating the registration number of the published right. -/
def article3015NameChangeEntryRequired
    (changeConcernsHolderOrGrantorOfPublishedRight refersToRightsRegistrationNumber : Bool)
    (notice : Article3015NameChangeNotice) : Bool :=
  changeConcernsHolderOrGrantorOfPublishedRight && refersToRightsRegistrationNumber &&
    match notice with
    | .movableRegistry copyAccompanies => copyAccompanies
    | .landRegister refers statesDate identifies certified =>
      refers && statesDate && identifies && certified

def article3016RegistrarMustCorrectOrComplete (qualifyingErrorOrOmissionIdentified : Bool) : Bool :=
  qualifyingErrorOrOmissionIdentified

def article3016InterestedPersonMayRequestCorrection
    (interestedPerson noticedQualifyingErrorOrOmission : Bool) : Bool :=
  interestedPerson && noticedQualifyingErrorOrOmission

def article3016ApplicantMustRequestCorrection
    (applicantNoticedQualifyingErrorOrOmission : Bool) : Bool :=
  applicantNoticedQualifyingErrorOrOmission

def article3016CorrectionTimestampRequired (correctionEntryOrMentionMade : Bool) : Bool :=
  correctionEntryOrMentionMade

inductive Article3017NotifiableEvent where
  | priorNoticeOfHypothecaryExercise
  | priorNoticeOfSaleForUnpaidPropertyTaxes
  | noticeToAbandonTakingInPayment
  | immovableAdjudicatedForUnpaidTaxes
  | immovableUnderSeizure
  deriving Repr, DecidableEq

def article3017NoticeToRegisteredAddressRequired
    (event : Option Article3017NotifiableEvent) (publishedRightAndAddressRegistered : Bool) :
    Bool :=
  event.isSome && publishedRightAndAddressRegistered

def article3017NoticeToAttorneyGeneralRequired
    (event : Option Article3017NotifiableEvent) (propertyHypothecatedOrStatePriorClaimPublished :
      Bool) : Bool :=
  event.isSome && propertyHypothecatedOrStatePriorClaimPublished

/-- Applies respectively to La Financière agricole du Québec and the Société
d'habitation du Québec when an immovable hypothec is published in their favour. -/
def article3017NoticeToPublicAgencyRequired (event : Option Article3017NotifiableEvent)
    (immovableHypothecPublishedInAgencysFavour : Bool) : Bool :=
  event.isSome && immovableHypothecPublishedInAgencysFavour

/-- Applies when a sale's place and date are relevant to the qualifying notice. -/
def article3017SaleParticularsRequired (noticeRequired salePlaceAndDateApplicable : Bool) :
    Bool :=
  noticeRequired && salePlaceAndDateApplicable

def article3017DeemedNotified
    (registrationOfAddressRequested requiredInformationProvedTransmittedToThatAddress : Bool) :
    Bool :=
  registrationOfAddressRequested && requiredInformationProvedTransmittedToThatAddress

inductive Article3018RegistryUse where
  | lawfulPublication
  | prescribedRegulatoryPurpose
  | furnishProhibitedList
  | other
  deriving Repr, DecidableEq

def article3018RegistryUsePermitted : Article3018RegistryUse → Bool
  | .lawfulPublication | .prescribedRegulatoryPurpose => true
  | .furnishProhibitedList | .other => false

inductive Article3018LandNameSearch where
  | noticeOfAddress
  | indexOfNames
  | unimmatriculatedImmovableResourceRightOrPublicNetwork
  | other
  deriving Repr, DecidableEq

def article3018LandNameSearchPermitted (search : Article3018LandNameSearch) : Bool :=
  search != .other

inductive Article3019Request where
  | certifiedStatementOfLandRightsOrCharges
  | certifiedStatementOfMovableRegistryRights
  | copyOfDocumentsKeptForPublication
  | certifiedStatementOfParticularEntry
  deriving Repr, DecidableEq

def article3019RequestedDocumentMustBeIssued (_request : Article3019Request) : Bool :=
  true

def article3019RegistryRightsStatementContentsMet
    (lastUpdateTimestampStated issuedByLandRegistrar refersToApplication : Bool) : Bool :=
  lastUpdateTimestampStated && (!issuedByLandRegistrar || refersToApplication)

def article3020RegistrarLiabilityExcluded
    (injuryResultedFromInformationBasedOnIdentityOrDescriptionError
      errorDueToRegistrarsActOrOmission : Bool) : Bool :=
  injuryResultedFromInformationBasedOnIdentityOrDescriptionError &&
    !errorDueToRegistrarsActOrOmission

structure Article3021RegistrySafeguards where
  keepsTransmittedDocumentsRequiredForPublication : Bool
  entriesEnsureInformationIntegrity : Bool
  entriesProtectedAgainstAlteration : Bool
  separateSafeCopiesForTechnologyBasedRegistersAndDocuments : Bool
  archivesIneffectiveMovableRegistryEntries : Bool
  deriving Repr

def Article3021RegistrySafeguards.requirementsMet (facts : Article3021RegistrySafeguards) : Bool :=
  facts.keepsTransmittedDocumentsRequiredForPublication &&
    facts.entriesEnsureInformationIntegrity && facts.entriesProtectedAgainstAlteration &&
    facts.separateSafeCopiesForTechnologyBasedRegistersAndDocuments &&
    facts.archivesIneffectiveMovableRegistryEntries

def article3021OutsideProductionException
    (judicialProceedingInImprobationOrContestingDocumentAuthenticity : Bool) : Bool :=
  judicialProceedingInImprobationOrContestingDocumentAuthenticity

/-- Registrars may not correct or amend the cadastral plan themselves. -/
def article3021MustReportCadastralDefectToMinister (listedCadastralErrorOrOmission : Bool) : Bool :=
  listedCadastralErrorOrOmission

def article3021_1LandPaperRecordMustBeArchived (landRegisterOrDocumentInPaperForm : Bool) :
    Bool :=
  landRegisterOrDocumentInPaperForm

inductive Article3022AddressApplicant where
  | priorOrHypothecaryCreditorOrSuccessor
  | realRightHolder
  | qualifiedSpouseOrFamilyResidenceDeclarationBeneficiary
  | otherInterestedPerson
  deriving Repr, DecidableEq

/-- No certification is required. The manner prescribed by regulation still applies. -/
def article3022MayRegisterAddress (_applicant : Article3022AddressApplicant)
    (rightPublishedInLandIndexOfNames : Bool) : Bool :=
  !rightPublishedInLandIndexOfNames

inductive Article3022AddressRegistration where
  | landRegister (yearsElapsedSinceEffectiveRegistrationOrRenewal : Nat)
  | movableRegistry (relatedRightsPublicationSubsists : Bool)
  deriving Repr, DecidableEq

/-- The land period uses completed years since effective registration or renewal. -/
def article3022AddressRegistrationValid : Article3022AddressRegistration → Bool
  | .landRegister yearsElapsed => decide (yearsElapsed < 30)
  | .movableRegistry subsists => subsists

inductive Article3023AddressNoticePurpose where
  | changeAddress
  | changeName
  | changeReferenceToAddressRegistrationNumber
  | enterOmittedReferenceToAddressRegistrationNumber
  deriving Repr, DecidableEq

def article3023MayRequestByNotice (beneficiaryOfRegisteredAddress : Bool)
    (_purpose : Article3023AddressNoticePurpose) : Bool :=
  beneficiaryOfRegisteredAddress

/-- Applies to applications under the registrar-duties chapter. -/
def article3023_1ImmovableDesignationRequirementMet
    (noticeChangingRegisteredAddressOrName cadastralLotNumberGiven
      seriallyNumberedLandFileNumberGiven : Bool) : Bool :=
  noticeChangingRegisteredAddressOrName || cadastralLotNumberGiven ||
    seriallyNumberedLandFileNumberGiven

end QuebecLaw.PublicationOfRights
