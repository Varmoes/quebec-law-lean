namespace QuebecLaw.Obligations

inductive Article2298GuestProperty where
  | effectsOrBaggageBroughtByGuest
  | acceptedForDeposit
  deriving Repr, DecidableEq

/-- Liability follows the onerous depositary standard, subject to this quantitative cap. -/
def Article2298GuestProperty.ordinaryLiabilityCap (property : Article2298GuestProperty)
    (postedDailyLodgingPrice : Nat) : Nat :=
  match property with
  | .effectsOrBaggageBroughtByGuest => 10 * postedDailyLodgingPrice
  | .acceptedForDeposit => 50 * postedDailyLodgingPrice

structure Article2299GuestValuables where
  documentsMoneyOrOtherValuablesBroughtByGuest : Bool
  appearOfExcessiveValueGivenEstablishment : Bool
  cumbersomeGivenEstablishment : Bool
  dangerous : Bool
  deriving Repr

def Article2299GuestValuables.innkeeperMustAccept (facts : Article2299GuestValuables) : Bool :=
  facts.documentsMoneyOrOtherValuablesBroughtByGuest &&
    !facts.appearOfExcessiveValueGivenEstablishment && !facts.cumbersomeGivenEstablishment &&
    !facts.dangerous

structure Article2299SafekeepingMeasures where
  mayExamine : Bool
  mayRequireClosedOrSealedReceptacle : Bool
  deriving Repr, DecidableEq

def article2299SafekeepingMeasures (propertyHandedOverForDeposit : Bool) :
    Article2299SafekeepingMeasures :=
  ⟨propertyHandedOverForDeposit, propertyHandedOverForDeposit⟩

/-- The guest's use of an in-room safe does not, by itself, establish acceptance for deposit. -/
def article2300InRoomSafeAloneDeemsDepositAccepted : Bool := false

structure Article2301LimitExceptions where
  lossCausedByIntentionalOrGrossFaultOfInnkeeperOrResponsiblePerson : Bool
  refusedDepositInnkeeperWasBoundToAccept : Bool
  failedToTakeNecessaryMeasuresToInformGuestOfLimits : Bool
  deriving Repr

def Article2301LimitExceptions.removesLiabilityCap (facts : Article2301LimitExceptions) : Bool :=
  facts.lossCausedByIntentionalOrGrossFaultOfInnkeeperOrResponsiblePerson ||
    facts.refusedDepositInnkeeperWasBoundToAccept ||
    facts.failedToTakeNecessaryMeasuresToInformGuestOfLimits

theorem Article2301LimitExceptions.removesLiabilityCap_iff
    (facts : Article2301LimitExceptions) :
    facts.removesLiabilityCap = true ↔
      facts.lossCausedByIntentionalOrGrossFaultOfInnkeeperOrResponsiblePerson = true ∨
        facts.refusedDepositInnkeeperWasBoundToAccept = true ∨
        facts.failedToTakeNecessaryMeasuresToInformGuestOfLimits = true := by
  simp [removesLiabilityCap, or_assoc]

inductive InnkeeperLiabilityLimit where
  | capped (amount : Nat)
  | uncappedUnderThisSection
  deriving Repr, DecidableEq

/-- Determines the limit for a loss otherwise within the innkeeper's liability. -/
def innkeeperLiabilityLimit (property : Article2298GuestProperty) (postedDailyLodgingPrice : Nat)
    (exceptions : Article2301LimitExceptions) : InnkeeperLiabilityLimit :=
  if exceptions.removesLiabilityCap then .uncappedUnderThisSection
  else .capped (property.ordinaryLiabilityCap postedDailyLodgingPrice)

structure Article2302RetentionFacts where
  effectsOrBaggageBroughtByGuest : Bool
  outstandingLodgingOrActualServiceCharges : Bool
  guestPersonalPapers : Bool
  guestPersonalEffectsWithoutMarketValue : Bool
  deriving Repr

def Article2302RetentionFacts.mayRetain (facts : Article2302RetentionFacts) : Bool :=
  facts.effectsOrBaggageBroughtByGuest && facts.outstandingLodgingOrActualServiceCharges &&
    !facts.guestPersonalPapers && !facts.guestPersonalEffectsWithoutMarketValue

/-- Disposal requires nonpayment and compliance with the incorporated rules on forgotten property. -/
def article2303MayDispose (propertyLawfullyRetained paymentNotMade
    compliesWithApplicablePropertyBookRules : Bool) : Bool :=
  propertyLawfullyRetained && paymentNotMade && compliesWithApplicablePropertyBookRules

structure Article2304PostingFacts where
  sectionTextPrintedLegibly : Bool
  postedInOffices : Bool
  postedInPublicRooms : Bool
  postedInBedrooms : Bool
  deriving Repr

def Article2304PostingFacts.complies (facts : Article2304PostingFacts) : Bool :=
  facts.sectionTextPrintedLegibly && facts.postedInOffices && facts.postedInPublicRooms &&
    facts.postedInBedrooms

end QuebecLaw.Obligations
