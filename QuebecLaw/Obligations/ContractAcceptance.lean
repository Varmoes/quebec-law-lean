namespace QuebecLaw.Obligations

/-- The revocation must reach the offeree before the offer, even for a fixed-term offer. -/
def article1391OfferLapses (revocationReachedOffereeBeforeOffer : Bool) : Bool :=
  revocationReachedOffereeBeforeOffer

inductive Article1392Event where
  | death
  | bankruptcy
  | institutionOfAdultTutorship
  | homologationOfProtectionMandate
  deriving Repr, DecidableEq

structure Article1392LapseFacts where
  applicableOfferPeriodExpiredWithoutAcceptance : Bool
  offereeRejectedOffer : Bool
  qualifyingEventAffectingEitherPartyBeforeReceiptOfAcceptance : Option Article1392Event
  deriving Repr

/--
Assesses lapse for the particular offeree. The caller establishes the
applicable specified or reasonable period and classifies event timing.
-/
def Article1392LapseFacts.offerLapses (facts : Article1392LapseFacts) : Bool :=
  facts.applicableOfferPeriodExpiredWithoutAcceptance || facts.offereeRejectedOffer ||
    facts.qualifyingEventAffectingEitherPartyBeforeReceiptOfAcceptance.isSome

theorem Article1392LapseFacts.offerLapses_iff (facts : Article1392LapseFacts) :
    facts.offerLapses = true ↔ facts.applicableOfferPeriodExpiredWithoutAcceptance = true ∨
      facts.offereeRejectedOffer = true ∨
      facts.qualifyingEventAffectingEitherPartyBeforeReceiptOfAcceptance.isSome = true := by
  simp [offerLapses, or_assoc]

inductive Article1393ReplyEffect where
  | acceptance
  | newOffer
  | noAcceptanceOrNewOffer
  deriving Repr, DecidableEq

/--
Classifies a received purported acceptance. A potential new offer must
independently qualify as an offer.
-/
def article1393ReplyEffect (substantiallyConforms offerHadLapsed replyQualifiesAsNewOffer : Bool) :
    Article1393ReplyEffect :=
  if substantiallyConforms && !offerHadLapsed then .acceptance
  else if replyQualifiesAsNewOffer then .newOffer
  else .noAcceptanceOrNewOffer

structure Article1394SilenceFacts where
  partiesIntendedSilenceToCount : Bool
  lawProvidesSilenceCounts : Bool
  specialCircumstancesMakeSilenceCount : Bool
  deriving Repr

/-- Assesses silence as acceptance, including classified usage or prior dealings. -/
def Article1394SilenceFacts.silenceCountsAsAcceptance (facts : Article1394SilenceFacts) : Bool :=
  facts.partiesIntendedSilenceToCount || facts.lawProvidesSilenceCounts ||
    facts.specialCircumstancesMakeSilenceCount

/--
For a reward offered to anyone performing the specified act, knowledge of
the offer is immaterial. The revocation input covers whether prior revocation
was permitted, express, and adequate.
-/
def article1395RewardAccepted (specifiedActPerformed qualifyingPriorRevocation : Bool) : Bool :=
  specifiedActPerformed && !qualifyingPriorRevocation

theorem article1395_rewardAccepted_iff (performed revoked : Bool) :
    article1395RewardAccepted performed revoked = true ↔ performed = true ∧ revoked = false := by
  simp [article1395RewardAccepted]

/--
The indication is to the offeror and concerns replying in the stated period
or, if none is stated, in a reasonable period.
-/
def article1396OfferConstitutesPromise (offerToDeterminatePerson
    clearlyIndicatedIntentToConsiderAndReplyInTime : Bool) : Bool :=
  offerToDeterminatePerson && clearlyIndicatedIntentToConsiderAndReplyInTime

inductive PromiseBeneficiaryElection where
  | none
  | acceptsPromise
  | exercisesOption
  | electsToConcludeImmediately
  deriving Repr, DecidableEq

inductive Article1396ElectionEffect where
  | promiseAlone
  | bothBoundToEnterContract
  | immediateConclusionRoute
  deriving Repr, DecidableEq

def article1396ElectionEffect (election : PromiseBeneficiaryElection) : Article1396ElectionEffect :=
  match election with
  | .none => .promiseAlone
  | .acceptsPromise | .exercisesOption => .bothBoundToEnterContract
  | .electsToConcludeImmediately => .immediateConclusionRoute

inductive Article1397Breach where
  | promiseToContract
  | firstRefusalAgreement
  deriving Repr, DecidableEq

structure Article1397Effects where
  contractOpposableToBeneficiary : Bool
  damagesRemedyPreservedAgainstPromisor : Bool
  damagesRemedyPreservedAgainstOtherContractingParty : Bool
  deriving Repr, DecidableEq

/-- A preserved remedy does not establish liability, causation, or the amount of damages. -/
def article1397Effects (breach : Article1397Breach) (otherPartyContractedInBadFaith : Bool) :
    Article1397Effects :=
  match breach with
  | .promiseToContract | .firstRefusalAgreement =>
    ⟨true, true, otherPartyContractedInBadFaith⟩

/-- Capacity is assessed when consent is manifested, whether expressly or tacitly. -/
def article1398CapacityRequirementMet (capableWhenConsentManifested : Bool) : Bool :=
  capableWhenConsentManifested

inductive Article1399ConsentDefect where
  | error
  | fear
  | lesion
  deriving Repr, DecidableEq

/-- The optional defect must be legally operative under any applicable further conditions. -/
def article1399ConsentMeetsRequirements (free informed : Bool)
    (operativeDefect : Option Article1399ConsentDefect) : Bool :=
  free && informed && operativeDefect.isNone

inductive Article1400ErrorSubject where
  | natureOfContract
  | objectOfPrestation
  | otherEssentialElementDeterminingConsent
  | other
  deriving Repr, DecidableEq

def article1400ErrorVitiatesConsent (subject : Article1400ErrorSubject) (inexcusable : Bool) :
    Bool :=
  !inexcusable && match subject with
    | .natureOfContract | .objectOfPrestation | .otherEssentialElementDeterminingConsent => true
    | .other => false

theorem article1400_inexcusableErrorDoesNotVitiateConsent (subject : Article1400ErrorSubject) :
    article1400ErrorVitiatesConsent subject true = false := rfl

end QuebecLaw.Obligations
