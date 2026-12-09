namespace QuebecLaw.CivilProcedure

inductive AppealBriefRole where
  | appellant
  | respondent
  | otherParty
  | incidentalRespondent
  deriving DecidableEq

inductive AppealBriefDeadlineOrigin where
  | noticeOfAppealFiling
  | expiryOfAppellantDefaultPeriod
  | appellantBriefNotification
  | incidentalAppellantBriefNotification
  deriving DecidableEq

/-- Article 373. Calendar-month limits in the absence of an applicable management deadline. -/
def defaultAppealBriefDeadline : AppealBriefRole → AppealBriefDeadlineOrigin × Nat
  | .appellant => (.noticeOfAppealFiling, 3)
  | .respondent => (.expiryOfAppellantDefaultPeriod, 2)
  | .otherParty => (.appellantBriefNotification, 4)
  | .incidentalRespondent => (.incidentalAppellantBriefNotification, 2)

def appealBriefMeetsArticle373
    (filedWithAppellateOffice notifiedOtherParties managedDeadlineApplies
      metManagedDeadline metApplicableDefaultDeadline : Bool) : Bool :=
  filedWithAppellateOffice && notifiedOtherParties &&
    (if managedDeadlineApplies then metManagedDeadline else metApplicableDefaultDeadline)

def appellateJudgeMayExtendBriefDeadline (applicationMadeBeforeExpiry : Bool) : Bool :=
  applicationMadeBeforeExpiry

inductive AppealMemorandumMatter where
  | integrityStatusOrCapacity
  | habeasCorpus
  | family
  | internationalChildAbduction
  | seizure
  | nonContentious
  | judgmentInCourseOfProceeding
  | other

/-- Article 374. -/
def appealMemorandumRequired (matter : AppealMemorandumMatter) (judgeOrdered : Bool) : Bool :=
  match matter with
  | .other => judgeOrdered
  | _ => true

structure AppealMemorandumSubmission where
  conciseFactsAndIssues : Bool
  conciseContentionsConclusionsAndMainArguments : Bool
  filedWithOfficeAndNotifiedToOtherParties : Bool
  withinManagedDeadline : Bool

def AppealMemorandumSubmission.meetsArticle374 (facts : AppealMemorandumSubmission) : Bool :=
  facts.conciseFactsAndIssues && facts.conciseContentionsConclusionsAndMainArguments &&
    facts.filedWithOfficeAndNotifiedToOtherParties && facts.withinManagedDeadline

/-- Article 375. -/
def appellateJudgeMayRequestAdditionalNotes
    (beforeHearing briefJointStatementOrMemorandumFiled : Bool) : Bool :=
  beforeHearing && briefJointStatementOrMemorandumFiled

/-- Article 376. The applicable deadline incorporates any granted extension. -/
def appealLapsesForAppellantFilingDefault
    (applicableDeadlineExpired appellantFiledBriefOrMemorandumInTime : Bool) : Bool :=
  applicableDeadlineExpired && !appellantFiledBriefOrMemorandumInTime

def clerkMustIssueAppealLapseCertificate (appealLapsed judgeSeizedOfExtensionRequest : Bool) :
    Bool :=
  appealLapsed && !judgeSeizedOfExtensionRequest

def lateNonAppellantMayFileAndBeHeard (courtOfAppealAuthorized : Bool) : Bool :=
  courtOfAppealAuthorized

/-- Article 377. The applicable Court of Appeal regulation supplies the deadlines. -/
def pendingAppealApplicationMeetsArticle377
    (written accompaniedByPresentationDateNotice
      otherPartiesNotifiedInTime filedWithCourtOfficeInTime : Bool) : Bool :=
  written && accompaniedByPresentationDateNotice && otherPartiesNotifiedInTime &&
    filedWithCourtOfficeInTime

inductive AppealIncidentalApplication where
  | merits
  | ordinaryNonMerits
  | ceaseRepresentation
  | substituteLawyer
  | consolidateOrSeparateAppeals
  | setOrExtendTimeLimit
  | authorizeSupplementaryStatement

inductive AppealDecisionMaker where
  | panel
  | judgeAlone
  | clerk
  deriving DecidableEq

/-- Article 378. Direct assignment is separate from referral in the interests of justice. -/
def appealIncidentalApplicationMayBeDecidedDirectly
    (application : AppealIncidentalApplication) (decisionMaker : AppealDecisionMaker) : Bool :=
  match application with
  | .merits => decisionMaker == .panel
  | .ordinaryNonMerits => decisionMaker == .judgeAlone
  | _ => decisionMaker == .judgeAlone || decisionMaker == .clerk

def appealIncidentalApplicationMayBeReferred
    (source destination : AppealDecisionMaker) (interestsOfJusticeRequire : Bool) : Bool :=
  interestsOfJusticeRequire &&
    ((source == .clerk && destination == .judgeAlone) ||
      (source == .judgeAlone && destination == .panel))

def appellateIncidentMeetsLetterAndNotificationRequirements
    (filedByLetter notifiedOtherParties : Bool) : Bool :=
  filedByLetter && notifiedOtherParties

/-- Article 379. Conditions and time for correction are fixed by the appellate judge. -/
def appellateJudgeMaySafeguardOrCorrectProceeding
    (caseBeforeCourtOfAppeal noticeOfAppealDulyFiledAndNotified : Bool) : Bool :=
  caseBeforeCourtOfAppeal && noticeOfAppealDulyFiledAndNotified

/-- Article 380. The Court of Appeal controls presentation and may remit for proof. -/
def courtOfAppealMayAuthorizeNewEvidence
    (newEvidenceIndispensable partiesHadOpportunityToMakeRepresentations : Bool) : Bool :=
  newEvidenceIndispensable && partiesHadOpportunityToMakeRepresentations

/-- Article 381. It is the holding of the conference that suspends deadlines. -/
def appellateJudgeMayPresideOverSettlementConference (partiesRequested : Bool) : Bool :=
  partiesRequested

def appealTitleDeadlinesSuspendedByConference (conferenceHeld : Bool) : Bool := conferenceHeld

structure AppellateSettlementConference where
  heldInCamera : Bool
  partiesAndLawyersPresent : Bool
  noCostToParties : Bool
  informalWithoutPriorDocuments : Bool
  conferenceConductConfidential : Bool

/-- Article 382. Other rules are determined by the judge and parties. -/
def AppellateSettlementConference.meetsArticle382 (facts : AppellateSettlementConference) : Bool :=
  facts.heldInCamera && facts.partiesAndLawyersPresent && facts.noCostToParties &&
    facts.informalWithoutPriorDocuments && facts.conferenceConductConfidential

def appellateClerkMustSubmitSettlementForHomologation (transactionTerminatesCase : Bool) : Bool :=
  transactionTerminatesCase

/-- Article 383. The filing of an otherwise required respondent submission is excused for
    scheduling when the respondent defaults. Other readiness conditions are supplied. -/
def appellateClerkMustSetDownAppeal
    (allRequiredBriefsOrMemorandumsFiled courtOrdered readinessExceptRespondentsDefault
      concernsReleaseOrIntegrity appellantSubmissionFiled : Bool) : Bool :=
  allRequiredBriefsOrMemorandumsFiled || courtOrdered || readinessExceptRespondentsDefault ||
    (concernsReleaseOrIntegrity && appellantSubmissionFiled)

def releaseOrIntegrityAppealSetDownAtEarliestOpportunity
    (concernsReleaseOrIntegrity appellantSubmissionFiled : Bool) : Bool :=
  concernsReleaseOrIntegrity && appellantSubmissionFiled

def appellateJudgeOrClerkMayStrikeFromRollAndPostpone : Bool := true

/-- Article 384. -/
def courtOrJudgeMayDecideAppealOnRecord (partiesRequested : Bool) : Bool := partiesRequested

def clerkMustNotifyAdvisementDateAndPanel (appealToBeDecidedOnRecord : Bool) : Bool :=
  appealToBeDecidedOnRecord

def panelMayRequestHearingDuringAdvisement
    (duringAdvisement panelConsidersHearingNecessary : Bool) : Bool :=
  duringAdvisement && panelConsidersHearingNecessary

/-- Article 385. -/
def appellateHearingNoticeIncludesRequiredInformation
    (hearingDate eachPartysOralArgumentTime : Bool) : Bool :=
  hearingDate && eachPartysOralArgumentTime

/-- Article 386. -/
def appellatePanelSizePermitted (judges : Nat) (chiefJusticeIncreasedPanel : Bool) : Bool :=
  decide (judges = 3) || (chiefJusticeIncreasedPanel && decide (3 < judges))

def appellateJudgeMayHearAppeal
    (judgedCaseAtFirstInstance presidedOverSettlementConferenceInMatter : Bool) : Bool :=
  !judgedCaseAtFirstInstance && !presidedOverSettlementConferenceInMatter

/-- Article 387. The denominator is the number of judges who heard the appeal. -/
def appellateDecisionHasConcurringMajority (concurring judgesWhoHeard : Nat) : Bool :=
  decide (concurring ≤ judgesWhoHeard ∧ judgesWhoHeard < 2 * concurring)

def presidingJudgeMayPronounceAppellateDecision
    (atHearing majorityConcurred : Bool) : Bool :=
  atHearing && majorityConcurred

def appellateDecisionMayBeDeposited
    (majorityConcurred : Bool) (signatures judgesWhoHeard : Nat) : Bool :=
  majorityConcurred && appellateDecisionHasConcurringMajority signatures judgesWhoHeard

def clerkMustNotifyPartiesAndTransmitDecisionWithRecord (decisionRendered : Bool) : Bool :=
  decisionRendered

/-- Article 388. A fresh hearing is discretionary if the remaining number is insufficient. -/
def remainingAppellateJudgesMayDecide (sufficientNumberRemain : Bool) : Bool :=
  sufficientNumberRemain

def chiefJusticeMayOrderNewAppealHearing
    (insufficientJudgesRemain interestsOfJusticeRequire : Bool) : Bool :=
  insufficientJudgesRemain && interestsOfJusticeRequire

def judgeMayStillParticipateInDecisionDespiteInabilityOrLeavingOffice
    (judgeHeardAppeal : Bool) : Bool :=
  judgeHeardAppeal

/-- Article 389. -/
def appellateDecisionContentsMeetArticle389
    (hasOperativePart namesJudgesWhoHeard identifiesAllDissenters
      givesReasonsOrRefersToJudicialOpinions : Bool) : Bool :=
  hasOperativePart && namesJudgesWhoHeard && identifiesAllDissenters &&
    givesReasonsOrRefersToJudicialOpinions

/-- Article 390. Unless otherwise specified, interest runs from rendering. -/
def appealDecisionImmediatelyEnforceable (decisionSpecifiesOtherwise : Bool) : Bool :=
  !decisionSpecifiesOtherwise

def appealDecisionBearsInterestFromRendering (decisionSpecifiesOtherwise : Bool) : Bool :=
  !decisionSpecifiesOtherwise

def firstInstanceCourtExecutesAppealDecisionPrincipalAndCosts : Bool := true

def appellateCourtOrJudgeMayStayExecution
    (stayApplicationMade intentionToSeekSupremeCourtLeaveShown : Bool) : Bool :=
  stayApplicationMade && intentionToSeekSupremeCourtLeaveShown

end QuebecLaw.CivilProcedure
