import QuebecLaw.CivilProcedure.PrivateDisputeResolution

namespace QuebecLaw.CivilProcedure

def article612PartiesMustAgreeToStayThroughEndOfMediation
    (mediationEnteredDuringExistingApplication lawOrCourtSeizedPermitsStay : Bool) : Bool :=
  mediationEnteredDuringExistingApplication && lawOrCourtSeizedPermitsStay

def article613SettlementTerminatesDispute
    (settlementAgreementReached settlementContainsPartiesUndertakings : Bool) : Bool :=
  settlementAgreementReached && settlementContainsPartiesUndertakings

def article613SettlementQualifiesAsTransaction
    (settlementAgreement subjectMatterAndCircumstancesPermit clearPartiesIntention : Bool) :
    Bool :=
  settlementAgreement && subjectMatterAndCircumstancesPermit && clearPartiesIntention

def article613MediatorEnsuredUnderstanding (partiesUnderstandAgreement : Bool) : Bool :=
  partiesUnderstandAgreement

inductive Article614PartyMediationChoice where
  | withdraw
  | putAnEndToProcess
  deriving Repr, DecidableEq

/-- The party may act at any time without giving reasons. -/
def article614PartyMayDiscontinueMediation (_choice : Article614PartyMediationChoice) : Bool :=
  true

def article614MediatorMayEndMediation
    (mediatorConsidersEndingWarrantedByCircumstances : Bool) : Bool :=
  mediatorConsidersEndingWarrantedByCircumstances

def article615MediatorEndOfProcessAccountingMet
    (promptlyRenderedAccountOfSumsReceived determinedCosts : Bool) : Bool :=
  promptlyRenderedAccountOfSumsReceived && determinedCosts

inductive Article615CostAllocation where
  | equalShares
  | partiesDifferentAgreement
  | courtOrderDuringProceeding
  deriving Repr, DecidableEq

def article615CostAllocation (differentApportionmentAgreed
    mediationDuringProceedingAndCourtOrderedDifferentApportionment : Bool) :
    Article615CostAllocation :=
  if mediationDuringProceedingAndCourtOrderedDifferentApportionment then .courtOrderDuringProceeding
  else if differentApportionmentAgreed then .partiesDifferentAgreement
  else .equalShares

inductive Article615Expense where
  | mediatorFee
  | mediatorTravelAndOtherDisbursements
  | expertEvidenceOrOtherInterventionAgreedByParties
  | otherExpenseIncurredByParty
  deriving Repr, DecidableEq

def article615IncludedInSharedProcessCosts : Article615Expense → Bool
  | .mediatorFee | .mediatorTravelAndOtherDisbursements |
    .expertEvidenceOrOtherInterventionAgreedByParties => true
  | .otherExpenseIncurredByParty => false

def article616FamilyMediatorCertificationRequired
    (familyDisputeMediation purelyPrivateOrNoJudicialApplication : Bool) : Bool :=
  familyDisputeMediation && purelyPrivateOrNoJudicialApplication

def article616MediatorMustInformPartiesOfInformationSession
    (familyDisputeInvolvesChildsInterests : Bool) : Bool :=
  familyDisputeInvolvesChildsInterests

def article617MediatorCountPermitted (count : Nat) (partiesAgreeToTwoMediators : Bool) : Bool :=
  count == 1 || (count == 2 && partiesAgreeToTwoMediators)

inductive Article617Attendance where
  | bothParties
  | singleParty (allAgree : Bool)
  | childConcerned (allAgree : Bool)
  | otherPerson (allAgree neitherExpertNorAdviser contributionMayHelp : Bool)
  deriving Repr, DecidableEq

def article617AttendancePermitted : Article617Attendance → Bool
  | .bothParties => true
  | .singleParty consent | .childConcerned consent => consent
  | .otherPerson consent eligible helpful => consent && eligible && helpful

def article617TechnologyPermitted
    (circumstancesRequire partiesConsent meansAppropriateAndReadilyAvailable : Bool) : Bool :=
  circumstancesRequire && partiesConsent && meansAppropriateAndReadilyAvailable

structure Article617FamilyMediationReportFacts where
  reportDatedAndSigned : Bool
  filedWithFamilyMediationService : Bool
  copyDeliveredToParties : Bool
  statesAttendanceAndApplicableAgreedPointsOnly : Bool
  deriving Repr

def Article617FamilyMediationReportFacts.requirementsMet
    (facts : Article617FamilyMediationReportFacts) : Bool :=
  facts.reportDatedAndSigned && facts.filedWithFamilyMediationService &&
    facts.copyDeliveredToParties && facts.statesAttendanceAndApplicableAgreedPointsOnly

def article618MediatorMustInviteRemedy (proposedSettlementRisksFutureDisputeOrPrejudice : Bool) :
    Bool :=
  proposedSettlementRisksFutureDisputeOrPrejudice

def article618MediatorMustInviteThirdPersonAdvice
    (proposedSettlementRisksFutureDisputeOrPrejudice thirdPersonAdviceNecessary : Bool) : Bool :=
  proposedSettlementRisksFutureDisputeOrPrejudice && thirdPersonAdviceNecessary

def article618MediatorMayEndForPrejudice (mediatorConvincedAnticipatedPrejudiceCannotBeEliminated :
    Bool) : Bool :=
  mediatorConvincedAnticipatedPrejudiceCannotBeEliminated

inductive Article619GovernmentMediationMatter where
  | standardsForCertifyingPersonsBodiesOrAssociations
  | certificationConditionsPracticeStandardsAndSanctions
  | publiclyPayableServicesFeesClaimsAndPayment
  | feesChargeableToPartiesInSpecifiedCircumstances
  deriving Repr, DecidableEq

def article619GovernmentDesignatesCertifiers (qualifiedPersonBodyOrAssociation : Bool) : Bool :=
  qualifiedPersonBodyOrAssociation

def article619GovernmentMayRegulate (_matter : Article619GovernmentMediationMatter) : Bool :=
  true

inductive Article619MinisterialOrderMatter where
  | conditionsForServiceTechnology
  | additionalServiceOfferingsAndConditions
  deriving Repr, DecidableEq

def article619MinisterDeterminesByOrder (_matter : Article619MinisterialOrderMatter) :
    Bool :=
  true

inductive Article620DecisionBasis where
  | rulesOfLaw
  | amiableCompositeur (agreedByParties : Bool)
  deriving Repr, DecidableEq

def article620ArbitrationDecisionRequirementsMet (basis : Article620DecisionBasis)
    (decidedUnderContractStipulations consideredApplicableUsages
      determinedDamagesWhereAppropriate : Bool) : Bool :=
  decidedUnderContractStipulations && consideredApplicableUsages && determinedDamagesWhereAppropriate &&
    match basis with
    | .rulesOfLaw => true
    | .amiableCompositeur authorized => authorized

def article620ArbitratorMustAttemptConciliation
    (partiesRequested circumstancesPermit : Bool) : Bool :=
  partiesRequested && circumstancesPermit

def article620MayContinueAfterFailedConciliation (conciliationFailed partiesExpresslyConsent :
    Bool) : Bool :=
  conciliationFailed && partiesExpresslyConsent

/-- A failed immunity condition does not itself establish liability.
This concerns protection for acts within the arbitration mission. -/
def article621ArbitratorImmunityApplies
    (actPerformedInArbitrationMission actedInBadFaith : Bool)
    (fault : Article3ThirdPersonFault) : Bool :=
  actPerformedInArbitrationMission && !actedInBadFaith && fault == .ordinaryOrNone

def article622CourtRouteBarApplies (arbitrationAgreementCoversIssue lawProvidesOtherwise : Bool) :
    Bool :=
  arbitrationAgreementCoversIssue && !lawProvidesOtherwise

def article622ReferralApplicationTimely (foreignElement : Bool)
    (daysAfterServiceOfOriginatingApplication : Nat) : Bool :=
  decide (daysAfterServiceOfOriginatingApplication ≤ (if foreignElement then 90 else 45))

def article622CourtMustRefer
    (statutoryCourtRouteBarApplies timelyPartyApplication courtFoundAgreementNull : Bool) :
    Bool :=
  statutoryCourtRouteBarApplies && timelyPartyApplication && !courtFoundAgreementNull

def article622ArbitrationMayProceedOrAwardWhilePending
    (courtHasNotYetRuledOnReferral : Bool) : Bool :=
  courtHasNotYetRuledOnReferral

inductive Article622ProtectedArbitrationRule where
  | jurisdictionOfCourt
  | adversarialPrinciple
  | proportionalityPrinciple
  | documentNotificationRight
  | homologationOrAnnulmentOfAward
  deriving Repr, DecidableEq

def article622AgreementMayNotDerogate (_rule : Article622ProtectedArbitrationRule) : Bool :=
  true

inductive Article623CourtMeasure where
  | provisionalMeasure
  | safeguardOrder
  deriving Repr, DecidableEq

def article623CourtMayGrantMeasure (applicationMade beforeOrDuringArbitration : Bool)
    (_measure : Article623CourtMeasure) : Bool :=
  applicationMade && beforeOrDuringArbitration

inductive Article624ArbitratorAppointment where
  | individualByMutualAgreement
  | individualByThirdPersonAskedByParties
  | panelOfThree (eachPartyAppointedOne thoseAppointeesAppointedThird : Bool)
  deriving Repr, DecidableEq

def article624AppointmentProcedureMet : Article624ArbitratorAppointment → Bool
  | .individualByMutualAgreement | .individualByThirdPersonAskedByParties => true
  | .panelOfThree two third => two && third

def article624AppointmentProcedureAppliesToReplacement (arbitratorMustBeReplaced : Bool) :
    Bool :=
  arbitratorMustBeReplaced

def article625CourtMayTakeNecessaryAppointmentMeasure
    (partyRequested appointmentDifficult : Bool) : Bool :=
  partyRequested && appointmentDifficult

inductive Article625AppointmentDefault where
  | partyFailedToAppointAfterRequest (thirtyDayPeriodExpired : Bool)
  | twoAppointeesCannotAgreeOnThird (thirtyDaysSinceTheirAppointmentElapsed : Bool)
  deriving Repr, DecidableEq

def article625CourtMayAppointOnDefault (partyRequested : Bool)
    (appointmentDefault : Article625AppointmentDefault) : Bool :=
  partyRequested &&
    match appointmentDefault with
    | .partyFailedToAppointAfterRequest expired | .twoAppointeesCannotAgreeOnThird expired =>
      expired

def article626RecusationGroundEstablished
    (seriousReasonToQuestionImpartiality lacksAgreedQualifications : Bool) : Bool :=
  seriousReasonToQuestionImpartiality || lacksAgreedQualifications

def article626ArbitratorMustDisclose
    (factCouldQuestionImpartialityAndJustifyRecusation : Bool) : Bool :=
  factCouldQuestionImpartialityAndJustifyRecusation

structure Article627InitialRecusationFacts where
  writtenReasonsStated : Bool
  otherPartyConcernedArbitratorAndApplicablePanelMembersNotified : Bool
  daysSinceRelevantKnowledge : Nat
  applicantAppointedChallengedArbitrator : Bool
  causeAroseOrDiscoveredAfterAppointment : Bool
  deriving Repr

def Article627InitialRecusationFacts.requirementsMet (facts : Article627InitialRecusationFacts) :
    Bool :=
  facts.writtenReasonsStated && facts.otherPartyConcernedArbitratorAndApplicablePanelMembersNotified &&
    decide (facts.daysSinceRelevantKnowledge ≤ 15) &&
    (!facts.applicantAppointedChallengedArbitrator || facts.causeAroseOrDiscoveredAfterAppointment)

def article627ArbitratorsMustRuleWithoutDelay
    (recusationRequested arbitratorWithdrew compelledToWithdrawOnOtherPartysSupport : Bool) :
    Bool :=
  recusationRequested && !arbitratorWithdrew && !compelledToWithdrawOnOtherPartysSupport

def article627CourtApplicationTimely
    (recusationNotObtainedThroughInitialRoute : Bool) (daysAfterAdvised : Nat) : Bool :=
  recusationNotObtainedThroughInitialRoute && decide (daysAfterAdvised ≤ 30)

def article627ArbitratorsMayProceedOrAwardWhileCourtApplicationPending
    (courtHasNotYetRuled : Bool) : Bool :=
  courtHasNotYetRuled

def article628PartyMayRequestRevocation
    (arbitratorCannotPerformMission arbitratorFailsToActWithinReasonableTime : Bool) : Bool :=
  arbitratorCannotPerformMission || arbitratorFailsToActWithinReasonableTime

inductive Article629ContractualArbitrationProcedure where
  | recusation
  | revocation
  deriving Repr, DecidableEq

def article629CourtMayRule (partyRequested contractualProcedureDifficultToImplement : Bool)
    (_procedure : Article629ContractualArbitrationProcedure) : Bool :=
  partyRequested && contractualProcedureDifficultToImplement

inductive Article630CourtDecision where
  | appointment
  | recusation
  | revocation
  deriving Repr, DecidableEq

def article630CourtDecisionAppealable (_decision : Article630CourtDecision) : Bool :=
  false

end QuebecLaw.CivilProcedure
