namespace QuebecLaw.Persons

/-- Reputation and privacy are protected rights of every person. -/
def article35RightsProtected : Bool :=
  true

def article35PrivacyInvasionUnauthorized (privacyInvaded personConsented authorizedByLaw : Bool) :
    Bool :=
  privacyInvaded && !personConsented && !authorizedByLaw

inductive Article36PrivacyAct where
  | enterDwellingOrTakeSomethingThere
  | intentionallyInterceptOrUsePrivateCommunications
  | captureOrUseImageOrVoiceInPrivatePremises
  | observePrivateLife
  | useNameImageLikenessOrVoiceOtherThanForLegitimatePublicInformation
  | useCorrespondenceManuscriptsOrOtherPersonalDocuments
  | other
  deriving Repr, DecidableEq

/-- The list illustrates possible invasions; other acts may qualify. -/
def Article36PrivacyAct.isListedPossibleInvasion (act : Article36PrivacyAct) : Bool :=
  act != .other

structure Article37PersonalFileFacts where
  seriousLegitimateReasonForFile : Bool
  collectedOnlyInformationRelevantToStatedPurpose : Bool
  disclosedToThirdPersonOrUsedForInconsistentPurpose : Bool
  personConsentedOrLawAuthorizedSuchDisclosureOrUse : Bool
  otherwiseInvadedPrivacyOrInjuredReputation : Bool
  deriving Repr

def Article37PersonalFileFacts.complies (facts : Article37PersonalFileFacts) : Bool :=
  facts.seriousLegitimateReasonForFile && facts.collectedOnlyInformationRelevantToStatedPurpose &&
    (!facts.disclosedToThirdPersonOrUsedForInconsistentPurpose ||
      facts.personConsentedOrLawAuthorizedSuchDisclosureOrUse) &&
    !facts.otherwiseInvadedPrivacyOrInjuredReputation

inductive Article38FileAccessRight where
  | freeExamination
  | freeRectification
  | copyAtReasonableCost
  | informationAccessibleInIntelligibleTranscript
  deriving Repr, DecidableEq

def article38FileAccessRights (anotherKeepsFileToDecideAboutPersonOrInformThirdPerson
    lawProvidesOtherwise : Bool) : List Article38FileAccessRight :=
  if anotherKeepsFileToDecideAboutPersonOrInformThirdPerson && !lawProvidesOtherwise then
    [.freeExamination, .freeRectification, .copyAtReasonableCost,
      .informationAccessibleInIntelligibleTranscript]
  else []

def article39FileKeeperMayDenyAccess (seriousLegitimateReasonToDeny
    disclosureMaySeriouslyInjureThirdPerson : Bool) : Bool :=
  seriousLegitimateReasonToDeny || disclosureMaySeriouslyInjureThirdPerson

def article40FileInformationMayBeCorrected (inaccurate incomplete equivocal : Bool) : Bool :=
  inaccurate || incomplete || equivocal

def article40FileInformationMayBeDeleted (obsolete notJustifiedByFilePurpose : Bool) : Bool :=
  obsolete || notJustifiedByFilePurpose

def article40CommentsMayBeDeposited (commentsInWriting : Bool) : Bool :=
  commentsInWriting

inductive Article40NotificationEvent where
  | correction
  | contestedCorrectionRequest
  | other
  deriving Repr, DecidableEq

/-- Qualified recipients must be notified without delay. The six-month window is preclassified. -/
def Article40NotificationEvent.noticeDue (event : Article40NotificationEvent)
    (receivedInformationInPrecedingSixMonths qualifyingInformationProvider : Bool) :
    Bool :=
  event != .other && (receivedInformationInPrecedingSixMonths || qualifyingInformationProvider)

def article41CourtDeterminesFileRightsProcedure (applicationFiled lawDoesNotSetConditionsAndProcedure :
    Bool) : Bool :=
  applicationFiled && lawDoesNotSetConditionsAndProcedure

def article41CourtSettlesDifficulty (applicationFiled difficultyExercisingFileRights : Bool) :
    Bool :=
  applicationFiled && difficultyExercisingFileRights

def article42MaySetFuneralAndBodyDisposition (personOfFullAge
    writtenConsentOfParentalAuthorityHolderOrTutor : Bool) : Bool :=
  personOfFullAge || writtenConsentOfParentalAuthorityHolderOrTutor

inductive Article42FuneralWishesSource where
  | deceasedPersonsValidWishes
  | heirsOrSuccessors
  deriving Repr, DecidableEq

/-- In either case heirs or successors must act and expenses are charged to the succession. -/
def article42FuneralWishesSource (validWishesExpressedByDeceased : Bool) :
    Article42FuneralWishesSource :=
  if validWishesExpressedByDeceased then .deceasedPersonsValidWishes else .heirsOrSuccessors

inductive Article43WishesForm where
  | written
  | oralBeforeTwoWitnesses
  | other
  deriving Repr, DecidableEq

/-- The same listed forms apply to expression and revocation. -/
def Article43WishesForm.allowedForExpressionOrRevocation (form : Article43WishesForm) : Bool :=
  form != .other

def article43MayExpressDonationWishes (ageInCompletedYears : Nat)
    (medicalOrScientificPurpose parentalAuthorityHolderOrTutorConsented : Bool) : Bool :=
  medicalOrScientificPurpose && (decide (14 ≤ ageInCompletedYears) ||
    parentalAuthorityHolderOrTutorConsented)

def article43ExpressedWishesMustBeFollowed (wishesValidlyExpressed compellingReasonNotToFollow :
    Bool) : Bool :=
  wishesValidlyExpressed && !compellingReasonNotToFollow

structure Article44EmergencyAttestationFacts where
  twoPhysiciansAttestInWriting : Bool
  consentCannotBeObtainedInTime : Bool
  urgentOperation : Bool
  seriousHopeToSaveLifeOrAppreciablyImproveItsQuality : Bool
  deriving Repr

def Article44EmergencyAttestationFacts.waivesConsent (facts : Article44EmergencyAttestationFacts) :
    Bool :=
  facts.twoPhysiciansAttestInWriting && facts.consentCannotBeObtainedInTime &&
    facts.urgentOperation && facts.seriousHopeToSaveLifeOrAppreciablyImproveItsQuality

/-- Article 44 supplies a basis only where the deceased person's wishes are unknown or cannot be presumed. -/
def article44ConsentBasisMet (wishesUnknownOrCannotBePresumed
    qualifiedCareDecisionMakerConsented : Bool)
    (emergencyFacts : Article44EmergencyAttestationFacts) : Bool :=
  wishesUnknownOrCannotBePresumed &&
    (qualifiedCareDecisionMakerConsented || emergencyFacts.waivesConsent)

def article45DeathAttestationRequirementMet
    (deathAlreadyAttestedByTwoPhysiciansNeitherParticipatingInRemovalOrTransplantation :
      Bool) : Bool :=
  deathAlreadyAttestedByTwoPhysiciansNeitherParticipatingInRemovalOrTransplantation

def article46AutopsyAuthorized (lawProvidesForAutopsy deceasedPreviouslyConsented
    qualifiedCareDecisionMakerConsented : Bool) : Bool :=
  lawProvidesForAutopsy || deceasedPreviouslyConsented || qualifiedCareDecisionMakerConsented

/-- Subject to an applicable restriction of disclosure. -/
def article46AutopsyReportCopyEntitlement (requestedAutopsy consentedToAutopsy : Bool) : Bool :=
  requestedAutopsy || consentedToAutopsy

inductive Article47CourtAutopsyApplicant where
  | physician
  | otherInterestedPerson
  | other
  deriving Repr, DecidableEq

def Article47CourtAutopsyApplicant.courtMayOrderAutopsy
    (applicant : Article47CourtAutopsyApplicant) (circumstancesJustify : Bool) : Bool :=
  applicant != .other && circumstancesJustify

def Article47CourtAutopsyApplicant.courtMayRestrictPartialDisclosure
    (applicant : Article47CourtAutopsyApplicant) (courtOrderedAutopsy : Bool) : Bool :=
  applicant == .otherInterestedPerson && courtOrderedAutopsy

def article47CoronerMayOrderAutopsy (caseProvidedByLaw : Bool) : Bool :=
  caseProvidedByLaw

/-- Applies to embalming, burial, or cremation; timing runs from drawing up the attestation. -/
def article48ElapsedTimeRequirementMet (deathAttestationDrawnUp : Bool)
    (completeHoursSinceAttestation : Nat) : Bool :=
  deathAttestationDrawnUp && decide (6 ≤ completeHoursSinceAttestation)

end QuebecLaw.Persons
