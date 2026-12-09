namespace QuebecLaw.CivilProcedure

def article17MayAffectPartyRights (actionAffectsPartyRights partyHeard partyDulyCalled : Bool) :
    Bool :=
  !actionAffectsPartyRights || partyHeard || partyDulyCalled

inductive Article17Stage where
  | proceedingsThroughJudgment
  | executionOfJudgment
  deriving Repr, DecidableEq

def article17CourtMustUpholdAdversarialPrinciple (_stage : Article17Stage)
    (contentiousMatter : Bool) : Bool :=
  contentiousMatter

def article17MayRelyOnGround (partiesHadOpportunityToDebate : Bool) : Bool :=
  partiesHadOpportunityToDebate

inductive Article18PartyStep where
  | action
  | pleadingIncludingFormOfDefence
  | meansOfProof
  deriving Repr, DecidableEq

def article18PartyStepCompliant (_step : Article18PartyStep)
    (costAndTimeProportionateToNatureComplexityAndPurpose : Bool) : Bool :=
  costAndTimeProportionateToNatureComplexityAndPurpose

def article18JudicialManagementCompliant (actOrMeasureProportionate
    properAdministrationOfJusticeConsidered : Bool) : Bool :=
  actOrMeasureProportionate && properAdministrationOfJusticeConsidered

def article19PartyControlWithinRules (subjectToCourtsManagementAndOrderlyConduct
    principlesObjectivesRulesAndDeadlinesRespected : Bool) : Bool :=
  subjectToCourtsManagementAndOrderlyConduct && principlesObjectivesRulesAndDeadlinesRespected

def article19LitigationConductCompliant (confinedToWhatResolvesDispute intentToPrejudice
    excessiveOrUnreasonableConduct : Bool) : Bool :=
  confinedToWhatResolvesDispute && !intentToPrejudice && !excessiveOrUnreasonableConduct

inductive Article19ResolutionRoute where
  | agreedPrivateDisputePreventionAndResolution
  | agreedJudicialConciliation
  | otherTermination
  deriving Repr, DecidableEq

def article19RoutesAvailableDuringProceedings : List Article19ResolutionRoute :=
  [.agreedPrivateDisputePreventionAndResolution, .agreedJudicialConciliation, .otherTermination]

def article20CooperationCompliant (mutualInformationForFairDebateOngoing
    relevantEvidencePreserved : Bool) : Bool :=
  mutualInformationForFairDebateOngoing && relevantEvidencePreserved

def article20TimelyDisclosureCompliant (factsUnderlyingContentionsDisclosed
    intendedEvidenceDisclosed timingUnderCodeOrProtocolMet : Bool) : Bool :=
  factsUnderlyingContentionsDisclosed && intendedEvidenceDisclosed && timingUnderCodeOrProtocolMet

def article21CalledWitnessComplied (appeared testified toldTruth : Bool) : Bool :=
  appeared && testified && toldTruth

structure Article21WitnessInformation where
  callerInformedOfReason : Bool
  callerInformedOfSubject : Bool
  callerInformedOfProceedingConduct : Bool
  presenceStillRequired : Bool
  informedWithoutDelayIfExcused : Bool
  deriving Repr

def article21WitnessInformationCompliant (facts : Article21WitnessInformation) : Bool :=
  facts.callerInformedOfReason && facts.callerInformedOfSubject &&
    facts.callerInformedOfProceedingConduct &&
    (facts.presenceStillRequired || facts.informedWithoutDelayIfExcused)

inductive Article22ExpertAppointment where
  | singleParty
  | joint
  | court
  deriving Repr, DecidableEq

def article22ExpertMissionCompliant (_appointment : Article22ExpertAppointment)
    (_contentiousMatter : Bool) (enlightensCourt courtMissionOverridesPartiesInterests
      objective impartial thorough : Bool) : Bool :=
  enlightensCourt && courtMissionOverridesPartiesInterests && objective && impartial && thorough

def article23SelfRepresentationAvailable (naturalPerson followsCodeAndRegulatoryProcedure : Bool) :
    Bool :=
  naturalPerson && followsCodeAndRegulatoryProcedure

inductive Article24OathUndertaking where
  | tellTruth
  | performFunctionImpartiallyAndCompetently
  deriving Repr, DecidableEq

def article24OathUndertakings : List Article24OathUndertaking :=
  [.tellTruth, .performFunctionImpartiallyAndCompetently]

inductive Article24OathRecipient where
  | judge
  | clerk
  | otherLegallyAuthorizedPerson
  | unauthorizedPerson
  deriving Repr, DecidableEq

def article24OathRequired (requiredByLaw courtDeemsNecessaryInInterestsOfJustice : Bool) : Bool :=
  requiredByLaw || courtDeemsNecessaryInInterestsOfJustice

def article24ValidRecipient (recipient : Article24OathRecipient) : Bool :=
  recipient != .unauthorizedPerson

inductive Article25CodePurpose where
  | facilitateDisputeResolution
  | bringOutAndGiveEffectToSubstantiveLaw
  deriving Repr, DecidableEq

def article25Purposes : List Article25CodePurpose :=
  [.facilitateDisputeResolution, .bringOutAndGiveEffectToSubstantiveLaw]

def article25FailureDoesNotBarDecision (publicOrderRule remediedInTime : Bool) : Bool :=
  !publicOrderRule && remediedInTime

def article25AlternativeProcedurePermitted (noSpecificProcedureForRight
    compatibleWithCodeRules : Bool) : Bool :=
  noSpecificProcedureForRight && compatibleWithCodeRules

def article26PreferTechnology (appropriate availableToParties availableToCourt
    compatibleWithCourtsTechnologicalEnvironment : Bool) : Bool :=
  appropriate && availableToParties && availableToCourt &&
    compatibleWithCourtsTechnologicalEnvironment

def article26CourtMayUseTechnology (suitableAvailableMeans : Bool) : Bool :=
  suitableAvailableMeans

def article26CourtMayOrderTechnology (suitableAvailableMeans interestsOfJusticeRequire : Bool) :
    Bool :=
  suitableAvailableMeans && interestsOfJusticeRequire

inductive Article26AttendanceSetting where
  | hearing
  | conference
  | examination
  deriving Repr, DecidableEq

def article26CourtMayRequireInPerson (_setting : Article26AttendanceSetting)
    (_partiesAgreeOtherwise : Bool) (courtConsidersNecessary : Bool) : Bool :=
  courtConsidersNecessary

inductive Article27EmergencyGround where
  | governmentDeclaredEmergency
  | practicalImpossibilityOfComplyingWithCode
  | practicalImpossibilityOfUsingMeansOfCommunication
  | none
  deriving Repr, DecidableEq

inductive Article27Period where
  | prescription
  | procedural
  deriving Repr, DecidableEq

inductive Article27Measure where
  | suspendOrExtend (period : Article27Period) (specifiedTime : Bool)
  | authorizeAnotherMeans (mannerSpecified : Bool)
  deriving Repr, DecidableEq

def article27MeasureAuthorized (jointDecisionOfChiefJusticeAndJusticeMinister : Bool)
    (ground : Article27EmergencyGround) (measure : Article27Measure) : Bool :=
  jointDecisionOfChiefJusticeAndJusticeMinister && ground != .none &&
    match measure with
    | .suspendOrExtend _ specified | .authorizeAnotherMeans specified => specified

def article27JointDecisionEffectiveImmediately (authorizedJointDecision : Bool) : Bool :=
  authorizedJointDecision

def article27GazetteDutyDischarged (publishedInGazetteOfficielle withoutDelay : Bool) : Bool :=
  publishedInGazetteOfficielle && withoutDelay

end QuebecLaw.CivilProcedure
