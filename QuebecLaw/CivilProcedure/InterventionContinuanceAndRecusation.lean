namespace QuebecLaw.CivilProcedure

inductive Article184InterventionGround where
  | nonPartyWithInterestSeeksToBecomeParty
  | necessaryToAuthorizeAssistOrRepresentIncapableParty
  | thirdPersonSeeksOnlyToJoinTrialArgument
  | partyImpleadsThirdPersonForCompleteResolution
  | partyImpleadsThirdPersonToMakeJudgmentOpposable
  | partySeeksRecourseInWarrantyAgainstThirdPerson
  deriving Repr, DecidableEq

inductive InterventionKind where
  | voluntary
  | forced
  deriving Repr, DecidableEq

def article184InterventionKind : Article184InterventionGround → InterventionKind
  | .nonPartyWithInterestSeeksToBecomeParty | .necessaryToAuthorizeAssistOrRepresentIncapableParty |
    .thirdPersonSeeksOnlyToJoinTrialArgument => .voluntary
  | .partyImpleadsThirdPersonForCompleteResolution | .partyImpleadsThirdPersonToMakeJudgmentOpposable |
    .partySeeksRecourseInWarrantyAgainstThirdPerson => .forced

inductive Article185VoluntaryInterventionPurpose where
  | recognitionOfRightInDisputeAgainstOneOrMoreParties
  | substitutionToRepresentPartyOrJoiningToAssistOrSupport
  | onlyParticipationInTrialArgument
  deriving Repr, DecidableEq

inductive VoluntaryInterventionRoute where
  | aggressive
  | conservatory
  | friendOfCourt
  deriving Repr, DecidableEq

def article185VoluntaryInterventionRoute : Article185VoluntaryInterventionPurpose →
    VoluntaryInterventionRoute
  | .recognitionOfRightInDisputeAgainstOneOrMoreParties => .aggressive
  | .substitutionToRepresentPartyOrJoiningToAssistOrSupport => .conservatory
  | .onlyParticipationInTrialArgument => .friendOfCourt

/-- Assumes the third person has intervened under the applicable procedure. -/
def article185BecomesParty (route : VoluntaryInterventionRoute) : Bool :=
  route != .friendOfCourt

structure Article186DeclarationFacts where
  notifiedParties : Bool
  interestAndClaimsStated : Bool
  conclusionsAndSupportingFactsStated : Bool
  procedureProposedWithRegardToCaseProtocol : Bool
  deriving Repr

def Article186DeclarationFacts.requirementsMet (facts : Article186DeclarationFacts) : Bool :=
  facts.notifiedParties && facts.interestAndClaimsStated && facts.conclusionsAndSupportingFactsStated &&
    facts.procedureProposedWithRegardToCaseProtocol

def article186OppositionTimely (notifiedThirdPersonAndOtherParties : Bool)
    (daysFromNoticeOfDeclaration : Nat) : Bool :=
  notifiedThirdPersonAndOtherParties && decide (daysFromNoticeOfDeclaration ≤ 10)

inductive Article186InterventionProcedureEffect where
  | interestPresumedSufficientAndProcedureAccepted
  | intervenorPresentsDeclarationForCourtRuling
  | noEffectYetEstablished
  deriving Repr, DecidableEq

/-- Applies to an otherwise compliant aggressive or conservatory declaration. -/
def article186InterventionProcedureEffect
    (timelyOppositionNotified oppositionPeriodExpired declarationFiledAtCourtOffice : Bool) :
    Article186InterventionProcedureEffect :=
  if timelyOppositionNotified then .intervenorPresentsDeclarationForCourtRuling
  else if oppositionPeriodExpired && declarationFiledAtCourtOffice then
    .interestPresumedSufficientAndProcedureAccepted
  else .noEffectYetEstablished

def article187FriendOfCourtDeclarationCompliant
    (declarationFiled purposeAndGroundsStated partiesNotified : Bool)
    (daysBeforeAuthorizationApplicationPresented : Nat) : Bool :=
  declarationFiled && purposeAndGroundsStated && partiesNotified &&
    decide (5 ≤ daysBeforeAuthorizationApplicationPresented)

def article187CourtMayAuthorizeFriendOfCourt
    (declarationAndNoticeRequirementsMet heardThirdPersonAndParties
      courtFindsInterventionExpedientAfterConsideringIssuesAndUsefulness : Bool) : Bool :=
  declarationAndNoticeRequirementsMet && heardThirdPersonAndParties &&
    courtFindsInterventionExpedientAfterConsideringIssuesAndUsefulness

structure Article188ForcedInterventionDeclaration where
  servedOnThirdPersonWithApplication : Bool
  groundsForAddingThirdPersonStated : Bool
  procedureProposedWithRegardToCaseProtocol : Bool
  statesThirdPersonMustAnswerWithinFifteenDays : Bool
  otherPartiesNotified : Bool
  deriving Repr

def Article188ForcedInterventionDeclaration.requirementsMet
    (facts : Article188ForcedInterventionDeclaration) : Bool :=
  facts.servedOnThirdPersonWithApplication && facts.groundsForAddingThirdPersonStated &&
    facts.procedureProposedWithRegardToCaseProtocol && facts.statesThirdPersonMustAnswerWithinFifteenDays &&
    facts.otherPartiesNotified

def article188ThirdPersonAnsweredInTime (daysAfterService : Nat) : Bool :=
  decide (daysAfterService ≤ 15)

def article188OtherPartyOppositionTimely (oppositionNotified : Bool)
    (daysAfterThirdPersonsAnswer : Nat) : Bool :=
  oppositionNotified && decide (daysAfterThirdPersonsAnswer ≤ 10)

inductive Article189CapacityOfPlaintiffInWarranty where
  | suedAsPersonallyLiable
  | suedAsHolderOfThing
  deriving Repr, DecidableEq

inductive WarrantyKind where
  | simple
  | formal
  deriving Repr, DecidableEq

def article189WarrantyKind : Article189CapacityOfPlaintiffInWarranty → WarrantyKind
  | .suedAsPersonallyLiable => .simple
  | .suedAsHolderOfThing => .formal

def article189WarrantorMayTakeUpDefence (kind : WarrantyKind) : Bool :=
  kind == .formal

def article189SimpleWarrantorMayContestApplication (kind : WarrantyKind) : Bool :=
  kind == .simple

def article189FormalWarrantyPlaintiffMaySeekReliefFromDefending (kind : WarrantyKind) : Bool :=
  kind == .formal

/-- A formal warranty plaintiff may remain to preserve their rights, and
the principal plaintiff can require that person to remain to preserve theirs. -/
def article189RelievedWarrantyPlaintiffMayRemainForPreservation
    (formalWarrantyPlaintiffRelievedFromDefending relevantRightsToPreserve : Bool) : Bool :=
  formalWarrantyPlaintiffRelievedFromDefending && relevantRightsToPreserve

def article189JudgmentEnforceableAgainstWarrantyPlaintiff
    (judgmentAgainstFormalWarrantor notifiedToPlaintiffInWarranty : Bool) : Bool :=
  judgmentAgainstFormalWarrantor && notifiedToPlaintiffInWarranty

/-- The warranty and principal applications share a revised protocol, trial
and judgment under the ordinary joinder route. -/
def article190JointTreatmentApplies (principalAndWarrantyApplications courtSeparatedThem : Bool) :
    Bool :=
  principalAndWarrantyApplications && !courtSeparatedThem

inductive Article191DisavowalStage where
  | duringProceeding
  | afterJudgment (broughtByOriginatingApplication : Bool)
  deriving Repr, DecidableEq

def article191DisavowalApplicationRequirementsMet (stage : Article191DisavowalStage)
    (partyActedPersonallyOrSpeciallyMandatedLawyerActed disavowedLawyerAndOtherPartiesNotified :
      Bool) : Bool :=
  partyActedPersonallyOrSpeciallyMandatedLawyerActed && disavowedLawyerAndOtherPartiesNotified &&
    match stage with
    | .duringProceeding => true
    | .afterJudgment originated => originated

def article191MaySeekRepudiation (actsExceededLawyersMandate : Bool) : Bool :=
  actsExceededLawyersMandate

def article191JudgmentExecutionStayed (courtOrderedStay : Bool) : Bool :=
  courtOrderedStay

def article191RepudiatedActsAnnulledAndPartiesRestored (disavowalUpheld : Bool) : Bool :=
  disavowalUpheld

inductive Article192LawyerDeparture where
  | withdrawal
  | death
  | professionalDisqualification
  | other
  deriving Repr, DecidableEq

def article192FormalNoticeRequired (beforeCaseTakenUnderAdvisement : Bool)
    (departure : Article192LawyerDeparture) : Bool :=
  beforeCaseTakenUnderAdvisement && departure != .other

def article192AnswerTimely (daysAfterFormalNotification : Nat) : Bool :=
  decide (daysAfterFormalNotification ≤ 10)

def article192PleadingOrJudgmentBarApplies (formalNoticeResponsePeriodOngoing : Bool) : Bool :=
  formalNoticeResponsePeriodOngoing

def article192MandateRevocationNotificationCompliant
    (otherPartiesAndClerkNotified intentionToAppointLawyerOrSelfRepresentStated : Bool) :
    Bool :=
  otherPartiesAndClerkNotified && intentionToAppointLawyerOrSelfRepresentStated

def article192SubstituteRepresentationStatementCompliant
    (otherPartiesAndClerkNotifiedWithoutDelay nameAndContactInformationStated : Bool) : Bool :=
  otherPartiesAndClerkNotifiedWithoutDelay && nameAndContactInformationStated

def article192ProceedingContinuesAsIfUnrepresented (partyDidNotAppointNewLawyer : Bool) : Bool :=
  partyDidNotAppointNewLawyer

inductive ContinuanceDefaultApplicant where
  | plaintiff
  | defendant
  deriving Repr, DecidableEq

inductive ContinuanceDefaultRequest where
  | setDownForJudgment
  | dismissApplication
  deriving Repr, DecidableEq

private def defaultRequestFor : ContinuanceDefaultApplicant → ContinuanceDefaultRequest
  | .plaintiff => .setDownForJudgment
  | .defendant => .dismissApplication

def article192OtherPartyMayRequestWithoutPriorNotice
    (unrepresentedPartyFailedProtocolOrRepresentationRules : Bool)
    (applicant : ContinuanceDefaultApplicant) : Option ContinuanceDefaultRequest :=
  if unrepresentedPartyFailedProtocolOrRepresentationRules then some (defaultRequestFor applicant)
  else none

inductive Article192DeemedInformationEvent where
  | otherLawyerDied
  | otherLawyerDisqualified
  | otherLawyerAppointedToIncompatiblePublicOffice
  deriving Repr, DecidableEq

def article192RepresentedPartyDeemedInformed (partyHasLawyer : Bool)
    (_event : Article192DeemedInformationEvent) : Bool :=
  partyHasLawyer

inductive Article193DisqualificationGround where
  | unremediedConflictOfInterest
  | disclosedOrLikelyToDiscloseConfidentialInformation
  | calledToTestifyOnEssentialFacts (seriousCause : Bool)
  | otherQualifyingGround
  deriving Repr, DecidableEq

def article193LawyerMayBeDisqualified (partyApplied : Bool)
    (ground : Article193DisqualificationGround) : Bool :=
  partyApplied &&
    match ground with
    | .unremediedConflictOfInterest | .disclosedOrLikelyToDiscloseConfidentialInformation |
      .otherQualifyingGround => true
    | .calledToTestifyOnEssentialFacts seriousCause => seriousCause

def article194PreDateWithdrawalPermitted
    (trialDateNotYetSet clientOtherPartiesAndClerkNotified : Bool) : Bool :=
  trialDateNotYetSet && clientOtherPartiesAndClerkNotified

def article194PostDateWithdrawalOrSubstitutionPermitted
    (trialDateSet courtAuthorized : Bool) : Bool :=
  trialDateSet && courtAuthorized

/-- The adjournment may last until each party appoints a new lawyer or
files a notice of intention to self-represent. -/
def article195CourtMayAdjournForRepresentationChange
    (jointApplicantsShareLawyer adjournmentAvoidsGenuineProblemsAndEnsuresJustice : Bool) :
    Bool :=
  jointApplicantsShareLawyer && adjournmentAvoidsGenuineProblemsAndEnsuresJustice

inductive Article196PartyChange where
  | statusOrCapacityChanged
  | functionsCeased
  | death
  deriving Repr, DecidableEq

/-- The change does not of itself delay the proceeding. If the court extends
time to permit continuance or a formal notice to continue, it specifies the stay. -/
def article196StayAfterTrialReadinessExtension (_change : Article196PartyChange)
    (courtExtendedStrictDeadlineForContinuanceOrFormalNotice : Bool)
    (stayPeriodSpecifiedByCourt : Period) : Option Period :=
  if courtExtendedStrictDeadlineForContinuanceOrFormalNotice then some stayPeriodSpecifiedByCourt
  else none

def article197LawyerMustNotifyOtherParties (_change : Article196PartyChange)
    (lawyerLearnedOfChangeConcerningRepresentedParty : Bool) : Bool :=
  lawyerLearnedOfChangeConcerningRepresentedParty

/-- Addresses pleadings affected by the notification while continuance
remains unresolved. Conservatory acts preserve the potential continuers' rights. -/
def article197PleadingEffective
    (filedBeforeNotification conservatoryToPreserveRightsOfPotentialContinuers : Bool) : Bool :=
  filedBeforeNotification || conservatoryToPreserveRightsOfPotentialContinuers

inductive Article198ContinuingPerson where
  | acquiredRequiredCapacityOrStatusAndInterestAfterPartyChange
  | successorToPartysFunctions
  | liquidatorOrHeirOfDeceasedParty
  | successorAcquiredDisputedRight
  deriving Repr, DecidableEq

def article198MayContinueProceeding (_person : Article198ContinuingPerson) : Bool :=
  true

def article199HeirsMustNotifyLiquidatorContacts
    (heirsAreParties liquidatorTookChargeOfSuccession : Bool) : Bool :=
  heirsAreParties && liquidatorTookChargeOfSuccession

/-- Applies to acts before notice or during the interval after notice and
before continuance by the liquidator. -/
def article199PleadingEffective
    (filedBeforeNotification courtInvalidatedOnLiquidatorsRequest : Bool) : Bool :=
  filedBeforeNotification && !courtInvalidatedOnLiquidatorsRequest

def article199ProceedingStayed
    (notifiedOfLiquidator liquidatorContinuedProceeding : Bool) : Bool :=
  notifiedOfLiquidator && !liquidatorContinuedProceeding

def article200ContinuanceNoticeCompliant
    (filedAtCourtOffice factsGivingRiseToContinuanceStated allPartiesNotified : Bool) : Bool :=
  filedAtCourtOffice && factsGivingRiseToContinuanceStated && allPartiesNotified

def article200ContinuanceContestationTimely (daysAfterNotice : Nat) : Bool :=
  decide (daysAfterNotice ≤ 10)

def article200ContinuanceDeemedAdmitted (validNotice tenDayPeriodExpired timelyContest : Bool) :
    Bool :=
  validNotice && tenDayPeriodExpired && !timelyContest

def article200PartyMayGiveFormalNoticeToContinue (interestedPersonsDidNotContinue : Bool) :
    Bool :=
  interestedPersonsDidNotContinue

def article200DefaultLikeRequestAvailable
    (personsFailedToContinueWithinTenDaysAfterFormalNotice : Bool)
    (applicant : ContinuanceDefaultApplicant) : Option ContinuanceDefaultRequest :=
  if personsFailedToContinueWithinTenDaysAfterFormalNotice then some (defaultRequestFor applicant)
  else none

def article201JudgeMustNotifyChiefWithoutDelay
    (judgeConsidersPartyMayHaveSeriousReasonsToQuestionImpartiality : Bool) : Bool :=
  judgeConsidersPartyMayHaveSeriousReasonsToQuestionImpartiality

def article201ChiefMustDesignateReplacementAndInformParties
    (judgeDeclaredImpartialityConcernToChief : Bool) : Bool :=
  judgeDeclaredImpartialityConcernToChief

def article201PartyStatementCompliant
    (seriousReasons statementMadeInWritingWithoutDelay notifiedJudgeAndOtherParty : Bool) : Bool :=
  seriousReasons && statementMadeInWritingWithoutDelay && notifiedJudgeAndOtherParty

def article201RecusationApplicationAvailable
    (statementValidlyNotified judgeDidNotWithdrawWithinTenDays rightWaived : Bool) : Bool :=
  statementValidlyNotified && judgeDidNotWithdrawWithinTenDays && !rightWaived

def article201RecusationDocumentMustBeFiled (statementOrOtherDocumentRelatingToRecusation :
    Bool) : Bool :=
  statementOrOtherDocumentRelatingToRecusation

end QuebecLaw.CivilProcedure
