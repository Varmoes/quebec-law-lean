namespace QuebecLaw.Obligations

inductive Article2687ObligationKind where
  | monetary
  | nonMonetary
  deriving Repr, DecidableEq

/-- The nature of the obligation does not bar it from being secured by a hypothec. -/
def article2687ObligationMayBeSecured (_kind : Article2687ObligationKind) : Bool :=
  true

/-- A missing or partial counter-performance does not invalidate a hypothec
securing the payment of money on that ground alone. -/
def article2688MissingOrPartialPrestationNoInvalidity
    (securesPaymentOfMoney prestationMissingOrPartialWhenGranted : Bool) : Bool :=
  securesPaymentOfMoney && prestationMissingOrPartialWhenGranted

def article2689SpecificSumRequirementMet (constitutingActSpecifiesSum : Bool) : Bool :=
  constitutingActSpecifiesSum

/-- Variable interest does not make the sum indeterminate on this ground
where the act permits determination of the effective rate. -/
def article2690EffectiveRateSufficient
    (actContainsNecessaryParticularsForEffectiveRate : Bool) : Bool :=
  actContainsNecessaryParticularsForEffectiveRate

/-- The reduction or cancellation procedure is at the creditor's expense. -/
def article2691MaySeekReduction
    (securedLenderRefusedPromisedAdvance claimantDebtorOrGrantor : Bool) : Bool :=
  securedLenderRefusedPromisedAdvance && claimantDebtorOrGrantor

def article2691MaySeekCancellation
    (securedLenderRefusedPromisedAdvance claimantDebtorOrGrantor paidAmountsThenDue : Bool) :
    Bool :=
  article2691MaySeekReduction securedLenderRefusedPromisedAdvance claimantDebtorOrGrantor &&
    paidAmountsThenDue

inductive HypothecRepresentativeAppointmentAuthority where
  | debtor
  | grantor
  | creditor
  | other
  deriving Repr, DecidableEq

def HypothecRepresentativeAppointmentAuthority.article2692CanAppoint :
    HypothecRepresentativeAppointmentAuthority → Bool
  | .debtor | .grantor | .creditor => true
  | .other => false

inductive HypothecRepresentativeCandidate where
  | oneCreditorAmongSeveral
  | soleCreditor
  | thirdPerson
  deriving Repr, DecidableEq

def HypothecRepresentativeCandidate.article2692Eligible
    (_candidate : HypothecRepresentativeCandidate) : Bool :=
  true

def article2692RepresentativeHypothecAvailable
    (obligationsOfLegalPersonPartnershipOrTrustee : Bool) : Bool :=
  obligationsOfLegalPersonPartnershipOrTrustee

def article2692FormRequirementMet (movableWithDelivery notarialActEnMinute : Bool) : Bool :=
  movableWithDelivery || notarialActEnMinute

inductive HypothecRepresentativeReplacementBasis where
  | conditionsOfAppointingAct
  | creditorDetermination
  deriving Repr, DecidableEq

def article2692ReplacementBasis (thereIsAnAppointingAct : Bool) :
    HypothecRepresentativeReplacementBasis :=
  if thereIsAnAppointingAct then .conditionsOfAppointingAct else .creditorDetermination

def article2692SecurityContinuesForSuccessor (qualifiedReplacement : Bool) : Bool :=
  qualifiedReplacement

/-- For a registered hypothec, exercising the rights requires the prescribed notice,
including the predecessor's name, in the registers where it was published. -/
def article2692SuccessorMayExerciseHypothecRights
    (qualifiedReplacement publishedByRegistration noticeNamingPredecessorRegistered : Bool) :
    Bool :=
  article2692SecurityContinuesForSuccessor qualifiedReplacement &&
    (!publishedByRegistration || noticeNamingPredecessorRegistered)

def article2693ImmovableFormRequirementMet (notarialActEnMinute : Bool) : Bool :=
  notarialActEnMinute

def article2694ImmovableDescriptionRequirementMet (actPreciselyDescribesProperty : Bool) :
    Bool :=
  actPreciselyDescribesProperty

inductive Article2695HypothecObject where
  | presentOrFutureImmovableRents
  | insuranceIndemnitiesCoveringRents
  | other
  deriving Repr, DecidableEq

/-- An affirmative result classifies the charge as immovable and directs publication
to the land register. -/
def Article2695HypothecObject.classifiedImmovable : Article2695HypothecObject → Bool
  | .presentOrFutureImmovableRents | .insuranceIndemnitiesCoveringRents => true
  | .other => false

/-- Applies to a movable hypothec without delivery. -/
def article2696WrittenFormRequirementMet (inWriting : Bool) : Bool :=
  inWriting

inductive Article2697MovableDescription where
  | specificProperty (sufficientDescription : Bool)
  | universality (natureIndicated : Bool)
  deriving Repr, DecidableEq

def Article2697MovableDescription.requirementMet : Article2697MovableDescription → Bool
  | .specificProperty sufficient => sufficient
  | .universality indicated => indicated

/-- Applies to covered soil products or items forming an integral part of an immovable. -/
def article2698TakesEffect (coveredObjectBecameMovableWithSeparateExistence : Bool) : Bool :=
  coveredObjectBecameMovableWithSeparateExistence

/-- The registration date supplies the rank date even though effect awaits separation. -/
def article2698RankDate (registrationDate : Option Date) : Option Date :=
  registrationDate

/-- The elapsed-days input concerns registration following the creditor's prestation.
The result concerns opposability from performance to the grantor's creditors. -/
def article2699OpposableFromPerformance
    (chargesClaimsOrGoodsRepresentedByNegotiableInstrument creditorPerformed : Bool)
    (registrationDaysAfterCreditorPerformed : Option Nat) : Bool :=
  chargesClaimsOrGoodsRepresentedByNegotiableInstrument && creditorPerformed &&
    match registrationDaysAfterCreditorPerformed with
    | none => false
    | some days => decide (days ≤ 10)

inductive Article2700PreservationTrigger where
  | writtenTransferAndAcquirerInformation
  | writtenConsentToTransfer
  deriving Repr, DecidableEq

structure Article2700NoticeFacts where
  alienatedOutsideOrdinaryCourseOfEnterprise : Bool
  hypothecRegisteredUnderPropertyDescription : Bool
  trigger : Option Article2700PreservationTrigger
  namesDebtorOrGrantorAndAcquirer : Bool
  describesProperty : Bool
  registrationDaysFromTrigger : Option Nat
  transmissionToAcquirerDaysFromTrigger : Option Nat
  deriving Repr

def Article2700NoticeFacts.procedureApplies (facts : Article2700NoticeFacts) : Bool :=
  facts.alienatedOutsideOrdinaryCourseOfEnterprise && !facts.hypothecRegisteredUnderPropertyDescription

def Article2700NoticeFacts.preservedByNotice (facts : Article2700NoticeFacts) : Bool :=
  facts.procedureApplies && facts.trigger.isSome && facts.namesDebtorOrGrantorAndAcquirer &&
    facts.describesProperty &&
    match facts.registrationDaysFromTrigger with
    | none => false
    | some days => decide (days ≤ 15)

def Article2700NoticeFacts.copyTransmittedOnTime (facts : Article2700NoticeFacts) : Bool :=
  facts.procedureApplies && facts.trigger.isSome &&
    match facts.transmissionToAcquirerDaysFromTrigger with
    | none => false
    | some days => decide (days ≤ 15)

def article2701PublicationPermitted (acquirerAssumedMovableHypothec : Bool) : Bool :=
  acquirerAssumedMovableHypothec

def article2701_1DeemedPublished
    (movableHypothecConstitutedBySecuritiesIntermediaryOnStatutorySecuritiesOrEntitlements :
      Bool) : Bool :=
  movableHypothecConstitutedBySecuritiesIntermediaryOnStatutorySecuritiesOrEntitlements

/-- Time of publication does not determine priority within this qualifying set. -/
def article2701_1HypothecsRankConcurrently
    (qualifyingHypothecsConstitutedBySameIntermediaryOnSameSecuritiesOrEntitlements : Nat) :
    Bool :=
  decide (2 ≤ qualifyingHypothecsConstitutedBySameIntermediaryOnSameSecuritiesOrEntitlements)

end QuebecLaw.Obligations
