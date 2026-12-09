namespace QuebecLaw.Persons

inductive AdultAssistantApplicationChannel where
  | direct
  | throughAdvocateOrNotary (certifiedByProfessionalOrder : Bool)
  deriving Repr, DecidableEq

def article297_19FilingRequirementsMet (filedWithPublicCurator filedJointlyByAdultAndProposedAssistants :
    Bool) (channel : AdultAssistantApplicationChannel) : Bool :=
  filedWithPublicCurator && filedJointlyByAdultAndProposedAssistants &&
    match channel with
    | .direct => true
    | .throughAdvocateOrNotary certified => certified

def article297_20RequiredAccompanimentProvided (summaryDescriptionOfAdultPatrimonyIncluded :
    Bool) : Bool :=
  summaryDescriptionOfAdultPatrimonyIncluded

structure AdultAssistantMeetingFacts where
  privateMeetingWithoutProposedAssistants : Bool
  adultUnderstandsScope : Bool
  adultCanExpressWishesAndPreferences : Bool
  meetingWithAdultAndProposedAssistants : Bool
  deriving Repr

/-- Either meeting may use a technological means. -/
def AdultAssistantMeetingFacts.article297_21RequirementsMet (facts : AdultAssistantMeetingFacts) :
    Bool :=
  facts.privateMeetingWithoutProposedAssistants && facts.adultUnderstandsScope &&
    facts.adultCanExpressWishesAndPreferences && facts.meetingWithAdultAndProposedAssistants

def article297_22VerificationPerformed (publicCuratorCheckedProposedAssistantsJudicialRecord :
    Bool) : Bool :=
  publicCuratorCheckedProposedAssistantsJudicialRecord

/-- Counts only eligible family or specially interested persons other than proposed assistants. -/
def article297_23NotificationRequirementsMet (eligibleRecipientsNotified : Nat)
    (simultaneouslyToldOfRightToObjectWithinThirtyDays sufficientEffortsMadeInVain : Bool) :
    Bool :=
  sufficientEffortsMadeInVain ||
    (decide (2 ≤ eligibleRecipientsNotified) && simultaneouslyToldOfRightToObjectWithinThirtyDays)

structure AdultAssistantProfessionalMinutesFacts where
  adultAndEveryProposedAssistantIdentified : Bool
  operationsAndSubmittedDocumentsDetailed : Bool
  testimonyRepresentationsAndObjectionsRecordedWhereApplicable : Bool
  applicationMinutesConclusionsAndSupportingDocumentsSentPromptlyToPublicCurator : Bool
  deriving Repr

def AdultAssistantProfessionalMinutesFacts.article297_24MeetsRequirements
    (facts : AdultAssistantProfessionalMinutesFacts) : Bool :=
  facts.adultAndEveryProposedAssistantIdentified && facts.operationsAndSubmittedDocumentsDetailed &&
    facts.testimonyRepresentationsAndObjectionsRecordedWhereApplicable &&
    facts.applicationMinutesConclusionsAndSupportingDocumentsSentPromptlyToPublicCurator

def article297_24ProfessionalConclusionsBindPublicCurator : Bool := false

structure AdultAssistantRecognitionFacts where
  seriousDoubtAdultUnderstandsScope : Bool
  seriousDoubtAdultCanExpressWishesAndPreferences : Bool
  seriousReasonToFearInjuryFromRecognition : Bool
  interestedPersonObjectsOnOneOfThoseGrounds : Bool
  proposedAssistantPreviouslyFailedAssistantObligations : Bool
  deriving Repr

inductive AdultAssistantRecognitionOutcome where
  | recognitionRequired
  | statutoryExceptionToRecognition
  | refusalDiscretionary
  deriving Repr, DecidableEq

def AdultAssistantRecognitionFacts.article297_25Outcome (facts : AdultAssistantRecognitionFacts) :
    AdultAssistantRecognitionOutcome :=
  if facts.seriousDoubtAdultUnderstandsScope || facts.seriousDoubtAdultCanExpressWishesAndPreferences ||
      facts.seriousReasonToFearInjuryFromRecognition ||
      facts.interestedPersonObjectsOnOneOfThoseGrounds then
    .statutoryExceptionToRecognition
  else if facts.proposedAssistantPreviouslyFailedAssistantObligations then .refusalDiscretionary
  else .recognitionRequired

/-- The Curator notifies both the adult and the proposed assistant. -/
def article297_25NoticeRequired (publicCuratorMadeDecision : Bool) : Bool :=
  publicCuratorMadeDecision

/-- Elapsed days are measured from notice of refusal. -/
def article297_25AdultMaySeekReview (recognitionRefused : Bool) (elapsedDays : Nat) : Bool :=
  recognitionRefused && decide (elapsedDays ≤ 30)

inductive AdultAssistantRecognitionEndEvent where
  | threeYearsExpired
  | adultRequestsEnd
  | assistantCeasedActing
  | tutorshipInstitutedForAdultOrAssistant
  | protectionMandateHomologatedForAdultOrAssistant
  | temporaryRepresentativeDesignatedForAssistant
  | other
  deriving Repr, DecidableEq

def article297_26NotificationToCuratorRequired : AdultAssistantRecognitionEndEvent → Bool
  | .assistantCeasedActing | .tutorshipInstitutedForAdultOrAssistant
  | .protectionMandateHomologatedForAdultOrAssistant
  | .temporaryRepresentativeDesignatedForAssistant => true
  | _ => false

def article297_26RecognitionEnds (event : AdultAssistantRecognitionEndEvent)
    (publicCuratorInformed : Bool) : Bool :=
  match event with
  | .threeYearsExpired | .adultRequestsEnd => true
  | .other => false
  | _ => publicCuratorInformed

/-- Applies when the Curator is informed of a notification event under article 297.26. -/
def article297_26DeleteEntryAndInformAdultAndAssistant
    (event : AdultAssistantRecognitionEndEvent) (publicCuratorInformed : Bool) : Bool :=
  article297_26NotificationToCuratorRequired event && publicCuratorInformed

def article297_27MayTerminate (seriousReasonToFearInjuryFromRecognition : Bool) : Bool :=
  seriousReasonToFearInjuryFromRecognition

/-- The Curator notifies both the adult and the assistant. -/
def article297_27NoticeRequired (publicCuratorDecidedToTerminate : Bool) : Bool :=
  publicCuratorDecidedToTerminate

/-- Elapsed days are measured from notice of termination. -/
def article297_27AdultMaySeekReview (publicCuratorTerminatedRecognition : Bool)
    (elapsedDays : Nat) : Bool :=
  publicCuratorTerminatedRecognition && decide (elapsedDays ≤ 30)

end QuebecLaw.Persons
