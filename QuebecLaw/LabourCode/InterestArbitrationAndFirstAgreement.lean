namespace QuebecLaw.LabourCode

inductive PrivateArbitrationSittingInitiative where
  | arbitratorsOwnMotion
  | applicationOfEitherParty

def section82PrivateSittingAuthorized (_initiative : PrivateArbitrationSittingInitiative)
    (arbitratorOrderedPrivate : Bool) : Bool :=
  arbitratorOrderedPrivate

def section82SittingPublic (validPrivateSittingOrder : Bool) : Bool :=
  !validPrivateSittingOrder

def section83ArbitratorHasSittingPower
    (powerOfSuperiorCourtJudgeForConductOfSittings wouldOrderImprisonment : Bool) : Bool :=
  powerOfSuperiorCourtJudgeForConductOfSittings && !wouldOrderImprisonment

inductive ArbitrationWitnessSummonsInitiative where
  | applicationByParties
  | arbitratorInitiative

def section84WitnessSummonsRequirements (_initiative : ArbitrationWitnessSummonsInitiative)
    (writtenOrder signedByArbitrator : Bool) : Bool :=
  writtenOrder && signedByArbitrator

def section84ArbitratorMayAdministerOath : Bool := true

def section85WitnessCompulsionRouteAvailable (dulySummoned refusedToAttendOrTestify : Bool) :
    Bool :=
  dulySummoned && refusedToAttendOrTestify

structure ArbitrationWitnessEntitlements where
  superiorCourtWitnessIndemnity : Bool
  reimbursedTravelAndLivingExpenses : Bool
  deriving DecidableEq

def section86WitnessEntitlements (summonedToTestify receivesSalaryDuringPeriod : Bool) :
    ArbitrationWitnessEntitlements :=
  ⟨summonedToTestify && !receivesSalaryDuringPeriod, summonedToTestify⟩

inductive ArbitrationWitnessCostPayer where
  | partyProposingSummons
  | partiesInEqualShares
  deriving DecidableEq

def section86WitnessCostPayer (summonedOnArbitratorsInitiative : Bool) :
    ArbitrationWitnessCostPayer :=
  if summonedOnArbitratorsInitiative then .partiesInEqualShares else .partyProposingSummons

inductive ArbitrationNotificationObject where
  | order
  | document
  | proceeding

def section87ArbitratorMayCommunicateOrNotify (_object : ArbitrationNotificationObject)
    (issuedByArbitratorOrParty : Bool) : Bool :=
  issuedByArbitratorOrParty

def section88AwardFormValid (givesReasons written signedByArbitrator : Bool) : Bool :=
  givesReasons && written && signedByArbitrator

def section89AwardTransmissionComplies
    (originalSentToMinister copyToEachPartyAtSameTime : Bool) : Bool :=
  originalSentToMinister && copyToEachPartyAtSameTime

def section90AwardRenderedWithinTime
    (daysSinceEndOfLastSitting ministeriallyGrantedExtensionDays : Nat) : Bool :=
  decide (daysSinceEndOfLastSitting ≤ 60 + ministeriallyGrantedExtensionDays)

def section90InabilityExtensionAvailable
    (arbitratorUnableToAct requestedByArbitratorOrParty extensionIsForSpecifiedNumberOfDays :
      Bool) : Bool :=
  arbitratorUnableToAct && requestedByArbitratorOrParty && extensionIsForSpecifiedNumberOfDays

/-- Each discretionary extension, including a further extension, is assessed
separately on the same statutory conditions. -/
def section90DiscretionaryExtensionAvailable
    (requestedByArbitrator ministerConsidersCircumstancesAndPartiesInterestsWarrant : Bool)
    (requestedDays : Nat) : Bool :=
  requestedByArbitrator && ministerConsidersCircumstancesAndPartiesInterestsWarrant &&
    decide (requestedDays ≤ 30)

def section91TemporaryAwardAvailable
    (beforeFinalAward arbitratorDeemsFairAndUseful : Bool) : Bool :=
  beforeFinalAward && arbitratorDeemsFairAndUseful

inductive CorrectableArbitrationAwardError where
  | writing
  | calculation
  | otherClerical

def section91_1CorrectionAvailable (_error : CorrectableArbitrationAwardError) : Bool := true

def section92AwardDurationWithinBounds
    (atLeastOneCalendarYear noMoreThanThreeCalendarYears : Bool) : Bool :=
  atLeastOneCalendarYear && noMoreThanThreeCalendarYears

def section92PartiesMayAmendAward (partiesAgree : Bool) : Bool :=
  partiesAgree

def section92ExpiredAwardMayDetermineMatter
    (expiryPredatesAward matterNotAgreedByParties : Bool) : Bool :=
  expiryPredatesAward && matterNotAgreedByParties

def section93AwardHasEffectOfSignedCollectiveAgreement (arbitrationAward : Bool) : Bool :=
  arbitrationAward

def section93AwardMayBeExecuted
    (suitByParty competentCourt _beneficiaryImpleaded : Bool) : Bool :=
  suitByParty && competentCourt

def section93_1MayRequestFirstAgreementArbitration
    (byParty firstAgreementForCertifiedGroup conciliationUnsuccessful : Bool) : Bool :=
  byParty && firstAgreementForCertifiedGroup && conciliationUnsuccessful

def section93_2ApplicationRequirements
    (writtenApplicationToMinister copySentToOtherPartyAtSameTime : Bool) : Bool :=
  writtenApplicationToMinister && copySentToOtherPartyAtSameTime

def section93_3MinisterMayEntrustArbitrator
    (qualifyingFirstAgreementArbitrationApplication _conciliationContinuedAfterApplication :
      Bool) : Bool :=
  qualifyingFirstAgreementArbitrationApplication

def section93_4ArbitratorMustDetermineContent
    (arbitratorConsidersAgreementUnlikelyWithinReasonableTime : Bool) : Bool :=
  arbitratorConsidersAgreementUnlikelyWithinReasonableTime

def section93_4DecisionCommunicationComplete (informedBothParties informedMinister : Bool) : Bool :=
  informedBothParties && informedMinister

def section93_5StrikeOrLockoutMustEnd
    (inProgress arbitratorInformedPartiesOfNecessaryDetermination : Bool) : Bool :=
  inProgress && arbitratorInformedPartiesOfNecessaryDetermination

def section93_5Section59ConditionsApply
    (employeeInBargainingUnit arbitratorInformedPartiesOfNecessaryDetermination : Bool) : Bool :=
  employeeInBargainingUnit && arbitratorInformedPartiesOfNecessaryDetermination

def section93_7AgreementMayBeMadeOnDisputedMatter (isMatterInDispute : Bool) : Bool :=
  isMatterInDispute

def section93_7AwardRespectsAgreement (recordedInAward awardAmendsAgreement : Bool) : Bool :=
  recordedInAward && !awardAmendsAgreement

def section93_9OrdinaryArbitrationSectionApplies (wholeSection : Nat)
    (decimalComponent : Option Nat) : Bool :=
  match wholeSection, decimalComponent with
  | 91, some 1 => true
  | number, none => decide (75 ≤ number ∧ number ≤ 93)
  | _, some _ => false

end QuebecLaw.LabourCode
