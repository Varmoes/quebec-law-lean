namespace QuebecLaw.CivilProcedure

def article355_executionStayed (appealProperlyInitiated provisionalExecutionOrderedOrByLaw : Prop) :
    Prop :=
  appealProperlyInitiated ∧ ¬ provisionalExecutionOrderedOrByLaw

def article355_uncontestedAmountOrderGround
    (appealSeeksOnlyChangeOfAwardAmount applicationMade : Prop) : Prop :=
  appealSeeksOnlyChangeOfAwardAmount ∧ applicationMade

def article355_orderWithinUncontestedAmount (orderedAmount uncontestedAmount : Nat) : Prop :=
  orderedAmount ≤ uncontestedAmount

def article356_supplementaryGroundsPermission
    (appellantUnableToDetailGroundsInTime applicationMade seriousReasons : Prop) : Prop :=
  appellantUnableToDetailGroundsInTime ∧ applicationMade ∧ seriousReasons

def article357_leaveApplicationRequirements (attachedToNotice judgmentAndNecessaryEvidenceAttached
    presentedWithoutDelay contestedOrallyIfOpposed beforeAppellateJudge : Prop) : Prop :=
  attachedToNotice ∧ judgmentAndNecessaryEvidenceAttached ∧ presentedWithoutDelay ∧
    contestedOrallyIfOpposed ∧ beforeAppellateJudge

def article357_clerkTransmissionRequirements
    (sentWithoutDelayToFirstInstanceClerk sentWithoutDelayToParties : Prop) : Prop :=
  sentWithoutDelayToFirstInstanceClerk ∧ sentWithoutDelayToParties

inductive AppealLeaveDisposition where
  | granted (judgmentDate : Nat)
  | denied
  | unnecessaryAndFilingNoted (dateJudgeTookNote : Nat)

def article357_deemedAppealFilingDate : AppealLeaveDisposition → Option Nat
  | .granted date | .unnecessaryAndFilingNoted date => some date
  | .denied => none

def article357_denialEffects (briefReasonsGiven courtOfAppealNoLongerSeized : Prop) : Prop :=
  briefReasonsGiven ∧ courtOfAppealNoLongerSeized

def article357_transcriptCertificateRequirements
    (filedAndOtherPartyNotified : Prop) (elapsedDaysFromQualifyingDisposition : Nat) : Prop :=
  filedAndOtherPartyNotified ∧ elapsedDaysFromQualifyingDisposition ≤ 15

def article358_appealNoticeDistribution
    (respondentServed applicableLeaveApplicationIncluded
      respondentFirstInstanceLawyerAndInterestedPartiesNotified beforeAppealDeadline : Prop) : Prop :=
  respondentServed ∧ applicableLeaveApplicationIncluded ∧
    respondentFirstInstanceLawyerAndInterestedPartiesNotified ∧ beforeAppealDeadline

inductive AppealRepresentationRole where
  | respondent | intervenor | impleadedParty

inductive AppealRepresentationStart where
  | notification | judgeGrantsLeaveOrTakesNote
  deriving DecidableEq

def article358_representationPeriodStart (leaveApplicationAttached : Bool) :
    AppealRepresentationRole → AppealRepresentationStart
  | .respondent => .notification
  | .intervenor | .impleadedParty =>
    if leaveApplicationAttached then .judgeGrantsLeaveOrTakesNote else .notification

def article358_representationStatementRequirements
    (counselNameAndContactGiven declaresNoRepresentation : Prop) (elapsedDays : Nat) : Prop :=
  (counselNameAndContactGiven ∨ declaresNoRepresentation) ∧ elapsedDays ≤ 10

def article358_formerCounselNoticeDuty (noLongerActs notifiedRespondentAppellantAndOfficeWithoutDelay :
    Prop) : Prop :=
  noLongerActs → notifiedRespondentAppellantAndOfficeWithoutDelay

def article359_incidentalAppealInitiated (anotherParty principalNoticeAlreadyFiled
    incidentalNoticeFiledWithAppealOffice : Prop) : Prop :=
  anotherParty ∧ principalNoticeAlreadyFiled ∧ incidentalNoticeFiledWithAppealOffice

def article359_incidentalAppealSurvives
    (incidentalAppealAlreadyInitiated : Prop) (_principalWithdrawnOrDismissed : Prop) : Prop :=
  incidentalAppealAlreadyInitiated

inductive PrincipalAppealTrigger where
  | noticeOfJudgment (date : Nat)
  | judgmentRenderedAtHearing (date : Nat)

def article360_principalAppealStart : PrincipalAppealTrigger → Nat
  | .noticeOfJudgment date | .judgmentRenderedAtHearing date => date

def article360_principalFilingRequirements (noticeFiled leaveRequired leaveApplicationFiledWithNotice :
    Prop) (elapsedDaysFromStandardTrigger : Nat) : Prop :=
  noticeFiled ∧ (leaveRequired → leaveApplicationFiledWithNotice) ∧ elapsedDaysFromStandardTrigger ≤ 30

inductive IncidentalAppealTrigger where
  | principalNoticeService (date : Nat)
  | judgmentGrantingLeave (date : Nat)

def article360_incidentalAppealStart : IncidentalAppealTrigger → Nat
  | .principalNoticeService date | .judgmentGrantingLeave date => date

def article360_incidentalFilingRequirements (filed served : Prop) (elapsedDays : Nat) : Prop :=
  filed ∧ served ∧ elapsedDays ≤ 10

inductive ShortAppealDeadlineMatter where
  | liftsInterlocutoryInjunction | deniesRelease | confirmsOrQuashesPrejudgmentSeizure
  | opposesRelease | personalIntegrityAuthorizationGranted
  | ordersConfinementForOrAfterPsychiatricAssessment

def article361_appealDeadlineDays : ShortAppealDeadlineMatter → Nat
  | .liftsInterlocutoryInjunction | .deniesRelease | .confirmsOrQuashesPrejudgmentSeizure => 10
  | .opposesRelease | .personalIntegrityAuthorizationGranted
  | .ordersConfinementForOrAfterPsychiatricAssessment => 5

def article362_successorsPeriodStart (diedBeforeAppealDeadline rightNotExercised : Bool)
    (firstInstanceJudgmentNotificationDate : Option Nat) : Option Nat :=
  if diedBeforeAppealDeadline && rightNotExercised then firstInstanceJudgmentNotificationDate
  else none

def article363_rightForfeitedOnExpiry (strictDeadlineExpired : Prop) : Prop := strictDeadlineExpired

def article363_latePrincipalAppealPermissionGround
    (withinSixMonthsOfJudgment reasonableChanceOfSuccess impossibleInFactToActEarlier : Prop) :
    Prop :=
  withinSixMonthsOfJudgment ∧ reasonableChanceOfSuccess ∧ impossibleInFactToActEarlier

def article363_lateIncidentalAppealPermissionGround (courtConsidersAppropriate : Prop) : Prop :=
  courtConsidersAppropriate

def article363_bodilyInjuryDeadlineSuspensionGround
    (applicationMade judgmentReservedRightToAdditionalBodilyInjuryDamages
      compellingReasonsToHearBothAppealsTogether : Prop) : Prop :=
  applicationMade ∧ judgmentReservedRightToAdditionalBodilyInjuryDamages ∧
    compellingReasonsToHearBothAppealsTogether

def article364_suretyshipOrderGround (courtOrJudgeOwnInitiative respondentApplied goodCause : Prop) :
    Prop :=
  (courtOrJudgeOwnInitiative ∨ respondentApplied) ∧ goodCause

def article364_suretyshipRequirements (guaranteesAppealCostsAndAwardIfAffirmed
    amountAndTimeSetByJudgeOrCourt : Prop) : Prop :=
  guaranteesAppealCostsAndAwardIfAffirmed ∧ amountAndTimeSetByJudgeOrCourt

inductive CourtAppealDismissalGround where
  | noAppealRight | forfeiture | abuse | improperInitiation

def article365_courtMayDismissOnGround (_ground : CourtAppealDismissalGround) : Prop :=
  True

inductive RespondentAppealDismissalGround where
  | suretyLate | acquiescence | favorablePartyRenouncedJudgmentRights | noReasonableChanceOfSuccess

def article365_respondentApplicationGround (respondentApplied : Prop)
    (_ground : RespondentAppealDismissalGround) : Prop :=
  respondentApplied

def article365_dismissalApplicationTiming (daysFromAppealNoticeServiceToFiling
    daysFromFilingToPresentation : Nat) : Prop :=
  daysFromAppealNoticeServiceToFiling ≤ 20 ∧ 30 ≤ daysFromFilingToPresentation

def article365_recordDeadlinesSuspended (dismissalApplicationAwaitingJudgment : Prop) : Prop :=
  dismissalApplicationAwaitingJudgment

def article365_inadmissibilityStillAvailable (inadmissibilityGround : Prop)
    (_failedToOpposeWithinPeriod : Prop) : Prop :=
  inadmissibilityGround

def article366_mayDenyDismissalOnRecord (allegesNoReasonableChanceOfSuccess allegesAbuse : Prop) :
    Prop :=
  allegesNoReasonableChanceOfSuccess ∨ allegesAbuse

inductive AppealManagementMeasure where
  | suggestSettlementConference | controlPleadingsDocumentsAndDeadlines | requireBriefsOrMemorandums
  | modifyCodeDeadlines | setHearingDateTimeAndDuration | referToCourtForMeasures

def article367_judgeMayConveneConference (ownInitiative orPartyRequest : Prop) : Prop :=
  ownInitiative ∨ orPartyRequest

def article367_managementMeasureRequirements
    (opportunityForRepresentations necessityToModifyDeadlines circumstancesRequireReferral : Prop) :
    AppealManagementMeasure → Prop
  | .modifyCodeDeadlines => opportunityForRepresentations ∧ necessityToModifyDeadlines
  | .referToCourtForMeasures => opportunityForRepresentations ∧ circumstancesRequireReferral
  | _ => opportunityForRepresentations

def article367_conferenceRequirements
    (informal noPriorDocumentsRequired appropriateCommunicationMeans : Prop) : Prop :=
  informal ∧ noPriorDocumentsRequired ∧ appropriateCommunicationMeans

def article367_managementDecisionsBindParties : Prop := True

def article368_clerkMaySetHearingAndCalendar
    (recordComprisesMemorandums calendarEstablishedWithParties : Prop) : Prop :=
  recordComprisesMemorandums ∧ calendarEstablishedWithParties

def article369_informalRequestForChiefJusticeDirectives (party appealOngoing : Prop) : Prop :=
  party ∧ appealOngoing

def article370_partyAppealSubmissionRequirements
    (contentionsStated compliesWithCourtRegulations hardCopyRelevantEvidenceExtractsAttached
      fullTranscriptFiled fullTranscriptAvailableTechnologically : Prop) : Prop :=
  contentionsStated ∧ compliesWithCourtRegulations ∧ hardCopyRelevantEvidenceExtractsAttached ∧
    (fullTranscriptFiled → fullTranscriptAvailableTechnologically)

def article371_incidentalAppealParticularsRequired
    (respondentMakesIncidentalAppeal particularsInPrincipalAppealSubmission : Prop) : Prop :=
  respondentMakesIncidentalAppeal → particularsInPrincipalAppealSubmission

def article372_briefRequirements (argumentsAndConclusionsIncluded authoritiesListed
    relevantDepositionsAndExhibitExtractsIncluded jointStatementExists partyStatesFactsAndIssues :
    Prop) : Prop :=
  argumentsAndConclusionsIncluded ∧ authoritiesListed ∧
    relevantDepositionsAndExhibitExtractsIncluded ∧ (¬ jointStatementExists → partyStatesFactsAndIssues)

def article372_jointStatementRequirements (factsAndIssuesStated relevantEvidenceIdentified : Prop)
    (daysAfterAppealNoticeFiling : Nat) : Prop :=
  factsAndIssuesStated ∧ relevantEvidenceIdentified ∧ daysAfterAppealNoticeFiling ≤ 45

end QuebecLaw.CivilProcedure
