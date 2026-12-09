import QuebecLaw.CivilProcedure.PublicProceedingsTimeAndRepresentation

namespace QuebecLaw.CivilProcedure

inductive Article302NonContentiousGround where
  | approvalOrAuthorizationOfAct
  | authorizationOfPersonToAct
  | approvalOrHomologationOfDecisionOrAct
  | ascertainFactOrLegalSituationAndDetermineConsequences
  | otherApplicationRequiredByLaw
  deriving Repr, DecidableEq

def article302NonContentiousProcedureApplies
    (noDispute lawRequiresCourtControlOrNonContentiousProcedure : Bool)
    (_ground : Article302NonContentiousGround) : Bool :=
  noDispute && lawRequiresCourtControlOrNonContentiousProcedure

inductive Article303NonContentiousApplication where
  | qualifyingAuthorizationForCareOrAlienationOfBodyPart
  | declaratoryDeathProbateLettersOfVerificationOrEstateLiquidationOrPartition
  | alterationOfCivilStatusRegister
  | tutorshipEmancipationProtectionMandateOrTemporaryRepresentation
  | qualifyingAppointmentDesignationOrReplacement
  | childPlacementAdoptionOrAdopteeName
  | filiationOfChildBornOfSurrogacyProject
  | draftAgreementForSeparationDivorceOrCivilUnionDissolution
  | homologationOfDeFactoUnionTerminationAgreement
  | administrationOfUndividedPropertyTrustOrPropertyOfOthers
  | acquisitionOfImmovableByPrescription
  | registrationOrCorrectionReductionOrCancellationOfEntry
  | issueNotarialActOrReplaceOrReconstituteWriting
  | supportPaymentExemptionOrSuspension (applicableSupportActRequirementsMet : Bool)
  deriving Repr, DecidableEq

/-- Categories listed by article 303, subject to the non-contentious route
and the other applicable requirements. -/
def article303ListedCategoryEligible : Article303NonContentiousApplication → Bool
  | .supportPaymentExemptionOrSuspension eligible => eligible
  | _ => true

inductive Article304ProcedureRoute where
  | bookThreeSubjectToSpecialBookFiveRules
  | referralToCourtForBookTwoProcedure
  deriving Repr, DecidableEq

def article304ProcedureRoute (applicationContested : Bool) : Article304ProcedureRoute :=
  if applicationContested then .referralToCourtForBookTwoProcedure
  else .bookThreeSubjectToSpecialBookFiveRules

inductive Article304CourtCaseDirection where
  | instructionsForCaseProtocol
  | exemptionWithOtherConditions
  | immediateCaseManagementConferenceOrTrialDate
  deriving Repr, DecidableEq

/-- Selection among the directions accounts for case readiness and elapsed time. -/
def article304DirectionAvailableAfterContest (applicationContested : Bool)
    (_direction : Article304CourtCaseDirection) : Bool :=
  applicationContested

def article305ProtectedPersonStandardsMet
    (bestInterests respectedRights safeguardedAutonomy accountedForWishesAndPreferences : Bool) :
    Bool :=
  bestInterests && respectedRights && safeguardedAutonomy && accountedForWishesAndPreferences

def article306CourtPresentationNoticeCompliant
    (accompaniesApplication informsConcernedAndInterestedPersonsOfPlaceDateAndTime
      listsSupportingExhibits informsOfAvailabilitySubjectToConfidentiality : Bool) : Bool :=
  accompaniesApplication && informsConcernedAndInterestedPersonsOfPlaceDateAndTime &&
    listsSupportingExhibits && informsOfAvailabilitySubjectToConfidentiality

inductive Article307ProposedSaleMethod where
  | byAgreement
  | publicTender
  | invitationToTender
  | auction
  | other
  deriving Repr, DecidableEq

structure Article307SaleApplicationFacts where
  reasonsStated : Bool
  propertyDescribed : Bool
  proposedSaleMethod : Option Article307ProposedSaleMethod
  proposedSellerNamed : Bool
  expertAppraisalAttached : Bool
  applicableTutorshipCouncilOpinionAttached : Bool
  businessReasonablenessOfProposedReservePrice : Option Bool
  deriving Repr

/-- For sale of property of a minor, adult under tutorship, absentee, or
beneficiary whose property is administered by another. -/
def Article307SaleApplicationFacts.requirementsMet (facts : Article307SaleApplicationFacts) :
    Bool :=
  facts.reasonsStated && facts.propertyDescribed && facts.proposedSaleMethod.isSome &&
    facts.proposedSellerNamed && facts.expertAppraisalAttached &&
    facts.applicableTutorshipCouncilOpinionAttached &&
    facts.businessReasonablenessOfProposedReservePrice.getD true

/-- The alternative date is agreed by the applicant and person concerned
with the court office before the originally notified date. -/
def article308PresentationDate (notifiedDate : Date) (validlyAgreedAlternateDate : Option Date) :
    Date :=
  validlyAgreedAlternateDate.getD notifiedDate

/-- Computes the nominal inclusive boundaries from notification. Any
applicable holiday or other special adjustment is assessed independently. -/
def article308WithinNominalPresentationWindow
    (notification presentation : Std.Time.PlainDate) : Bool :=
  compare presentation (article83NominalLastDay notification (.wholeDays 10)) != .lt &&
    compare presentation (article83NominalLastDay notification (.calendarMonths 2)) != .gt

def article309CourtVerificationRequirementsMet
    (personConcernedServed interestedPersonsNotified requiredOpinionsAndReportsFiled : Bool) :
    Bool :=
  personConcernedServed && interestedPersonsNotified && requiredOpinionsAndReportsFiled

inductive Article309CourtMeasure where
  | notifyPersonCourtConsidersInterested
  | callFamilyConnectionsOrFriendsMeeting
  | requestTutorshipCouncilOpinion
  | requireNecessaryComplementaryOpinionsReportsOrExpertise
  | appointIndependentAppraiser (reasonExistingAppraisalDoesNotReflectValue : Bool)
  | authorizeInterestedPersonToProduceSupportingEvidence
  | otherAppropriateCaseManagement
  deriving Repr, DecidableEq

def article309MeasureAvailable : Article309CourtMeasure → Bool
  | .appointIndependentAppraiser reason => reason
  | _ => true

inductive Article309ProofMethod where
  | affidavit
  | testimony
  | documents
  | realEvidence
  deriving Repr, DecidableEq

def article309ProofMayBeMade (applicantConcernedOrInterestedPerson relevantFact : Bool)
    (_method : Article309ProofMethod) : Bool :=
  applicantConcernedOrInterestedPerson && relevantFact

def article310CourtMayInviteInformalRepresentations
    (personPresentAndInterested submissionsMayAssistDecision : Bool) : Bool :=
  personPresentAndInterested && submissionsMayAssistDecision

def article310CourtMustPostponeForContentiousProcedure
    (representationsCouldActuallyContestMerits personIntendsToContest : Bool) : Bool :=
  representationsCouldActuallyContestMerits && personIntendsToContest

inductive Article311RepresentationParticipant where
  | invitedToMakeRepresentationsOrParticipateInDeliberations
  | summonedToFamilyConnectionsOrFriendsMeeting
  | other
  deriving Repr, DecidableEq

def article311ParticipationAloneDoesNotMakeWitness
    (participant : Article311RepresentationParticipant) : Bool :=
  participant != .other

inductive Article311CompensationPayer where
  | applicant
  | personConcerned
  deriving Repr, DecidableEq

/-- The court may set witness-equivalent transport, meal and lodging costs
for eligible participants. Those called to the designated assembly are excluded. -/
def article311CourtMayOrderWitnessEquivalentCosts
    (participant : Article311RepresentationParticipant) (courtConsidersAppropriate : Bool)
    (_payer : Article311CompensationPayer) : Bool :=
  participant == .invitedToMakeRepresentationsOrParticipateInDeliberations &&
    courtConsidersAppropriate

inductive Article312NotarialApplication where
  | minorTutorship (suppletive : Bool)
  | adultTutorship
  | tutorshipCouncil
  | protectionMandate
  | probateOrLettersOfVerification (willDepositedWithNotaryOrFirmMember : Bool)
  | other
  deriving Repr, DecidableEq

def article312MayPresentToNotary : Article312NotarialApplication → Bool
  | .minorTutorship suppletive => !suppletive
  | .adultTutorship | .tutorshipCouncil | .protectionMandate => true
  | .probateOrLettersOfVerification deposited => !deposited
  | .other => false

def article312NotaryMayDecideAncillaryMatter
    (ancillaryMatter requiresSpecialCourtAuthorization : Bool) : Bool :=
  ancillaryMatter && !requiresSpecialCourtAuthorization

structure Article313NotarialIntakeFacts where
  personConcernedServed : Bool
  closelyConnectedInterestedPersonsNotified : Bool
  identifiesDateTimeAndPlaceOfInitialOperations : Bool
  identifiesSubjectAndRightsIncludingRepresentationsAndOpposition : Bool
  deriving Repr

def Article313NotarialIntakeFacts.requirementsMet (facts : Article313NotarialIntakeFacts) :
    Bool :=
  facts.personConcernedServed && facts.closelyConnectedInterestedPersonsNotified &&
    facts.identifiesDateTimeAndPlaceOfInitialOperations &&
    facts.identifiesSubjectAndRightsIncludingRepresentationsAndOpposition

def article313FamilyMeetingRequired
    (civilCodeRequiresMeetingOrInstitutionOfMinorOrAdultTutorship : Bool) : Bool :=
  civilCodeRequiresMeetingOrInstitutionOfMinorOrAdultTutorship

def article313ConferenceMayBeCalled
    (requestFromPersonConcernedOrPersonNotifiedOfApplication : Bool) : Bool :=
  requestFromPersonConcernedOrPersonNotifiedOfApplication

def article313ConferenceInvitationsComplete
    (conferenceCalled concernedPersonAndAllPersonsNotifiedOfApplicationInvited : Bool) :
    Bool :=
  !conferenceCalled || concernedPersonAndAllPersonsNotifiedOfApplicationInvited

def article313PublicNoticeFilingRequirementsMet (applicationAndNoticeCopiesFiled
    requiredMeetingOrConferenceNoticeFiled : Bool) : Bool :=
  applicationAndNoticeCopiesFiled && requiredMeetingOrConferenceNoticeFiled

def article313ClerkMustInformNotaryWithoutDelay (receivedRepresentationsOrOpposition : Bool) :
    Bool :=
  receivedRepresentationsOrOpposition

inductive Article314RepresentationsRoute where
  | meetingOrConferenceHeld (personsInformedAndHeard evidenceExaminedWithPersons : Bool)
  | meetingOrConferenceNotRequired (representationsReceivedOtherwiseAndMinuted : Bool)
  deriving Repr, DecidableEq

/-- Proof examined at a meeting or conference can include later relevant facts. -/
def article314RepresentationsRequirementsMet : Article314RepresentationsRoute → Bool
  | .meetingOrConferenceHeld informedAndHeard examined => informedAndHeard && examined
  | .meetingOrConferenceNotRequired receivedAndMinuted => receivedAndMinuted

def article315NotaryMayDetermineConclusionsOnIncapacity
    (applicationForInstitutionOrReviewOfAdultTutorshipOrMandateHomologation
      incapacityVerified assessmentReportsRequiredByCivilCodeInHand examinationTranscriptInHand :
      Bool) : Bool :=
  applicationForInstitutionOrReviewOfAdultTutorshipOrMandateHomologation &&
    incapacityVerified && assessmentReportsRequiredByCivilCodeInHand && examinationTranscriptInHand

def article315MeetingDisclosureRequirementsMet
    (reportsAndExaminationSummarized relevantExhibitsDisclosed : Bool) : Bool :=
  reportsAndExaminationSummarized && relevantExhibitsDisclosed

inductive Article315Document where
  | witnessedProtectionMandate
  | holographWill
  | witnessedWill
  deriving Repr, DecidableEq

def article315DocumentVerificationRequirementsMet (_document : Article315Document)
    (existenceConfirmed validityDetermined : Bool) : Bool :=
  existenceConfirmed && validityDetermined

def article316NotaryMustInformInterestedPersons
    (incapableAdultNeedsRepresentationOrTrustedAssistance : Bool) : Bool :=
  incapableAdultNeedsRepresentationOrTrustedAssistance

def article316NotaryMayContinueInAssistanceCase
    (assistanceCase interestedPersonsInformed noneOfThemOpposed : Bool) : Bool :=
  assistanceCase && interestedPersonsInformed && noneOfThemOpposed

def article317NotaryMustWithdraw
    (actualContestOnMerits intendsToContestAsVerifiedByNotary : Bool) : Bool :=
  actualContestOnMerits && intendsToContestAsVerifiedByNotary

def article317TransferRequirementsMet
    (interestedPersonsInformed minutesPreparedWithoutDelay
      proceedingsTransferredToCompetentCourtByFilingMinutes
      probateAndOriginalInNotarysPossession originalAttached : Bool) : Bool :=
  interestedPersonsInformed && minutesPreparedWithoutDelay &&
    proceedingsTransferredToCompetentCourtByFilingMinutes &&
    (!probateAndOriginalInNotarysPossession || originalAttached)

def article317CourtMayAssignEvidenceCollection (courtConsidersExpedient : Bool) : Bool :=
  courtConsidersExpedient

def article317CourtRefersBackToNotary (contestantDiscontinuedJudicialApplication : Bool) : Bool :=
  contestantDiscontinuedJudicialApplication

structure Article318NotarialMinutesFacts where
  formMeetsApplicableRequirements : Bool
  applicantPersonConcernedAndNotifiedPersonsIdentified : Bool
  applicableAttendeesAndPersonsMakingRepresentationsIdentified : Bool
  foundationalFactsDetailedOperationsAndEvidenceStated : Bool
  applicableTestimonyAndDeliberationsRecorded : Bool
  promptlyFiledWithCompetentCourtAndSupportingDocuments : Bool
  deriving Repr

def Article318NotarialMinutesFacts.requirementsMet (facts : Article318NotarialMinutesFacts) :
    Bool :=
  facts.formMeetsApplicableRequirements &&
    facts.applicantPersonConcernedAndNotifiedPersonsIdentified &&
    facts.applicableAttendeesAndPersonsMakingRepresentationsIdentified &&
    facts.foundationalFactsDetailedOperationsAndEvidenceStated &&
    facts.applicableTestimonyAndDeliberationsRecorded &&
    facts.promptlyFiledWithCompetentCourtAndSupportingDocuments

def article319FilingOnlySecuresPublicNotice (probateOrLettersOfVerification : Bool) : Bool :=
  probateOrLettersOfVerification

def article319NotaryMustInformInterestedPersonsOfFiling
    (filedMinutesInProbateOrLettersOfVerification : Bool) : Bool :=
  filedMinutesInProbateOrLettersOfVerification

inductive Article320NotarialMinutesRecipient where
  | minorConcerned (ageInCompletedYears : Nat)
  | adultConcerned
  | tutor
  | mandatary
  | applicant
  | spouseOfPersonConcerned
  | publicCurator
  | otherPersonNotifiedOfApplication
  deriving Repr, DecidableEq

/-- For applicable tutorship and protection mandate matters, the recipients
are also informed of their right to oppose. -/
def article320MinutesNotificationRequired : Article320NotarialMinutesRecipient → Bool
  | .minorConcerned age => decide (14 ≤ age)
  | _ => true

def article320OppositionWithinTenDaysBeforePlannedFiling (daysBeforePlannedFiling : Nat) :
    Bool :=
  decide (1 ≤ daysBeforePlannedFiling ∧ daysBeforePlannedFiling ≤ 10)

inductive Article320FiledMinutesKind where
  | tutorOrTutorshipCouncilForMinor
  | otherMatterSubjectToCourtReviewUnderArticle320
  deriving Repr, DecidableEq

inductive Article320FiledMinutesEffect where
  | appointmentEffectiveAndClerkSendsAttestation
  | courtMayGrantAmendOrRejectConclusions
  | noUnopposedFilingEffectEstablished
  deriving Repr, DecidableEq

def article320FiledMinutesEffect (minutesFiled oppositionReceived : Bool)
    (kind : Article320FiledMinutesKind) : Article320FiledMinutesEffect :=
  if !minutesFiled || oppositionReceived then .noUnopposedFilingEffectEstablished
  else
    match kind with
    | .tutorOrTutorshipCouncilForMinor => .appointmentEffectiveAndClerkSendsAttestation
    | .otherMatterSubjectToCourtReviewUnderArticle320 => .courtMayGrantAmendOrRejectConclusions

inductive Article320AppointmentAttestationRecipient where
  | tutor
  | minor
  | tutorshipCouncilMember
  | publicCurator
  deriving Repr, DecidableEq

def article320AppointmentAttestationToBeSentWithoutDelay
    (appointmentEffectiveOnUnopposedFiling : Bool)
    (_recipient : Article320AppointmentAttestationRecipient) : Bool :=
  appointmentEffectiveOnUnopposedFiling

def article320ClerkMustSendJudgmentWithoutDelay
    (courtJudgmentIssued recipientWasNotifiedOfMinutes : Bool) : Bool :=
  courtJudgmentIssued && recipientWasNotifiedOfMinutes

end QuebecLaw.CivilProcedure
