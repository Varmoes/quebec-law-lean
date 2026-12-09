namespace QuebecLaw.Obligations

structure Article2715FloatingFacts where
  floatingCharacterExpresslyStipulated : Bool
  effectsSuspendedUntilCrystallization : Bool
  debtorOrGrantorDefaulted : Bool
  creditorServedRequiredNoticeOfDefaultAndCrystallization : Bool
  deriving Repr

def Article2715FloatingFacts.crystallizationTrigger (facts : Article2715FloatingFacts) :
    Bool :=
  facts.floatingCharacterExpresslyStipulated && facts.effectsSuspendedUntilCrystallization &&
    facts.debtorOrGrantorDefaulted && facts.creditorServedRequiredNoticeOfDefaultAndCrystallization

structure Article2716PublicationFacts where
  hypothecPublishedBeforehand : Bool
  chargesImmovables : Bool
  registeredAgainstEachChargedImmovable : Bool
  crystallizationNoticeRegistered : Bool
  deriving Repr

def Article2716PublicationFacts.meetsPriorPublicationRequirement
    (facts : Article2716PublicationFacts) : Bool :=
  facts.hypothecPublishedBeforehand &&
    (!facts.chargesImmovables || facts.registeredAgainstEachChargedImmovable)

def Article2716PublicationFacts.meetsThirdPersonPublicationRequirements
    (facts : Article2716PublicationFacts) : Bool :=
  facts.meetsPriorPublicationRequirement && facts.crystallizationNoticeRegistered

/-- Concerns restrictions on alienation, hypothecation or disposal of charged property. -/
def article2717RestrictionBindsBetweenPartiesBeforeCrystallization
    (restrictionStipulatedInConstitutingAct : Bool) : Bool :=
  restrictionStipulatedInConstitutingAct

structure Article2718ClaimsNoticeFacts where
  floatingHypothecChargesSeveralClaims : Bool
  crystallizationNoticeRegistered : Bool
  noticePublishedUnderApplicablePublicNoticeRules : Bool
  hypothecAndNoticeOpposableToClaimDebtorsAsAssignment : Bool
  deriving Repr

def Article2718ClaimsNoticeFacts.meetsClaimDebtorPublicationRequirements
    (facts : Article2718ClaimsNoticeFacts) : Bool :=
  facts.floatingHypothecChargesSeveralClaims && facts.crystallizationNoticeRegistered &&
    (facts.noticePublishedUnderApplicablePublicNoticeRules ||
      facts.hypothecAndNoticeOpposableToClaimDebtorsAsAssignment)

inductive Article2719PropertyRelation where
  | rightGrantorRetainedAtCrystallization
  | afterAcquiredPropertyWithinChargedUniversality
  | other
  deriving Repr, DecidableEq

def article2719PropertyWithinCrystallizedHypothec (hypothecCrystallized : Bool)
    (relation : Article2719PropertyRelation) : Bool :=
  hypothecCrystallized && decide (relation ≠ .other)

inductive Article2720EnterpriseTransaction where
  | grantorSoldEnterprise
  | enterpriseMerger
  | enterpriseReorganization
  | other
  deriving Repr, DecidableEq

def Article2720EnterpriseTransaction.inopposableToFloatingHypothecHolder
    (transaction : Article2720EnterpriseTransaction) : Bool :=
  decide (transaction ≠ .other)

def article2721MayTakePossessionToAdminister (floatingHypothecChargesUniversality
    crystallizationNoticeRegistered : Bool) : Bool :=
  floatingHypothecChargesUniversality && crystallizationNoticeRegistered

def article2721HasPreferenceToAdminister (floatingHypothecChargesUniversality
    crystallizationNoticeRegistered competingHypothecPublishedAfterFloatingRegistrationDate :
    Bool) : Bool :=
  article2721MayTakePossessionToAdminister floatingHypothecChargesUniversality
    crystallizationNoticeRegistered && competingHypothecPublishedAfterFloatingRegistrationDate

def article2722OtherHoldersMayRegisterCrystallizationNotices (floatingHypothecsChargeSameProperty
    oneHasCrystallized : Bool) : Bool :=
  floatingHypothecsChargeSameProperty && oneHasCrystallized

def article2723MustRequestCancellation (debtorDefaultRemedied : Bool) : Bool :=
  debtorDefaultRemedied

/-- The effects of crystallization cease upon cancellation, not merely the remedy of default. -/
def article2723HypothecEffectsAgainSuspended (crystallizationNoticeCancelled : Bool) : Bool :=
  crystallizationNoticeCancelled

inductive Article2724LegalHypothecClaim where
  | stateFiscalSums
  | qualifyingClaimOfStateOrPublicLegalPersonProvidedBySpecialAct
  | constructionOrRenovationParticipantsClaim
  | syndicateCommonExpenses
  | claimUnderJudgment
  | other
  deriving Repr, DecidableEq

def Article2724LegalHypothecClaim.canGiveRiseToLegalHypothec
    (claim : Article2724LegalHypothecClaim) : Bool :=
  decide (claim ≠ .other)

structure Article2725PublicLegalHypothecFacts where
  qualifyingClaimOfStateOrPublicLegalPerson : Bool
  propertyBelongsToDebtor : Bool
  noticeStatesLegislationPropertyCauseAndAmount : Bool
  registeredInAppropriateRegister : Bool
  noticeServedOnDebtor : Bool
  deriving Repr

/-- Registration is the acquisition event; service is tested separately as a required formality. -/
def Article2725PublicLegalHypothecFacts.meetsRegistrationRequirements
    (facts : Article2725PublicLegalHypothecFacts) : Bool :=
  facts.qualifyingClaimOfStateOrPublicLegalPerson && facts.propertyBelongsToDebtor &&
    facts.noticeStatesLegislationPropertyCauseAndAmount && facts.registeredInAppropriateRegister

def Article2725PublicLegalHypothecFacts.meetsRegistrationAndServiceRequirements
    (facts : Article2725PublicLegalHypothecFacts) : Bool :=
  facts.meetsRegistrationRequirements && facts.noticeServedOnDebtor

/-- This registration does not preclude enforcement of an otherwise available State prior claim. -/
def article2725MayStillEnforceStateFiscalPriorClaim (stateRegisteredLegalMovableFiscalHypothec
    priorClaimOtherwiseAvailable : Bool) : Bool :=
  stateRegisteredLegalMovableFiscalHypothec && priorClaimOtherwiseAvailable

inductive Article2726ConstructionParticipant where
  | architect
  | engineer
  | materialSupplier
  | workman
  | contractor
  | subcontractor
  | other
  deriving Repr, DecidableEq

/-- A qualifying construction hypothec exists without publication and charges only the worked immovable. -/
def article2726ConstructionHypothecExists (participant : Article2726ConstructionParticipant)
    (ownerRequestedWork contributionToThatWorkEstablished chargesOnlyWorkedImmovable : Bool) :
    Bool :=
  decide (participant ≠ .other) && ownerRequestedWork && contributionToThatWorkEstablished &&
    chargesOnlyWorkedImmovable

inductive Article2727ConstructionPreservationStage where
  | initialThirtyDayPeriodOpen
  | initialPeriodExpiredSixMonthPeriodOpen
  | sixMonthPeriodExpired
  deriving Repr, DecidableEq

structure Article2727ConstructionPreservationFacts where
  noticeIdentifyingImmovableAndClaimAmountRegisteredBeforeInitialExpiry : Bool
  noticeServedOnOwner : Bool
  actionAgainstOwnerPublishedWithinSixMonths : Bool
  priorNoticeOfHypothecaryExerciseRegisteredWithinSixMonths : Bool
  deriving Repr

/-- Tests preservation requirements after a qualified construction hypothec arose. -/
def Article2727ConstructionPreservationFacts.meetsPreservationRequirements
    (facts : Article2727ConstructionPreservationFacts)
    (stage : Article2727ConstructionPreservationStage) : Bool :=
  let noticeRequirementsMet :=
    facts.noticeIdentifyingImmovableAndClaimAmountRegisteredBeforeInitialExpiry &&
      facts.noticeServedOnOwner
  match stage with
  | .initialThirtyDayPeriodOpen => true
  | .initialPeriodExpiredSixMonthPeriodOpen => noticeRequirementsMet
  | .sixMonthPeriodExpired => noticeRequirementsMet &&
      (facts.actionAgainstOwnerPublishedWithinSixMonths ||
        facts.priorNoticeOfHypothecaryExerciseRegisteredWithinSixMonths)

def article2728ContributionWithinSecuredScope (participantIsWorkman
    contractedDirectlyWithOwner performedOrSuppliedAfterWrittenNoticeOfContract : Bool) :
    Bool :=
  participantIsWorkman || contractedDirectlyWithOwner || performedOrSuppliedAfterWrittenNoticeOfContract

/-- Both inputs concern qualifying contributions, with value assessed for the worked immovable. -/
def article2728SecuredCeiling (eligibleClaim increaseInImmovableValue : Nat) : Nat :=
  min eligibleClaim increaseInImmovableValue

structure Article2729SyndicateNoticeFacts where
  chargesFractionOfDefaultingCoOwner : Bool
  commonExpensesDefaultDays : Nat
  noticeRegistered : Bool
  noticeStatesNatureAndAmountOwingAtRegistration : Bool
  noticeStatesExpectedChargesAndClaimsForCurrentAndNextTwoFinancialYears : Bool
  deriving Repr

def Article2729SyndicateNoticeFacts.meetsAcquisitionConditions
    (facts : Article2729SyndicateNoticeFacts) : Bool :=
  facts.chargesFractionOfDefaultingCoOwner && decide (30 < facts.commonExpensesDefaultDays) &&
    facts.noticeRegistered && facts.noticeStatesNatureAndAmountOwingAtRegistration &&
    facts.noticeStatesExpectedChargesAndClaimsForCurrentAndNextTwoFinancialYears

inductive Article2730FamilyCertification where
  | notaryOrAdvocateCertifiedAccuracy
  | notarialNoticeSignedByNotary
  | absent
  deriving Repr, DecidableEq

inductive Article2730NoticeAttachment where
  | ordinary (judgmentCopyFiled : Bool)
  | immovableAfterFamilyJudgment (pertinentOperativeExtractReproduced
      pertinentAgreementOrDraftExtractReproducedWhereApplicable : Bool)
      (certification : Article2730FamilyCertification)
  deriving Repr, DecidableEq

structure Article2730JudgmentNoticeFacts where
  moneyJudgmentByCourtWithJurisdictionInQuebec : Bool
  propertyBelongsToJudgmentDebtor : Bool
  noticeDescribesPropertyAndObligationAmount : Bool
  statesInstalmentsAndIndexationWhereRequired : Bool
  noticeRegistered : Bool
  noticeServedOnDebtor : Bool
  attachment : Article2730NoticeAttachment
  deriving Repr

def Article2730JudgmentNoticeFacts.meetsAcquisitionRequirements
    (facts : Article2730JudgmentNoticeFacts) : Bool :=
  let requiredAttachment := match facts.attachment with
    | .ordinary copyFiled => copyFiled
    | .immovableAfterFamilyJudgment operative agreement certification =>
      operative && agreement && decide (certification ≠ .absent)
  facts.moneyJudgmentByCourtWithJurisdictionInQuebec && facts.propertyBelongsToJudgmentDebtor &&
    facts.noticeDescribesPropertyAndObligationAmount &&
    facts.statesInstalmentsAndIndexationWhereRequired && facts.noticeRegistered &&
    facts.noticeServedOnDebtor && requiredAttachment

inductive Article2731RequestedRelief where
  | designateChargedProperty
  | reduceNumberOfChargedProperties
  | substituteSecurity (securitySufficient : Bool)
  deriving Repr, DecidableEq

/-- These are thresholds for discretionary court relief, not an order cancelling registration. -/
def article2731CourtMayGrantRelief (legalHypothecHeldByStateOrPublicLegalPerson
    ownerOfChargedPropertyApplied : Bool) (relief : Article2731RequestedRelief) : Bool :=
  !legalHypothecHeldByStateOrPublicLegalPerson && ownerOfChargedPropertyApplied &&
    match relief with
    | .designateChargedProperty | .reduceNumberOfChargedProperties => true
    | .substituteSecurity sufficient => sufficient

def article2732RetainsRightToFollow (legalHypothecRegistered propertyMovable
    propertyAlienatedInOrdinaryCourseOfEnterprise : Bool) : Bool :=
  legalHypothecRegistered && propertyMovable && !propertyAlienatedInOrdinaryCourseOfEnterprise

end QuebecLaw.Obligations
