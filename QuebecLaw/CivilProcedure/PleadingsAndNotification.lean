namespace QuebecLaw.CivilProcedure

def article104MinisterialModelsPublished (postedOnJusticeMinistryWebsite : Bool) : Bool :=
  postedOnJusticeMinistryWebsite

structure Article105OathDetails where
  dateAndPlaceStated : Bool
  swearersNameAndAddressStated : Bool
  receiversNameAndCapacityStated : Bool
  deriving Repr

def article105OathCompliant (personCanAttestTruth : Bool) (details : Article105OathDetails) : Bool :=
  personCanAttestTruth && details.dateAndPlaceStated && details.swearersNameAndAddressStated &&
    details.receiversNameAndCapacityStated

def article105ExaminationAvailable (actualOrLegallyDeemedOath
    factsWithinAttestationOrAffidavit : Bool) : Bool :=
  actualOrLegallyDeemedOath && factsWithinAttestationOrAffidavit

def article105RejectedForRefusal (examinationAvailable refusal validCause : Bool) : Bool :=
  examinationAvailable && refusal && !validCause

def article106SwornStatementCompliant (factsAndEvidenceClearlySetOut relevant
    declarantCanAttestTruth : Bool) : Bool :=
  factsAndEvidenceClearlySetOut && relevant && declarantCanAttestTruth

def article106ReferenceIdentifiesSwornFacts (referenceIdentifiesPleadingParagraphs : Bool) : Bool :=
  referenceIdentifiesPleadingParagraphs

def article106PotentialAbuse (repeatsWordingOfPleadings : Bool) : Bool :=
  repeatsWordingOfPleadings

inductive Article106Proceeding where
  | interlocutoryInjunction
  | seizureBeforeJudgment
  | judicialReview
  | other
  deriving Repr, DecidableEq

def article106SwornEvidenceRequired (proceeding : Article106Proceeding) : Bool :=
  proceeding != .other

def article106SwornEvidencePermitted (proceeding : Article106Proceeding) (oralDefence : Bool) :
    Bool :=
  oralDefence || article106SwornEvidenceRequired proceeding

/-- An affidavit requirement does not by itself preclude testimony. -/
def article106TestimonyBarredBySwornStatementRequirement : Bool :=
  false

def article107OriginatingFilingSequence (filedAtCourtOfficeBeforeNotification : Bool) : Bool :=
  filedAtCourtOfficeBeforeNotification

def article107ClerkProcessingCompliant (recordedInRegisters caseOpenedAndNumberAssigned
    numberOnNotificationDocument : Bool) : Bool :=
  recordedInRegisters && caseOpenedAndNumberAssigned && numberOnNotificationDocument

def article107OtherPleadingFilingCompliant (proofOfNotificationFiled
    otherRequiredDocumentsFiled : Bool) : Bool :=
  proofOfNotificationFiled && otherRequiredDocumentsFiled

def article107HearingPleadingTimely (daysBeforePresentation : Nat)
    (urgencyNotedByCourt : Bool) : Bool :=
  decide (2 ≤ daysBeforePresentation) || urgencyNotedByCourt

def article107OriginatingApplicationMayBeSetDown (plaintiffFiledProofOfNotification : Bool) : Bool :=
  plaintiffFiledProofOfNotification

def article107OriginatingApplicationExpired (threeMonthPeriodElapsed notifiedWithinThreeMonths : Bool) :
    Bool :=
  threeMonthPeriodElapsed && !notifiedWithinThreeMonths

inductive Article107FilingTime where
  | actualTime
  | nextOpening
  | attestedUrgentTime
  | outsideHoursUnresolved
  deriving Repr, DecidableEq

def article107FilingTime (technological outsideOfficeHours
    urgentFilingAttestedByClerk : Bool) : Article107FilingTime :=
  if !outsideOfficeHours then .actualTime
  else if urgentFilingAttestedByClerk then .attestedUrgentTime
  else if technological then .nextOpening else .outsideHoursUnresolved

def article107CostsCondition (costsPrescribed paidAtFiling clerkDeterminedAmountAfterFiling
    paidWithinTwoDaysOfNotice : Bool) : Bool :=
  !costsPrescribed || paidAtFiling ||
    (clerkDeterminedAmountAfterFiling && paidWithinTwoDaysOfNotice)

def article108ConfidentialFilingCompliant (containsGenerallyConfidentialIdentifiers
    filedInProtectiveForm : Bool) : Bool :=
  !containsGenerallyConfidentialIdentifiers || filedInProtectiveForm

def article108ProtectedRecord (reviewableOrReassessableOrNonContentious
    recordOfProtectedStatutoryKind : Bool) : Bool :=
  reviewableOrReassessableOrNonContentious && recordOfProtectedStatutoryKind

def article108ExhibitRemovalPermitted (protectedRecord proceedingEnded allPartiesConsent : Bool) :
    Bool :=
  !protectedRecord && (proceedingEnded || allPartiesConsent)

def article108PartyMustRetrieve (protectedRecord proceedingEnded : Bool) : Bool :=
  !protectedRecord && proceedingEnded

def article108ClerkMayDestroy (protectedRecord exhibitUnretrieved
    yearFromFinalJudgmentOrTerminatingPleadingElapsed chiefJusticeOrJudgeStayedDestruction : Bool) :
    Bool :=
  !protectedRecord && exhibitUnretrieved && yearFromFinalJudgmentOrTerminatingPleadingElapsed &&
    !chiefJusticeOrJudgeStayedDestruction

def article108MayStayDestruction (chiefJusticeOrJudgeConsidersExhibitStillUseful : Bool) : Bool :=
  chiefJusticeOrJudgeConsidersExhibitStillUseful

def article109SeparateNotificationRequired (numberOfAddressees : Nat) : Bool :=
  decide (2 ≤ numberOfAddressees)

inductive Article110NotificationMethod where
  | bailiff
  | mail
  | delivery
  | technological
  | publicNotice
  | other
  deriving Repr, DecidableEq

def article110MethodMeetsOrdinaryRequirements (method : Article110NotificationMethod)
    (appropriateAndProvidesProof certificateUnder95Filed serviceRequiredByLaw : Bool) : Bool :=
  appropriateAndProvidesProof &&
    (!certificateUnder95Filed || method == .technological) &&
    (!serviceRequiredByLaw || method == .bailiff)

def article110ReceiptDeemsValid (acknowledgedOrAdmittedReceipt : Bool) : Bool :=
  acknowledgedOrAdmittedReceipt

def article111BailiffOrDeliveryTimeAllowed (holiday : Bool) (minutesSinceMidnight : Nat) : Bool :=
  !holiday && decide (420 ≤ minutesSinceMidnight ∧ minutesSinceMidnight ≤ 1260)

def article111ProfessionalNotificationTimeAllowed (saturday holiday consent : Bool)
    (minutesSinceMidnight : Nat) : Bool :=
  consent || (!saturday && !holiday &&
    decide (480 ≤ minutesSinceMidnight ∧ minutesSinceMidnight ≤ 1020))

def article111TechnologicalDeemedAtEightNextWorkingDay (saturday holiday : Bool)
    (minutesSinceMidnight : Nat) : Bool :=
  saturday || holiday || decide (1020 < minutesSinceMidnight)

inductive Article112District where
  | placeOfNotification
  | courtSeized
  | notifiersResidence
  | firstInstanceJudgment (servingNoticeOfAppeal : Bool)
  | other
  deriving Repr, DecidableEq

def article112DistrictAvailable : Article112District → Bool
  | .placeOfNotification | .courtSeized | .notifiersResidence => true
  | .firstInstanceJudgment appeal => appeal
  | .other => false

def article112AuthorizationConditions (circumstancesRequire informalRequestMade
    decidedByClerk personalIntegrityStatusOrCapacityMatter : Bool) : Bool :=
  circumstancesRequire && informalRequestMade &&
    (!decidedByClerk || !personalIntegrityStatusOrCapacityMatter)

def article112AuthorizationRecorded (methodOfProofDeterminedWhereApplicable
    decisionRecordedOnOrAttachedToPleading : Bool) : Bool :=
  methodOfProofDeterminedWhereApplicable && decisionRecordedOnOrAttachedToPleading

def article113AnyMeansAvailable (notifierAndCorrespondentEachLawyerNotaryOrBailiff : Bool) :
    Bool :=
  notifierAndCorrespondentEachLawyerNotaryOrBailiff

def article113SignatureProvesAuthenticity (qualifiedProfessionalExchange
    correspondentSigned : Bool) : Bool :=
  qualifiedProfessionalExchange && correspondentSigned

def article114InspectionRequired (anotherPartyRequestedInspection : Bool) : Bool :=
  anotherPartyRequestedInspection

def article114MayApplyForInspectionOrder (requested refusedOrNeglected : Bool) : Bool :=
  requested && refusedOrNeglected

inductive Article115Location where
  | publicPlaceOfWorship
  | judicialOrAdministrativeHearingRoom
  | assemblyOrCommitteeRoom (addresseeMemberOfNationalAssembly : Bool)
  | other
  deriving Repr, DecidableEq

def article115LocationBarApplies : Article115Location → Bool
  | .publicPlaceOfWorship | .judicialOrAdministrativeHearingRoom => true
  | .assemblyOrCommitteeRoom member => member
  | .other => false

def article115CourtOfficeAvailable (noKnownDomicileResidenceOrBusiness
    withoutApplicableLawyerOrNotaryRepresentation : Bool) : Bool :=
  noKnownDomicileResidenceOrBusiness && withoutApplicableLawyerOrNotaryRepresentation

inductive Article116BailiffDelivery where
  | personal
  | atDomicileOrResidenceWithApparentlyCapablePerson (personalDeliveryImpossible : Bool)
  | atAppropriatePlace (firstTwoMethodsImpossible confidentialityProtected : Bool)
  deriving Repr, DecidableEq

def article116DeliveryCompliant : Article116BailiffDelivery → Bool
  | .personal => true
  | .atDomicileOrResidenceWithApparentlyCapablePerson impossible => impossible
  | .atAppropriatePlace impossible confidential => impossible && confidential

def article116ServiceEndorsementCompliant (signedAndStamped dateAndTimeRecorded : Bool) : Bool :=
  signedAndStamped && dateAndTimeRecorded

def article116DeemedPersonallyServedAtRefusal (addresseeRefused refusalRecorded : Bool) : Bool :=
  addresseeRefused && refusalRecorded

def article116RefusalDispositionCompliant (documentLeftOnPremisesByAppropriateMeans : Bool) : Bool :=
  documentLeftOnPremisesByAppropriateMeans

inductive Article117ServiceRoute where
  | bailiff
  | designatedAdultResident (actsInBailiffsNameAndAuthority residesWithin75Km : Bool)
  | bestOtherMethod (deliveredToAddresseeAgainstReceipt : Bool)
  deriving Repr, DecidableEq

def article117ServiceRoutePermitted (placeInQuebec noBailiffFirmWithin75Km : Bool)
    (route : Article117ServiceRoute) : Bool :=
  placeInQuebec &&
    match route with
    | .bailiff => true
    | .designatedAdultResident acts resides => noBailiffFirmWithin75Km && acts && resides
    | .bestOtherMethod receipt => noBailiffFirmWithin75Km && receipt

def article117RequiredServiceLegalCostsAllowed (chargeableUnderBailiffRegulation : Bool) : Bool :=
  chargeableUnderBailiffRegulation

def article118MayServeDespiteOtherPermittedMethod : Bool :=
  true

def article118OptionalServiceExtraCostsChargeable (addresseeRenderedServiceNecessary
    courtAuthorizedService : Bool) : Bool :=
  addresseeRenderedServiceNecessary || courtAuthorizedService

structure Article119Certificate where
  drawnByBailiffUnderOathOfOffice : Bool
  recordNumberAndPartyNames : Bool
  documentNature : Bool
  placeDateAndTime : Bool
  recipientAndApplicableCapacityOrPlaceLeft : Bool
  applicableRefusalOrUnsuccessfulAttempt : Bool
  feesAndExpenses : Bool
  deriving Repr

def article119CertificateCompliant (certificate : Article119Certificate) : Bool :=
  certificate.drawnByBailiffUnderOathOfOffice && certificate.recordNumberAndPartyNames &&
    certificate.documentNature && certificate.placeDateAndTime &&
    certificate.recipientAndApplicableCapacityOrPlaceLeft &&
    certificate.applicableRefusalOrUnsuccessfulAttempt && certificate.feesAndExpenses

def article119MayCorrect (clericalError certificateAlreadyFiled : Bool) : Bool :=
  clericalError && !certificateAlreadyFiled

end QuebecLaw.CivilProcedure
