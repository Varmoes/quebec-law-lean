namespace QuebecLaw.CivilProcedure

inductive SpecialManagementAuthority where
  | chiefJusticeOrJudge
  | seizedJudge (chiefAuthorized : Bool)

def article157EarlyExaminationAvailable
    (chiefActsOnOwnInitiative caseNatureCharacterOrComplexityWarrants : Bool) : Bool :=
  chiefActsOnOwnInitiative && caseNatureCharacterOrComplexityWarrants

def article157SpecialManagementAvailable (authority : SpecialManagementAuthority)
    (caseNatureCharacterOrComplexityWarrants : Bool) : Bool :=
  caseNatureCharacterOrComplexityWarrants &&
    match authority with
    | .chiefJusticeOrJudge => true
    | .seizedJudge authorized => authorized

inductive SpecialManagementResponsibility where
  | decideIncidentalApplications
  | conveneConferenceWhenWarranted
  | issueAppropriateOrders
  | presideAtTrialAndDecideMerits (assignedToTrial : Bool)

def article157AssignedJudgeRole (role : SpecialManagementResponsibility)
    (replacedTemporarilyDueToInability : Bool) : Bool :=
  !replacedTemporarilyDueToInability &&
    match role with
    | .presideAtTrialAndDecideMerits assigned => assigned
    | _ => true

inductive CaseManagementMeasure where
  | simplifyExpediteOrShortenProceeding
  | assessExpertEvidenceAndSetTerms
  | setTermsOfRequiredPretrialExamination
  | notifyAffectedPerson
  | inviteNecessaryThirdPersonParticipation
  | orderAdditionalFamilyStatusOrCapacityEvidence
  | ruleOnRequestsModifyProtocolOrOrderProvisionalMeasures
  | chooseDefenceForm
  | extendTrialReadinessDeadline
  | safeguardOrder (durationMonths : Nat)

def article158MeasureWithinScope : CaseManagementMeasure → Bool
  | .safeguardOrder months => decide (months ≤ 6)
  | _ => true

def article158JointExpertEvidenceMayBeImposed
    (partiesDidNotAgree reasonsAssessed necessaryForProportionality
      efficientGivenPriorSteps preservesRightToAssertContentions : Bool) : Bool :=
  partiesDidNotAgree && reasonsAssessed && necessaryForProportionality &&
    efficientGivenPriorSteps && preservesRightToAssertContentions

def article159DecisionFormsPartOfProtocol (isCaseManagementDecision : Bool) : Bool :=
  isCaseManagementDecision

def article159MustRecordInHearingMinutes (isCaseManagementDecision : Bool) : Bool :=
  isCaseManagementDecision

def article159DecisionGoverns (isCaseManagementDecision revisedByCourt : Bool) : Bool :=
  isCaseManagementDecision && !revisedByCourt

inductive PartyNeedingRepresentation where
  | minor
  | incapableAdultWithoutTutorOrMandatary

inductive AppointedLawyerFeePayer where
  | minorsParents
  | incapableAdult
  deriving DecidableEq

def article160LawyerFeePayer : PartyNeedingRepresentation → AppointedLawyerFeePayer
  | .minor => .minorsParents
  | .incapableAdultWithoutTutorOrMandatary => .incapableAdult

inductive AdultRepresentationNoticeTarget where
  | spouse
  | closeRelative
  | personShowingSpecialInterest
  | publicCurator (otherListedPersonsAbsent : Bool)

def article160AdultNoticeTargetQualifies : AdultRepresentationNoticeTarget → Bool
  | .publicCurator othersAbsent => othersAbsent
  | _ => true

def article160AdHocTutorAvailable (minorOrIncapableAdult representativeInterestAdverse : Bool) :
    Bool :=
  minorOrIncapableAdult && representativeInterestAdverse

def article160StayAvailable (circumstancesRequireStay : Bool) : Bool :=
  circumstancesRequireStay

def article161SettlementConferenceAssignmentAvailable
    (beforeScheduledTrial partiesRequestedAndSummarizedIssues
      chiefRecommendedAndPartiesConcurred exceptionalCircumstances : Bool) : Bool :=
  (partiesRequestedAndSummarizedIssues || chiefRecommendedAndPartiesConcurred) &&
    (beforeScheduledTrial || exceptionalCircumstances)

def article162SettlementConferencePurpose
    (facilitatesDialogueAndUnderstanding exploresMutuallySatisfactoryResolution : Bool) : Bool :=
  facilitatesDialogueAndUnderstanding && exploresMutuallySatisfactoryResolution

def article163ConferenceRequirements
    (partiesPresent lawyersAbsentOrPartiesDesiredPresence inCamera noCost noFormality : Bool) :
    Bool :=
  partiesPresent && lawyersAbsentOrPartiesDesiredPresence && inCamera && noCost && noFormality

def article163ConferenceStaysProceeding : Bool := false

def article163PresidingJudgeMayModifyProtocol (considersModificationNecessary : Bool) : Bool :=
  considersModificationNecessary

def article163ConferenceCommunicationConfidential (saidWrittenOrDoneDuringConference : Bool) :
    Bool :=
  saidWrittenOrDoneDuringConference

def article164ConferenceOrganizationRequirements
    (judgeSetScheduleRulesAndFacilitationWithParties : Bool) : Bool :=
  judgeSetScheduleRulesAndFacilitationWithParties

def article164ConferenceRulesMayAllow
    (agreedRulesPermitSeparateMeetings agreedRulesPermitHelpfulParticipants : Bool) :
    Bool × Bool :=
  (agreedRulesPermitSeparateMeetings, agreedRulesPermitHelpfulParticipants)

def article164SettlementAuthorityAvailable
    (authorizedPersonsPresent reachableInTimeToConsent : Bool) : Bool :=
  authorizedPersonsPresent || reachableInTimeToConsent

def article165TransactionMayBeHomologated (settlementReached applicationMade : Bool) : Bool :=
  settlementReached && applicationMade

def article165CaseManagementMeasuresAvailable (noSettlement : Bool) : Bool :=
  noSettlement

def article165ConferenceMayBeConverted (noSettlement partiesConsent : Bool) : Bool :=
  noSettlement && partiesConsent

def article165PresidingJudgeMayLaterTryCaseOrDecideIncident
    (judgePresidedOverSettlementConference : Bool) : Bool :=
  !judgePresidedOverSettlementConference

inductive PreliminaryExceptionTiming where
  | beforeProtocolFilingDeadline (satisfied : Bool)
  | onProtocolDate (satisfied : Bool)
  | beforeConferenceOnProtocol (leadDays : Nat)
  | beforeOriginatingApplicationWithoutProtocol (leadDays : Nat)
  | atOtherTime (lawAllows courtAuthorizedForSeriousReasons : Bool)

def article166TimingSatisfied (dismissalException : Bool) :
    PreliminaryExceptionTiming → Bool
  | .beforeProtocolFilingDeadline satisfied | .onProtocolDate satisfied => satisfied
  | .beforeConferenceOnProtocol days | .beforeOriginatingApplicationWithoutProtocol days =>
    decide ((if dismissalException then 10 else 3) ≤ days)
  | .atOtherTime lawAllows courtAuthorized => lawAllows || courtAuthorized

def article166DisclosureAndFilingSatisfied
    (writtenDisclosureToOtherPartyInSufficientTime filedWithCourtOffice timingSatisfied : Bool) :
    Bool :=
  writtenDisclosureToOtherPartyInSufficientTime && filedWithCourtOffice && timingSatisfied

inductive JurisdictionObjectionDisposition where
  | referToCompetentCourt
  | dismiss
  deriving DecidableEq

def article167WrongCourtDisposition (referralAvailable : Bool) : JurisdictionObjectionDisposition :=
  if referralAvailable then .referToCompetentCourt else .dismiss

def article167SubjectMatterObjectionAvailableAtAnyStage
    (lackOfSubjectMatterJurisdiction : Bool) : Bool :=
  lackOfSubjectMatterJurisdiction

def article167CourtMayDeclareOnOwnInitiativeAndDetermineCosts
    (lackOfSubjectMatterJurisdiction : Bool) : Bool :=
  lackOfSubjectMatterJurisdiction

inductive DismissalGround where
  | lisPendens
  | resJudicata
  | incapableOrLacksCapacityToAct
  | clearLackOfInterest
  | unfoundedInLawEvenAcceptingAllegations

def article168DismissalMayBeRequested (_ground : DismissalGround) (_partialDismissal : Bool) :
    Bool := true

def article168CourtMayDenySummarily (noReasonableChanceOfSuccessOnRecord : Bool) : Bool :=
  noReasonableChanceOfSuccessOnRecord

def article168DismissalAfterCurePeriod (curePeriodExpired deficiencyCorrected : Bool) : Bool :=
  curePeriodExpired && !deficiencyCorrected

def article168FirstConferenceOmissionAloneDoesNotBar
    (dismissalOfApplication notRaisedBeforeFirstCaseManagementConference : Bool) : Bool :=
  dismissalOfApplication && notRaisedBeforeFirstCaseManagementConference

inductive OrderlyProceedingRequest where
  | otherOrderlyConductMeasure
  | particularsOfAllegations
  | disclosureOfDocument
  | strikeImmaterialAllegations

def article169PartyMayRequest (_request : OrderlyProceedingRequest) : Bool := true

inductive OrderlyProceedingConsequence where
  | dismissalOfOriginatingApplication
  | dismissalOfDefence
  | strikingOfAllegations

def article169ConsequenceAvailable (_consequence : OrderlyProceedingConsequence)
    (grantingJudgmentSpecifiedActDeadlineAndConsequence failedToActWithinDeadline : Bool) :
    Bool :=
  grantingJudgmentSpecifiedActDeadlineAndConsequence && failedToActWithinDeadline

inductive DefenceForm where
  | oral
  | written
  deriving DecidableEq

def article170DefenceRecordValid (form : DefenceForm)
    (recordedInMinutesOrAttachedOutline setOutInPleading : Bool) : Bool :=
  match form with
  | .oral => recordedInMinutesOrAttachedOutline
  | .written => setOutInPleading

def article170DefenceGroundAvailable
    (lawOrFactGroundOpposesConclusionsInWholeOrPart : Bool) : Bool :=
  lawOrFactGroundOpposesConclusionsInWholeOrPart

def article170FactMayBeAlleged (material _aroseSinceInstitution : Bool) : Bool := material

def article170ExhibitDisclosureSatisfied (asSoonAsPossible byAgreedMethod : Bool) : Bool :=
  asSoonAsPossible && byAgreedMethod

def article170SubmissionToJusticeIsDefenceOrAcquiescence : Bool := false

def article171DefencePresumptivelyOral (highComplexity specialCircumstancesWarrantOtherwise : Bool) :
    Bool :=
  !highComplexity && !specialCircumstancesWarrantOtherwise

def article172CrossApplicationAvailable
    (byDefendantAgainstPlaintiff inDefence sameOrRelatedSource : Bool) : Bool :=
  byDefendantAgainstPlaintiff && inDefence && sameOrRelatedSource

def article172JurisdictionSurvivesDiscontinuance
    (courtSeizedOfCrossApplication principalApplicationDiscontinued : Bool) : Bool :=
  courtSeizedOfCrossApplication && principalApplicationDiscontinued

def article172CrossApplicationMustBeWritten : Bool := true

def article172CrossApplicationDefenceForm (courtRequiresWritingOnOwnInitiative : Bool) :
    DefenceForm :=
  if courtRequiresWritingOnOwnInitiative then .written else .oral

def article173OrdinaryReadinessPeriodMonths (familyMatter : Bool) : Nat :=
  if familyMatter then 12 else 6

def article173ReadinessStartDay (protocolOrProposalTimelyFiled : Bool)
    (acceptanceDeemedOrCourtAcceptedOrEstablishedDay serviceDay : Nat) : Nat :=
  if protocolOrProposalTimelyFiled then acceptanceDeemedOrCourtAcceptedOrEstablishedDay
  else serviceDay

inductive ReadinessExtensionRequest where
  | atConference (complexityOrSpecialCircumstances : Bool)
  | afterConference (beforeExpiry inadequateAssessmentThenImpossibleOrNewUnforeseeableFacts : Bool)

def article173ExtensionGroundAvailable (protocolOrProposalTimelyFiled
    partyUnableInFactToAct : Bool) (request : ReadinessExtensionRequest) : Bool :=
  if !protocolOrProposalTimelyFiled then partyUnableInFactToAct
  else
    match request with
    | .atConference qualifying => qualifying
    | .afterConference beforeExpiry qualifying => beforeExpiry && qualifying

def article173ReadyAndFiledOnTime (caseReady requestFiledWithCourtOfficeBeforeStrictExpiry : Bool) :
    Bool :=
  caseReady && requestFiledWithCourtOfficeBeforeStrictExpiry

structure ReadinessDeclarationContents where
  statesCaseReady : Bool
  namesAndContacts : Bool
  sharedExhibitsAndEvidence : Bool
  witnessListsOrValidNonDisclosure : Bool
  admittedFacts : Bool
  expertIssues : Bool
  trialLengthAndApplicableInterpreterOrTechnology : Bool

def article174DeclarationComplete (facts : ReadinessDeclarationContents) : Bool :=
  facts.statesCaseReady && facts.namesAndContacts && facts.sharedExhibitsAndEvidence &&
    facts.witnessListsOrValidNonDisclosure && facts.admittedFacts && facts.expertIssues &&
    facts.trialLengthAndApplicableInterpreterOrTechnology

def article174UnilateralDeclarationPermitted
    (cannotFileJointly plaintiffFiles orAnotherPartyFilesAfterPlaintiffFails notifiedOthers : Bool) :
    Bool :=
  cannotFileJointly && (plaintiffFiles || orAnotherPartyFilesAfterPlaintiffFails) && notifiedOthers

def article174DeclarationDeemedConfirmed (changesRequestedDayAfterNotice : Option Nat)
    (daysSinceNotice : Nat) : Bool :=
  decide (15 < daysSinceNotice) &&
    match changesRequestedDayAfterNotice with
    | none => true
    | some day => decide (15 < day)

def article175ClerkSetsDown (plaintiffRequires
    defendantFailedToAnswerOrTimelyFileDefence : Bool) : Bool :=
  plaintiffRequires && defendantFailedToAnswerOrTimelyFileDefence

def article175CourtOrderSetsDown (defendantMissedCaseManagementConference courtOrdered : Bool) :
    Bool :=
  defendantMissedCaseManagementConference && courtOrdered

def article175PlaintiffDefaultFilingsComplete (filedExhibits filedOwnAffidavit : Bool) : Bool :=
  filedExhibits && filedOwnAffidavit

end QuebecLaw.CivilProcedure
