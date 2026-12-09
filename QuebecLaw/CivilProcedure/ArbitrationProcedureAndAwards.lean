namespace QuebecLaw.CivilProcedure

def article631CommencementDate (notifiedInAccordanceWithCode noticeSubmitsDisputeAndSpecifiesSubject :
    Bool) (notificationDate : Date) : Option Date :=
  if notifiedInAccordanceWithCode && noticeSubmitsDisputeAndSpecifiesSubject then some notificationDate
  else none

def article632ProcedureMeetsPrinciples (adversarialPrincipleObserved proportionate : Bool) : Bool :=
  adversarialPrincipleObserved && proportionate

inductive ArbitratorExpressPower where
  | administerOaths
  | appointExpert
  | ruleOnOwnJurisdiction
  deriving Repr, DecidableEq

def article632IllustrativePowers : List ArbitratorExpressPower :=
  [.administerOaths, .appointExpert, .ruleOnOwnJurisdiction]

def article632JurisdictionReviewRequestTimely (advisedOfJurisdictionDecision : Bool)
    (daysAfterAdvice : Nat) : Bool :=
  advisedOfJurisdictionDecision && decide (daysAfterAdvice ≤ 30)

/-- Applies to a court decision recognizing the arbitrator's jurisdiction. -/
def article632RecognitionOfJurisdictionAppealable : Bool := false

def article632MayContinueAndMakeAwardWhileCourtSeized (courtHasRuled : Bool) : Bool :=
  !courtHasRuled

inductive ArbitrationHearingMode where
  | oralHearing
  | onRecordByAgreement
  deriving Repr, DecidableEq

/-- Written submissions are available in either mode. -/
def article633HearingMode (partiesAgreedToDecisionOnRecord : Bool) : ArbitrationHearingMode :=
  if partiesAgreedToDecisionOnRecord then .onRecordByAgreement else .oralHearing

structure ArbitrationEvidenceCommunicationFacts where
  anyOrderedContentionsAndExhibitsDisclosedAsRequired : Bool
  expertReportsAndOtherMaterialsToBeReliedOnSentToParties : Bool
  partiesAdvisedOfHearingAndApplicableInspectionOrVisitDates : Bool
  witnessesCalledHeardAndIndemnifiedUnderTrialRules : Bool
  deriving Repr

def ArbitrationEvidenceCommunicationFacts.article633RequirementsMet
    (facts : ArbitrationEvidenceCommunicationFacts) : Bool :=
  facts.anyOrderedContentionsAndExhibitsDisclosedAsRequired &&
    facts.expertReportsAndOtherMaterialsToBeReliedOnSentToParties &&
    facts.partiesAdvisedOfHearingAndApplicableInspectionOrVisitDates &&
    facts.witnessesCalledHeardAndIndemnifiedUnderTrialRules

def article634MaySeekCourtEvidenceAssistance (requestByArbitrator
    requestByPartyWithArbitratorsLeave : Bool) : Bool :=
  requestByArbitrator || requestByPartyWithArbitratorsLeave

def article634WitnessCompulsionGroundMet
    (witnessRefusedAttendanceAnswerOrPhysicalEvidenceInPossession validReasonForRefusal : Bool) :
    Bool :=
  witnessRefusedAttendanceAnswerOrPhysicalEvidenceInPossession && !validReasonForRefusal

inductive ArbitrationPartyDefaultEffect where
  | noContinuationRuleEstablished
  | arbitratorMayContinueAfterRecordingDefault
  | arbitrationEnds
  deriving Repr, DecidableEq

def article635DefaultEffect (qualifyingDefaultRecorded
    initiatingPartyFailedToStateContentions otherPartyObjectsToTermination : Bool) :
    ArbitrationPartyDefaultEffect :=
  if initiatingPartyFailedToStateContentions && !otherPartyObjectsToTermination then .arbitrationEnds
  else if qualifyingDefaultRecorded then .arbitratorMayContinueAfterRecordingDefault
  else .noContinuationRuleEstablished

def article636IncidentalDecisionRequirementsMet
    (immediateOrAsSoonAsPossible inWriting signed : Bool) : Bool :=
  immediateOrAsSoonAsPossible && (!inWriting || signed)

def article636PanelDecisionMadeByMajority (totalArbitrators votesForDecision : Nat) : Bool :=
  decide (votesForDecision ≤ totalArbitrators ∧ totalArbitrators < 2 * votesForDecision)

def article636OneArbitratorMayDecideProcedure
    (proceduralQuestion partiesOrAllOtherArbitratorsAuthorized : Bool) : Bool :=
  proceduralQuestion && partiesOrAllOtherArbitratorsAuthorized

def article637FeesAndExpensesBorneEqually (agreementOrArbitratorsDecisionProvidesOtherwise : Bool) :
    Bool :=
  !agreementOrArbitratorsDecisionProvidesOtherwise

def article638ArbitratorMayOrderProvisionalOrSafeguardMeasure (partyRequested : Bool) : Bool :=
  partyRequested

def article638MayRequireSuretyshipForCostsAndPrejudice (necessary : Bool) : Bool := necessary

inductive ArbitrationInterimMeasureBindingEffect where
  | bindingBetweenPartiesAndEligibleForHomologation
  | bindingBetweenPartiesAndNotEligibleForHomologation
  deriving Repr, DecidableEq

def article638Effect : ArbitrationInterimMeasureBindingEffect :=
  .bindingBetweenPartiesAndEligibleForHomologation

def article639UrgentOrderWithinAuthority (urgent : Bool) (periodInDays : Nat) : Bool :=
  urgent && decide (periodInDays ≤ 20)

def article639SuretyshipRequired (arbitratorConsidersInappropriateOrUseless : Bool) : Bool :=
  !arbitratorConsidersInappropriateOrUseless

def article639OrderNoticeRequirementsMet (otherPartyNotifiedAsSoonAsIssued
    allEvidenceAttached : Bool) : Bool :=
  otherPartyNotifiedAsSoonAsIssued && allEvidenceAttached

def article639Effect : ArbitrationInterimMeasureBindingEffect :=
  .bindingBetweenPartiesAndNotEligibleForHomologation

def article640MaterialChangeMustBeDisclosedWithoutDelay
    (materialChangeInCircumstancesUnderlyingInterimRelief : Bool) : Bool :=
  materialChangeInCircumstancesUnderlyingInterimRelief

def article640ArbitratorMayAlterStayOrRevoke (onPartiesRequest
    exceptionalCircumstances ownInitiativeRepresentationsInvited : Bool) : Bool :=
  onPartiesRequest || (exceptionalCircumstances && ownInitiativeRepresentationsInvited)

def article641MayAwardReparationAndCosts (duringArbitration
    arbitratorDeterminedMeasureOrOrderShouldNotHaveBeenGranted prejudiceOrCostsCaused : Bool) :
    Bool :=
  duringArbitration && arbitratorDeterminedMeasureOrOrderShouldNotHaveBeenGranted &&
    prejudiceOrCostsCaused

structure ArbitrationAwardFormFacts where
  writtenAndReasoned : Bool
  statedDateAndPlace : Bool
  allRequiredSignaturesPresentOrQualifyingRefusalOrInabilityRecordedByOthers : Bool
  panelMajorityReachedWhereRequired : Bool
  deriving Repr

def ArbitrationAwardFormFacts.article642RequirementsMet (facts : ArbitrationAwardFormFacts) :
    Bool :=
  facts.writtenAndReasoned && facts.statedDateAndPlace &&
    facts.allRequiredSignaturesPresentOrQualifyingRefusalOrInabilityRecordedByOthers &&
    facts.panelMajorityReachedWhereRequired

/-- The ordinary period is measured from the matter being taken under advisement. -/
def article642OrdinaryAwardDeadlineInMonths : Nat := 3

inductive ArbitrationDeadlineAdjustmentRoute where
  | partyAgreement
  | courtOnPartyOrArbitratorRequest
  | noRouteEstablished
  deriving Repr, DecidableEq

def article642DeadlineAdjustmentRoute (partiesAgree partyOrArbitratorRequestedCourtAdjustment :
    Bool) : ArbitrationDeadlineAdjustmentRoute :=
  if partiesAgree then .partyAgreement
  else if partyOrArbitratorRequestedCourtAdjustment then .courtOnPartyOrArbitratorRequest
  else .noRouteEstablished

def article642CourtDeadlineAdjustmentAppealable : Bool := false

def article642RecordSettlementInAward (partiesSettledTheDispute : Bool) : Bool :=
  partiesSettledTheDispute

/-- A complying award binds the parties and is deemed made at its stated date and place. -/
def article642AwardMustBeNotifiedWithoutDelay (awardMade : Bool) : Bool := awardMade

def article643OwnInitiativeClericalCorrectionTimely (clericalError : Bool) (daysAfterAwardDate : Nat) :
    Bool :=
  clericalError && decide (daysAfterAwardDate ≤ 30)

inductive AwardFollowUpRequest where
  | correctClericalError
  | supplementOmittedIssue
  | interpretSpecificPassage (otherPartyConsented : Bool)
  deriving Repr, DecidableEq

def article643PartyRequestPermitted (request : AwardFollowUpRequest) (daysAfterReceivingAward : Nat) :
    Bool :=
  decide (daysAfterReceivingAward ≤ 30) &&
    match request with
    | .correctClericalError | .supplementOmittedIssue => true
    | .interpretSpecificPassage consented => consented

def article643DecisionDeadlineFromRequestInMonths : Nat := 2

def article643MayAskCourtForSafeguardOrder (decisionPeriodExpired followUpDecisionMade : Bool) :
    Bool :=
  decisionPeriodExpired && !followUpDecisionMade

def article643CourtSafeguardDecisionAppealable : Bool := false

/-- Stating conclusions and reasons in the award does not breach the two secrecy duties. -/
def article644ConfidentialityAndDeliberativeSecrecyPreserved
    (disclosureViolatesConfidentialityOrDeliberativeSecrecy : Bool) : Bool :=
  !disclosureViolatesConfidentialityOrDeliberativeSecrecy

def article645HomologatedAwardHasJudgmentEffect (courtHomologated : Bool) : Bool :=
  courtHomologated

def article645CourtMayReviewMeritsOnHomologation : Bool := false

def article645CourtMayStayHomologationDecision (correctionSupplementOrInterpretationRequested :
    Bool) : Bool :=
  correctionSupplementOrInterpretationRequested

def article645CourtMayRequireSuretyship (decisionStayedForArbitratorFollowUp
    homologationApplicantRequestedSuretyship : Bool) : Bool :=
  decisionStayedForArbitratorFollowUp && homologationApplicantRequestedSuretyship

inductive ArbitrationHomologationObjection where
  | partyLackedCapacity
  | arbitrationAgreementInvalidUnderChosenOrQuebecDefaultLaw
  | appointmentOrArbitrationProcedureNotObserved
  | lackOfProperNoticeOrUnableToPresentCase
  | scopeExceeded (irregularProvisionSeverable : Bool)
  | disputeNotArbitrableInQuebec
  | contraryToPublicOrder
  | other
  deriving Repr, DecidableEq

inductive ArbitrationHomologationRefusalExtent where
  | refusalNotEstablishedOnThisGround
  | refusalAvailable
  | refuseOnlySeverableIrregularProvision
  deriving Repr, DecidableEq

/-- Facts stated in a ground must already be proved or found by the court. -/
def article646RefusalExtent (raisedOnCourtsOwnInitiative : Bool) :
    ArbitrationHomologationObjection → ArbitrationHomologationRefusalExtent
  | .disputeNotArbitrableInQuebec | .contraryToPublicOrder => .refusalAvailable
  | .other => .refusalNotEstablishedOnThisGround
  | .scopeExceeded true =>
      if raisedOnCourtsOwnInitiative then .refusalNotEstablishedOnThisGround
      else .refuseOnlySeverableIrregularProvision
  | _ => if raisedOnCourtsOwnInitiative then .refusalNotEstablishedOnThisGround
         else .refusalAvailable

def article647MayDenyHomologationOfInterimMeasure
    (requiredSuretyshipNotProvided measureRevokedOrStayedByArbitrator : Bool) : Bool :=
  requiredSuretyshipNotProvided || measureRevokedOrStayedByArbitrator

def article647CourtMayRequireSuretyshipFromApplicant
    (arbitratorHasNotRuledOnSuretyship necessaryToProtectThirdPartyRights : Bool) : Bool :=
  arbitratorHasNotRuledOnSuretyship || necessaryToProtectThirdPartyRights

/-- Annulment is the only route to challenge the award. The three-month period
runs from receipt of the award or applicable follow-up decision. -/
def article648AnnulmentTimely (withinStrictThreeMonthPeriod : Bool) : Bool :=
  withinStrictThreeMonthPeriod

def article648CourtMayStayToAllowCure (stayRequested
    arbitratorCouldEliminateGroundsForAnnulment : Bool) : Bool :=
  stayRequested && arbitratorCouldEliminateGroundsForAnnulment

inductive InternationalArbitrationInterpretiveMaterial where
  | uncitralModelLawAndAmendments
  | uncitralEighteenthSessionReport
  | secretaryGeneralAnalyticalCommentary
  deriving Repr, DecidableEq

def article649MaterialsMayBeConsidered (internationalOrInterprovincialTradeInterests : Bool) :
    List InternationalArbitrationInterpretiveMaterial :=
  if internationalOrInterprovincialTradeInterests then
    [.uncitralModelLawAndAmendments, .uncitralEighteenthSessionReport,
      .secretaryGeneralAnalyticalCommentary]
  else []

structure InternationalTradeConnectingFacts where
  placesOfBusinessInDifferentStatesWhenAgreementConcluded : Bool
  chosenSeatOutsidePartiesPlaceOfBusinessState : Bool
  substantialCommercialPerformanceOutsidePartiesPlaceOfBusinessState : Bool
  closestConnectionOfDisputeOutsidePartiesPlaceOfBusinessState : Bool
  partiesExpresslyAgreedSubjectRelatesToMoreThanOneState : Bool
  deriving Repr

/-- Tests the non-exhaustive circumstances listed in article 650. -/
def InternationalTradeConnectingFacts.article650ListedGroundMet
    (facts : InternationalTradeConnectingFacts) : Bool :=
  facts.placesOfBusinessInDifferentStatesWhenAgreementConcluded ||
    facts.chosenSeatOutsidePartiesPlaceOfBusinessState ||
    facts.substantialCommercialPerformanceOutsidePartiesPlaceOfBusinessState ||
    facts.closestConnectionOfDisputeOutsidePartiesPlaceOfBusinessState ||
    facts.partiesExpresslyAgreedSubjectRelatesToMoreThanOneState

end QuebecLaw.CivilProcedure
