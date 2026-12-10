namespace QuebecLaw.PenalProcedure.PenalAppealHearings

inductive ApplicationForum where
  | court | judge | clerk
  deriving DecidableEq

/-- Section 42. Refusal follows the failure to correct within the clerk's deadline. -/
def briefMustBeRefused (noncompliant correctionDeadlineElapsed correctedInTime : Prop) :
    Prop :=
  noncompliant ∧ correctionDeadlineElapsed ∧ ¬ correctedInTime

def briefRefusalReviewTimely (daysFromRefusal : Nat) : Prop := daysFromRefusal ≤ 10

/-- Section 43. Ten pages for Parts I–IV of a fast-track memorandum, unless varied. -/
def memorandumPageLimitMet (argumentPages : Nat) (courtOrJudgeVariedLimit : Prop) : Prop :=
  argumentPages ≤ 10 ∨ courtOrJudgeVariedLimit

/-- Sections 44–45. Classification of statutory extracts and listed judgments. -/
def provisionMayBeAddedToAuthorities (alreadyInScheduleTwo : Prop) : Prop :=
  ¬ alreadyInScheduleTwo

def listedJudgmentNeedNotBeReproduced (onPublishedCourtList : Prop) : Prop :=
  onPublishedCourtList

inductive FilingLeadTime where
  | days (minimum : Nat)
  | workingDays (minimum : Nat)
  | asSoonAsPossible
  deriving DecidableEq

inductive AuthoritiesContext where
  | appellantOnMerits
  | otherPartyOnMerits
  | application (forum : ApplicationForum) (interimRelease : Bool)

/-- Section 46. Ordinary service and filing lead time for the authorities. -/
def authoritiesLeadTime : AuthoritiesContext → FilingLeadTime
  | .appellantOnMerits => .days 40
  | .otherPartyOnMerits => .days 30
  | .application .court _ => .workingDays 5
  | .application .judge true => .asSoonAsPossible
  | .application .judge false => .workingDays 2
  | .application .clerk _ => .asSoonAsPossible

/-- Section 47. Count pages excluding designation and conclusions sought. -/
def applicationPageLimitMet (countedPages : Nat) : Prop := countedPages ≤ 10

def applicationPaperCopies : ApplicationForum → Nat
  | .court => 4
  | .judge | .clerk => 2

/-- Sections 48–49. Supporting evidence and publication of the application calendar. -/
def applicationAffidavitRequirementMet (factsOutsideRecord personalKnowledgeAffidavit :
    Prop) : Prop :=
  factsOutsideRecord → personalKnowledgeAffidavit

def calendarPublicationMeetsRequirement (clerkPublished onCourtWebsite
    coversCourtJudgeAndClerk : Prop) : Prop :=
  clerkPublished ∧ onCourtWebsite ∧ coversCourtJudgeAndClerk

/-- Section 50. None denotes the article 298 time limit supplied by the Code. -/
def applicationWorkingDayLeadTime : ApplicationForum → Bool → Option Nat
  | .court, _ => some 10
  | .judge, true => none
  | .judge, false => some 5
  | .clerk, _ => some 2

def courtReservationFilingTimely (workingDaysFromReservation : Nat) : Prop :=
  workingDaysFromReservation ≤ 5

def presentationNoticeComplete (dateGiven timeGiven courtroomGiven : Prop) : Prop :=
  dateGiven ∧ timeGiven ∧ courtroomGiven

/-- Section 51. Jointly heard applications can share attachments when usable. -/
def requiredAttachmentsAvailable (ownCompleteAttachments jointlyHeard
    companionAttachmentsUsable : Prop) : Prop :=
  ownCompleteAttachments ∨ (jointlyHeard ∧ companionAttachmentsUsable)

def judgmentTranscriptRequirementMet (onlyHandwritten typedTranscript : Prop) : Prop :=
  onlyHandwritten → typedTranscript

/-- Section 52. Standard application start as hours and minutes. -/
def applicationStartTime : ApplicationForum → Nat × Nat
  | .court | .judge => (9, 30)
  | .clerk => (9, 0)

/-- Section 53. A facially irregular application can be struck before hearing. -/
def irregularApplicationMayBeStruck (courtOrJudge beforeHearing irregularOnFace : Prop) :
    Prop :=
  courtOrJudge ∧ beforeHearing ∧ irregularOnFace

/-- Section 54. A written non-contest declaration supports a request for excusal. -/
def mayRequestExcusal (interimCustodyRelease writtenNonContest : Prop) : Prop :=
  ¬ interimCustodyRelease ∧ writtenNonContest

/-- Section 55. Conditions for adjudication despite an application party's absence. -/
def applicationMayProceedInAbsence (partyAbsent dulyNotified warranted : Prop) : Prop :=
  partyAbsent ∧ dulyNotified ∧ warranted

/-- Sections 56 and 67. Common contents of written adjournment applications. -/
def adjournmentRequestMeetsCoreConditions (prompt sentInWritingToClerk
    statesReason addressesOtherPartiesConsent : Prop) : Prop :=
  prompt ∧ sentInWritingToClerk ∧ statesReason ∧ addressesOtherPartiesConsent

def applicationAdjournmentRequiresProposedDate (availableToAll : Prop) : Prop :=
  availableToAll

/-- Section 57. Required explanations and distinction between filing and admissibility. -/
def freshEvidenceApplicationExplained (diligence relevance credibility expectedEffect : Prop) :
    Prop :=
  diligence ∧ relevance ∧ credibility ∧ expectedEffect

def admissibilityDeterminedAtMerits (courtSeizedOfMerits : Prop) : Prop :=
  courtSeizedOfMerits

/-- Section 58. Oral contest and one counsel per party, subject to permissions. -/
def nonOralContestAllowed (permissionGrantedBeforeHearing : Prop) : Prop :=
  permissionGrantedBeforeHearing

def applicationCounselCountAllowed (counselSpeaking : Nat) (permissionGranted : Prop) :
    Prop :=
  counselSpeaking ≤ 1 ∨ permissionGranted

/-- Sections 59 and 71. Audio on technological media; extra approval for an oral judgment. -/
def hearingRecordingMayBeProvided (technology audioOnly feePaid concernsOralJudgment
    appropriateAuthorization : Prop) : Prop :=
  technology ∧ audioOnly ∧ feePaid ∧ (concernsOralJudgment → appropriateAuthorization)

/-- Section 60. Allegations are served on counsel whose assistance is challenged. -/
def ineffectiveAssistanceNoticeMet (allegationAgainstPriorCounsel
    pleadingsContainingAllegationServedOnCounsel : Prop) : Prop :=
  allegationAgainstPriorCounsel → pleadingsContainingAllegationServedOnCounsel

/-- Section 61. Filing the completed facilitation form suspends appeal deadlines. -/
def facilitationSuspendsTimeLimits (completedFormFiled : Prop) : Prop := completedFormFiled

def nonCounselFacilitationParticipantPermitted (judgeAuthorized partiesConsented : Prop) :
    Prop :=
  judgeAuthorized ∧ partiesConsented

def facilitationJudgeMayHearAppeal (solutionReached : Prop) : Prop := solutionReached

/-- Section 62. Readiness declaration only where a date has not already been set. -/
def readinessDeclarationRequired (fileReady hearingPreviouslySet : Prop) : Prop :=
  fileReady ∧ ¬ hearingPreviouslySet

/-- Section 63. The readiness order applies as far as possible, subject to preferences. -/
def ordinaryReadinessOrderApplies (chronologicalOrderingPossible statutoryOrOrderedPreference :
    Prop) : Prop :=
  chronologicalOrderingPossible ∧ ¬ statutoryOrOrderedPreference

/-- Sections 64–65. Publication and procedure for hearing preferences. -/
def statutoryPreferencesPublished (clerkPublished prescribedPreferences onCourtWebsite :
    Prop) : Prop :=
  clerkPublished ∧ prescribedPreferences ∧ onCourtWebsite

def preferenceApplicationTimely (workingDaysBeforePresentation : Nat) : Prop :=
  5 ≤ workingDaysBeforePresentation

/-- Section 66. Default lead time for notice of the hearing by sending the roll. -/
def standardHearingNoticeTimely (daysBeforeHearing : Nat) : Prop := 60 ≤ daysBeforeHearing

/-- Section 68. Standard time and conditions for proceeding without a party. -/
def defaultAppealHearingTime : Nat × Nat := (9, 30)

def appealMayProceedInAbsence (partyAbsent dulyNotified warranted : Prop) : Prop :=
  partyAbsent ∧ dulyNotified ∧ warranted

/-- Section 69. Rule for oral argument excluding reply. -/
def meritsCounselCountAllowed (counselDividingNonReplyArgument : Nat) : Prop :=
  counselDividingNonReplyArgument ≤ 2

/-- Section 70. Outline and alternate deadline when participating technologically. -/
def argumentOutlinePageLimitMet (outlinePages : Nat) : Prop := outlinePages ≤ 2

def outlineCopiesForCourt : Nat := 4
def outlineCopiesPerOtherParty : Nat := 1

def remoteOutlineTimely (workingDaysBeforeHearing : Nat) : Prop :=
  1 ≤ workingDaysBeforeHearing

/-- Section 72. Party agreement permits a request to decide on the record. -/
def mayRequestDecisionWithoutHearing (partiesConsent personalConsentRequired
    defendantPersonallyConsents : Prop) : Prop :=
  partiesConsent ∧ (personalConsentRequired → defendantPersonallyConsents)

/-- Section 73. Copies after deposit include both judges and offices when applicable. -/
def depositedJudgmentDistributed (partiesOrCounselNotified appealedJudgeAndOfficeNotified
    firstInstanceNoticeApplicable firstInstanceJudgeAndOfficeNotified : Prop) : Prop :=
  partiesOrCounselNotified ∧ appealedJudgeAndOfficeNotified ∧
    (firstInstanceNoticeApplicable → firstInstanceJudgeAndOfficeNotified)

/-- Section 74. Applies with adaptations to Chapter XII proceedings before the Court. -/
def regulationApplies (beforeCourt chapterTwelveProceeding : Prop) : Prop :=
  beforeCourt ∧ chapterTwelveProceeding

/-- Section 75. Ends-of-justice variation may be ordered before or after the deadline. -/
def mayVaryTimeLimit (authorizedByCourtJudgeOrClerk endsOfJusticeWarrant : Prop) : Prop :=
  authorizedByCourtJudgeOrClerk ∧ endsOfJusticeWarrant

def timeLimitVariationReviewTimely (daysFromClerkDecision : Nat) : Prop :=
  daysFromClerkDecision ≤ 10

/-- Sections 76–79. Classified administrative and judicial powers. -/
def presentationExemptionAuthorized (clerkGranted concernsPleadingPresentation circumstancesJustify :
    Prop) : Prop :=
  clerkGranted ∧ concernsPleadingPresentation ∧ circumstancesJustify

def inactiveFileMayBeClosed (inactiveMoreThanOneYear opportunityToBeHeard : Prop) : Prop :=
  inactiveMoreThanOneYear ∧ opportunityToBeHeard

def practiceDirectionWithinScope (publishedByClerk explainsRegulationOrPractice : Prop) : Prop :=
  publishedByClerk ∧ explainsRegulationOrPractice

def differentFormalitiesMayBeRequested (requestedByChiefJustice concernsFormalities
    circumstancesWarrant : Prop) : Prop :=
  requestedByChiefJustice ∧ concernsFormalities ∧ circumstancesWarrant

/-- Section 80. Supplementary civil procedure is subject to both incompatibility checks. -/
def civilProcedureSupplements (compatibleWithPenalCode compatibleWithRegulation : Prop) :
    Prop :=
  compatibleWithPenalCode ∧ compatibleWithRegulation

inductive TransitionTopic where
  | applications | authorities | technologicalMeans | other
  deriving DecidableEq

/-- Section 81. The triggering filing is the appeal notice, leave or extension application. -/
def currentRulesGovern (filedBeforeCommencement partiesAgreeToCurrent : Bool) :
    TransitionTopic → Bool
  | .other => !filedBeforeCommencement || partiesAgreeToCurrent
  | _ => true

/-- Section 82. Identifies the replacement target after commencement. -/
def priorPenalAppealRegulationCode : String := "C-25.1, r. 0.1"

def replacesPriorPenalAppealRegulation (currentRegulationInForce : Prop)
    (instrumentCode : String) : Prop :=
  currentRegulationInForce ∧ instrumentCode = priorPenalAppealRegulationCode

end QuebecLaw.PenalProcedure.PenalAppealHearings
