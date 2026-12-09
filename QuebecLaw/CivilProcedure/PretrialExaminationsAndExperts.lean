namespace QuebecLaw.CivilProcedure

def article220SettlementProcedureCompliant (transactionReached inCourtsPresence
    noticeFiledWithoutDelay : Bool) : Bool :=
  transactionReached && (inCourtsPresence || noticeFiledWithoutDelay)

inductive Article221ExaminationSubject where
  | relevantFactsAndSupportingEvidence
  | documentaryDisclosure
  | other
  deriving Repr, DecidableEq

inductive Article221Examinee where
  | party
  | representativeAgentOrEmployee
  | victimOrPersonInvolved (partyCivilLiabilityAtIssue : Bool)
  | personWhosePropertyPartyAdministers
  | nomineePrincipalOrSourceOfPartysRights
  | other
  deriving Repr, DecidableEq

def article221ExamineeEligible (examinee : Article221Examinee)
    (minorOrIncapableAdult personAndOtherPartyConsent judicialAuthorizationConditionsMet : Bool) :
    Bool :=
  (!minorOrIncapableAdult || judicialAuthorizationConditionsMet) &&
    match examinee with
    | .party | .representativeAgentOrEmployee | .personWhosePropertyPartyAdministers
    | .nomineePrincipalOrSourceOfPartysRights => true
    | .victimOrPersonInvolved true => true
    | _ => personAndOtherPartyConsent || judicialAuthorizationConditionsMet

def article221ScopeAndProtocolCompliant (subject : Article221ExaminationSubject)
    (providedInProtocol followsTermsNumberAndLength : Bool) : Bool :=
  subject != .other && providedInProtocol && followsTermsNumberAndLength

def article221MayDecideDisclosureUndertakingOnRecord
    (undertakingForOrAtPretrialExamination : Bool) : Bool :=
  undertakingForOrAtPretrialExamination

def article222MayCallAffiant (partySubmittedTestimonialEvidenceByAffidavit : Bool) : Bool :=
  partySubmittedTestimonialEvidenceByAffidavit

def article222QuestionPermitted (factAttestedOrOtherwiseRelevant : Bool) : Bool :=
  factAttestedOrOtherwiseRelevant

def article222AffidavitRejected (properlyCalled affiantAttended : Bool) : Bool :=
  properlyCalled && !affiantAttended

def article223WrittenExaminationCompliant (relevantFacts dulyNotified
    directedToOtherParty eligibleOtherExaminee otherPartyInformedBeforeNotification
    periodAtLeastFifteenDays periodAtMostOneMonth : Bool) : Bool :=
  relevantFacts && dulyNotified &&
    (directedToOtherParty || (eligibleOtherExaminee && otherPartyInformedBeforeNotification)) &&
    periodAtLeastFifteenDays && periodAtMostOneMonth

def article223SilenceMayBeAdmission (clearAndSpecificQuestion noAnswer : Bool) : Bool :=
  clearAndSpecificQuestion && noAnswer

def article223ObjectionMayBeDecidedOnRecord (relatesToWrittenExamination : Bool) : Bool :=
  relatesToWrittenExamination

def article223FilingCompliant (examinationAndAnswersFiledByEitherParty : Bool) : Bool :=
  examinationAndAnswersFiledByEitherParty

def article224AnswersCompliant (written sworn signed directCategoricalAndSpecific : Bool) : Bool :=
  written && sworn && signed && directCategoricalAndSpecific

def article224DeficientAnswersMayBeRejectedWithFactsHeldProved (answersCompliant : Bool) : Bool :=
  !answersCompliant

def article224OrganizationalAnswersAuthorized (byAuthorizedDirectorOfficerOrEmployee
    determinedBySpecialResolution : Bool) : Bool :=
  byAuthorizedDirectorOfficerOrEmployee || determinedBySpecialResolution

inductive Article225Question where
  | examination
  | additionalNecessaryAndRelevantCourtQuestion
  deriving Repr, DecidableEq

def article225FactsHeldProvedAgainstExaminee (_question : Article225Question)
    (unanswered relievedFromDefault : Bool) : Bool :=
  unanswered && !relievedFromDefault

def article225CourtMayRelieveDefault (validCause : Bool) : Bool :=
  validCause

def article226OralExaminationNoticeCompliant (daysInAdvance : Nat)
    (reasonNatureSubjectTimeAndPlaceSpecified : Bool) : Bool :=
  decide (5 ≤ daysInAdvance) && reasonNatureSubjectTimeAndPlaceSpecified

def article226ProcedureWithoutAgreementCompliant (agreementReached subpoenaServed : Bool)
    (daysBeforeExamination : Nat) (subpoenaSpecifiesDateAndPlace : Bool) : Bool :=
  agreementReached ||
    (subpoenaServed && decide (5 ≤ daysBeforeExamination) && subpoenaSpecifiesDateAndPlace)

def article226MeasuresAgainstConfrontationRequired
    (applicationFoundedOnInjuriousActOrOmissionAlsoIndictable victimConsented : Bool) : Bool :=
  applicationFoundedOnInjuriousActOrOmissionAlsoIndictable && !victimConsented

def article227DepositionCompliant (trialTestimonyRulesFollowed recorded recordingWaivedByParties :
    Bool) : Bool :=
  trialTestimonyRulesFollowed && (recorded || recordingWaivedByParties)

inductive Article227ExaminingPartyProduction where
  | entireDeposition
  | excerpts
  | noProduction
  deriving Repr, DecidableEq

def article227ProductionChoices : List Article227ExaminingPartyProduction :=
  [.entireDeposition, .excerpts, .noProduction]

def article227AnotherPartyMaySeekProduction (excerptInseparableFromProducedExcerpt : Bool) : Bool :=
  excerptInseparableFromProducedExcerpt

inductive Article228Objection where
  | witnessCannotBeCompelled
  | fundamentalRights
  | presumedIrrelevanceInSexualOrSpousalViolenceMatter
  | substantialLegitimateInterest
  | ordinaryRelevanceOrOther
  deriving Repr, DecidableEq

def article228AnticipatedObjectionMayBeSubmitted (beforeExamination : Bool) : Bool :=
  beforeExamination

def article228MayRefrainFromAnswering (objection : Article228Objection) : Bool :=
  objection != .ordinaryRelevanceOrOther

def article228ProtectedObjectionTimely (objection : Article228Objection) (days : Nat) : Bool :=
  article228MayRefrainFromAnswering objection && decide (days ≤ 5)

def article228OrdinaryObjectionProcedureCompliant (objection : Article228Objection)
    (examinationContinuesAndWitnessAnswers recordedForTrial submittedForImmediateDecision : Bool) :
    Bool :=
  objection == .ordinaryRelevanceOrOther && examinationContinuesAndWitnessAnswers &&
    (recordedForTrial || submittedForImmediateDecision)

def article228ObjectionMayBeDecidedOnRecord : Bool :=
  true

def article229PretrialExaminationValueGate (amountOrClaimedPropertyValue : Option Nat) : Bool :=
  match amountOrClaimedPropertyValue with
  | some value => decide (50000 ≤ value)
  | none => true

def article229ShorterLimitApplies (familyMatter : Bool) (valueInDispute : Option Nat) : Bool :=
  familyMatter || valueInDispute.any (fun value => decide (value < 100000))

def article229DurationPermitted (shorterLimit partiesAgreedExtensionDuringExamination
    courtAuthorizedExtension : Bool) (durationMinutes : Nat) : Bool :=
  let ordinaryLimit := if shorterLimit then 180 else 300
  let agreedLimit := if shorterLimit then 240 else 420
  decide (durationMinutes ≤ ordinaryLimit) ||
    (partiesAgreedExtensionDuringExamination && decide (durationMinutes ≤ agreedLimit)) ||
    courtAuthorizedExtension

def article230CourtMayTerminateAndRuleOnCosts (requested courtConsidersExcessiveOrUnnecessary :
    Bool) : Bool :=
  requested && courtConsidersExcessiveOrUnnecessary

inductive Article231ExpertSubject where
  | personalIntegrityStatusCapacityOrAdaptation
  | factualOrRealEvidence
  | accountsOrOtherData
  | liquidationOrPartition
  | stateOrSituationOfPremisesOrThings
  deriving Repr, DecidableEq

def article231ExpertEvidenceWithinMission (_subject : Article231ExpertSubject)
    (qualifiedInSubject illuminatesAndAssistsAssessment considersFactsOfDispute : Bool) : Bool :=
  qualifiedInSubject && illuminatesAndAssistsAssessment && considersFactsOfDispute

def article232ExpertAgreementTimely (atProtocolStage beforeCaseReadyForTrial courtAuthorized : Bool) :
    Bool :=
  atProtocolStage || (beforeCaseReadyForTrial && courtAuthorized)

def article232OpinionCountPermitted (opinionsPerAreaOrMatter : Nat)
    (courtAuthorizedForComplexityImportanceOrStateOfKnowledge : Bool) : Bool :=
  decide (opinionsPerAreaOrMatter ≤ 1) || courtAuthorizedForComplexityImportanceOrStateOfKnowledge

structure Article233JointExpertTerms where
  parametersAgreed : Bool
  expertAgreed : Bool
  feeAgreed : Bool
  paymentMethodAgreed : Bool
  deriving Repr

def article233CourtResolvesDisagreement (terms : Article233JointExpertTerms) : Bool :=
  !(terms.parametersAgreed && terms.expertAgreed && terms.feeAgreed && terms.paymentMethodAgreed)

def article233JointExpertMayRequireBeforeReportDeposit (jointExpert : Bool) : Bool :=
  jointExpert

def article233SolidaryActionForFeesAvailable (jointExpert depositRequired : Bool) : Bool :=
  jointExpert && !depositRequired

def article234CourtMayAppoint (necessaryToDecideDispute qualifiedExperts : Bool) : Bool :=
  necessaryToDecideDispute && qualifiedExperts

structure Article234Order where
  definesMission : Bool
  providesNecessaryInstructions : Bool
  setsReportDeadline : Bool
  addressesFeeAndPayment : Bool
  notifiedToExpertWithoutDelay : Bool
  deriving Repr

def article234OrderRequirementsMet (order : Article234Order) : Bool :=
  order.definesMission && order.providesNecessaryInstructions && order.setsReportDeadline &&
    order.addressesFeeAndPayment && order.notifiedToExpertWithoutDelay

def article235ExpertOutputCompliant (bailiff opinionOnSubmittedPoints ascertainmentMade : Bool) :
    Bool :=
  if bailiff then ascertainmentMade else opinionOnSubmittedPoints

def article235InformationAndDeadlinesCompliant (informationRequested
    courtAndPartiesInformedOfQualificationsProgressAndPartyInstructions deadlinesMet : Bool) :
    Bool :=
  (!informationRequested || courtAndPartiesInformedOfQualificationsProgressAndPartyInstructions) &&
    deadlinesMet

def article235DirectiveRequestCompliant (necessaryForMission notifiedToParties : Bool) : Bool :=
  necessaryForMission && notifiedToParties

def article235MayRequireOath (noProfessionalOath requestedByPartiesOrCourt : Bool) : Bool :=
  noProfessionalOath && requestedByPartiesOrCourt

def article235ModelDeclarationCompliant (ministerialModelSignedAndAttached : Bool) : Bool :=
  ministerialModelSignedAndAttached

inductive Article236EvidenceGathering where
  | examineDocumentOrThing
  | visitPremises
  | takeSwornTestimony (courtAuthorized : Bool)
  deriving Repr, DecidableEq

def article236CourtAppointedExpertMayGather (neededForMission : Bool)
    (act : Article236EvidenceGathering) : Bool :=
  neededForMission &&
    match act with
    | .takeSwornTestimony authorized => authorized
    | _ => true

def article236TestimonyHandledProperly (preserved originAndIntegrityCertified : Bool) : Bool :=
  preserved && originAndIntegrityCertified

def article236OperationalNoticeCompliant (days : Nat) (whenAndWhereSpecified : Bool) : Bool :=
  decide (5 ≤ days) && whenAndWhereSpecified

def article237ReplacementOrDisavowalAvailable (courtInitiativeOrPartyRequest
    lacksRequiredQualifications seriouslyRemiss : Bool) : Bool :=
  courtInitiativeOrPartyRequest && (lacksRequiredQualifications || seriouslyRemiss)

end QuebecLaw.CivilProcedure
