namespace QuebecLaw.CivilProcedure

def article275WitnessMayClaimPayment (entitledToIndemnityAndAllowances defendantIsCallingParty : Bool) :
    Bool :=
  entitledToIndemnityAndAllowances && defendantIsCallingParty

def article275CertificateImmediatelyEnforceable
    (clerkCertifiedAttendanceAndAmountDue : Bool) : Bool :=
  clerkCertifiedAttendanceAndAmountDue

def article276CompetencePresumed (unableToRelateKnownFactsDueToAgeOrCondition : Bool) : Bool :=
  !unableToRelateKnownFactsDueToAgeOrCondition

def article277PreTestimonyRequirements
    (nameStated residenceStated safetyRisk courtDispensedAddress oathTaken : Bool) : Bool :=
  nameStated && (residenceStated || (safetyRisk && courtDispensedAddress)) && oathTaken

def article277OathRefusalIsRefusalToTestify (refusedOath : Bool) : Bool :=
  refusedOath

def article277OathRefusalConstitutesContempt (refusedOath refusalPersists : Bool) : Bool :=
  refusedOath && refusalPersists

def article278CourtProtectionApplies
    (witnessIntimidatedDuringTestimony orSubjectedToAbusiveExamination : Bool) : Bool :=
  witnessIntimidatedDuringTestimony || orSubjectedToAbusiveExamination

inductive RestrictionOnUnrepresentedExaminationGround where
  | qualifyingCriminalIndictmentOrderUndertakingOrRecognizance
  | qualifyingCivilProtectionOrder
  | qualifyingYouthProtectionApplicationAgreementOrDecision
  | courtFindsViolenceContext

def article278DirectExaminationMayBeRestricted
    (_ground : RestrictionOnUnrepresentedExaminationGround)
    (examinerUnrepresented targetOtherPartyOrChild : Bool) : Bool :=
  examinerUnrepresented && targetOtherPartyOrChild

def article278CourtMustOrderLawyerDesignation (directExaminationRestrictedUnderArticle278 : Bool) :
    Bool :=
  directExaminationRestrictedUnderArticle278

def article279OrdinaryExaminationRequirement
    (defendedProceeding examinedAtHearing otherPartiesPresentOrDulyCalled : Bool) : Bool :=
  !defendedProceeding || (examinedAtHearing && otherPartiesPresentOrDulyCalled)

def article279MayRequestWitnessIsolation (expert exceptionalCircumstances : Bool) : Bool :=
  !expert || exceptionalCircumstances

def article279WitnessMayBeExaminedAnew (examinedBeforeTrial partyRequested : Bool) : Bool :=
  examinedBeforeTrial && partyRequested

inductive ProtectedTestimonyRoute where
  | witness (courtAuthorized : Bool)
  | party (filedCertificateFromRecognizedVictimAssistanceOrganization : Bool)

def article279ProtectedTestimonyAvailable : ProtectedTestimonyRoute → Bool
  | .witness authorized => authorized
  | .party certificate => certificate

inductive ProtectedTestimonyChoice where
  | atDistance
  | withDeviceToAvoidSeeingPartyOrWitness

def article279ProtectedChoiceAvailable (_choice : ProtectedTestimonyChoice)
    (protectedTestimonyAvailable : Bool) : Bool :=
  protectedTestimonyAvailable

def article279AccompanimentAvailable (protectedTestimonyAvailable
    companionCanAssistOrReassureOrDogQualifiesWithHandlerIfApplicable : Bool) : Bool :=
  protectedTestimonyAvailable && companionCanAssistOrReassureOrDogQualifiesWithHandlerIfApplicable

def article279RemoteTechnologyRequirements
    (identifiableAndAudibleLive visibleLive courtAfterConsultationAllowsNoVideo : Bool) : Bool :=
  identifiableAndAudibleLive && (visibleLive || courtAfterConsultationAllowsNoVideo)

def article279CourtMayOrderInPerson (remoteTestimonyInsufficientForCredibilityAssessment : Bool) :
    Bool :=
  remoteTestimonyInsufficientForCredibilityAssessment

def article280DirectQuestionAllowed
    (askedByCallingPartyOrLawyer relevant leading witnessClearlyEvadesOrFavoursAnother
      witnessIsAdverseParty : Bool) : Bool :=
  askedByCallingPartyOrLawyer && relevant &&
    (!leading || witnessClearlyEvadesOrFavoursAnother || witnessIsAdverseParty)

def article280CrossExaminationAllowed
    (adverseInInterest directExaminationFinished relevantFact : Bool) : Bool :=
  adverseInInterest && directExaminationFinished && relevantFact

def article280ReexaminationAllowed
    (byCallingParty newFactFromCross orExplainsAnswerToOtherParty : Bool) : Bool :=
  byCallingParty && (newFactFromCross || orExplainsAnswerToOtherParty)

def article280CourtQuestionPermitted (useful evidenceRulesPermit : Bool) : Bool :=
  useful && evidenceRulesPermit

def article281CallingPartyMayAttackCredibility
    (provedContraryThroughOtherWitnesses leaveGranted priorInconsistentStatementProved
      witnessQuestionedFirst : Bool) : Bool :=
  provedContraryThroughOtherWitnesses ||
    (leaveGranted && priorInconsistentStatementProved && witnessQuestionedFirst)

def article282SpousalCommunicationProtected (madeBySpouse duringCommunityOfLife : Bool) : Bool :=
  madeBySpouse && duringCommunityOfLife

def article283PublicInterestNondisclosure
    (witnessIsPublicServant informationObtainedInFunctions disclosureContraryToPublicInterest
      supervisingMinisterOrDeputyAffidavitSubmittedForConsideration : Bool) : Bool :=
  witnessIsPublicServant && informationObtainedInFunctions && disclosureContraryToPublicInterest &&
    supervisingMinisterOrDeputyAffidavitSubmittedForConsideration

def article284ProfessionalSecrecyBarsCompulsion
    (wouldViolateProfessionalSecrecy charterSection9Allows : Bool) : Bool :=
  wouldViolateProfessionalSecrecy && !charterSection9Allows

def article284CourtEnsuresSecrecyOnOwnInitiative : Bool := true

def article285IncriminationAloneJustifiesRefusal : Bool := false

inductive ProceedingUsingWitnessAnswer where
  | perjuryProsecution
  | contradictoryTestimonyProsecution
  | other

def article285AnswerUsableAgainstWitness :
    ProceedingUsingWitnessAnswer → Bool
  | .perjuryProsecution | .contradictoryTestimonyProsecution => true
  | .other => false

def article286WitnessMustProduce
    (possessesRelevantDocumentOrEvidence productionRequested : Bool) : Bool :=
  possessesRelevantDocumentOrEvidence && productionRequested

def article286CopyHasOriginalProbativeForce (madeAndCertifiedTrueByClerk : Bool) : Bool :=
  madeAndCertifiedTrueByClerk

def article287CourtMayOrderProduction
    (partyPossessesRealEvidence witnessCalledToIdentify : Bool) : Bool :=
  partyPossessesRealEvidence && witnessCalledToIdentify

def article287EvidenceDeemedIdentified
    (productionOrderDisobeyed courtRelievedDefaultBeforeJudgment : Bool) : Bool :=
  productionOrderDisobeyed && !courtRelievedDefaultBeforeJudgment

def article288RefusalConstitutesContempt
    (refusedToAnswerWithoutValidCause possessesRelevantEvidence
      refusedToProduceOrMakeEvidenceAvailable : Bool) : Bool :=
  refusedToAnswerWithoutValidCause ||
    (possessesRelevantEvidence && refusedToProduceOrMakeEvidenceAvailable)

def article289ReattendanceRequired (couldNotFinishOnFirstDay : Bool) : Bool :=
  couldNotFinishOnFirstDay

def article289ReattendanceDay (nextWorkingDay : Nat) (courtSpecifiedDay : Option Nat) : Nat :=
  courtSpecifiedDay.getD nextWorkingDay

def article289FailureToAttendSanctionsApply
    (withdrewWithoutLeave failedToReattend : Bool) : Bool :=
  withdrewWithoutLeave || failedToReattend

def article290SupportPersonPermitted
    (courtHearingMinorOrIncapableAdult companionCanAssistOrReassure : Bool) : Bool :=
  courtHearingMinorOrIncapableAdult && companionCanAssistOrReassure

inductive ProtectedExaminationLocation where
  | courtroom
  | chambers
  | adultResidenceConfinementOrOtherSuitablePlace
      (incapableAdult interestRequires partiesAdvised : Bool)

def article291LocationPermitted : ProtectedExaminationLocation → Bool
  | .courtroom | .chambers => true
  | .adultResidenceConfinementOrOtherSuitablePlace adult interest notice =>
    adult && interest && notice

def article291PartiesMayBeExcluded (circumstancesRequire partiesAdvised : Bool) : Bool :=
  circumstancesRequire && partiesAdvised

def article291AttendanceRequirements
    (outsideCourtroom clerkPresent represented protectedPersonsLawyerPresent
      otherPartiesLawyersPresent judgeGaveReasonsForExclusion : Bool) : Bool :=
  (!outsideCourtroom || (clerkPresent && (!represented || protectedPersonsLawyerPresent))) &&
    (otherPartiesLawyersPresent || judgeGaveReasonsForExclusion)

def article291DepositionRequirements
    (recorded partiesRequestedCopy transmittedToParties : Bool) : Bool :=
  recorded && (!partiesRequestedCopy || transmittedToParties)

def article292AffidavitAvailable (onlyProvesSecondaryFact previouslyNotifiedOtherParties : Bool) :
    Bool :=
  onlyProvesSecondaryFact && previouslyNotifiedOtherParties

inductive WrittenWitnessResponse where
  | requireWitnessAtEvidenceStage
  | examineOutsideCourtPresence

def article292OtherPartyResponseAvailable (route : WrittenWitnessResponse)
    (beforeScheduledTrialDate courtAuthorized : Bool) : Bool :=
  beforeScheduledTrialDate &&
    match route with
    | .requireWitnessAtEvidenceStage => true
    | .examineOutsideCourtPresence => courtAuthorized

def article293ReportStandsInLieuOfTestimony : Bool := true

def article293ExpertReportAdmissible
    (disclosedAndFiledWithinLimits madeAvailableAlternativelyInTimeToReactAndAssessAttendance
      courtGrantedLeave : Bool) : Bool :=
  disclosedAndFiledWithinLimits || madeAvailableAlternativelyInTimeToReactAndAssessAttendance ||
    courtGrantedLeave

inductive ExpertExaminationPurpose where
  | clarifyReport
  | opinionOnNewTrialEvidence
  | otherPurpose (courtAuthorized : Bool)

def article294ExaminingOwnJointOrCourtExpertAllowed : ExpertExaminationPurpose → Bool
  | .clarifyReport | .opinionOnNewTrialEvidence => true
  | .otherPurpose allowed => allowed

def article294CrossExaminationOfAnotherPartysExpertAllowed (adverseInInterest : Bool) : Bool :=
  adverseInInterest

inductive ExpertReportObjection where
  | irregularity
  | substantialError
  | bias

def article294TrialObjectionAllowed (_objection : ExpertReportObjection)
    (unableToDiscoverBeforeTrialDespiteDiligence : Bool) : Bool :=
  unableToDiscoverBeforeTrialDespiteDiligence

end QuebecLaw.CivilProcedure
