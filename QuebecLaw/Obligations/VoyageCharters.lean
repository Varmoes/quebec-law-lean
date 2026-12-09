namespace QuebecLaw.Obligations

structure Article2021VoyageCharterFacts where
  fullyMannedAndEquippedShipPlacedAtDisposalInWholeOrPart : Bool
  forCarriageOfCargoOnSpecifiedVoyages : Bool
  lessorRetainsNauticalManagement : Bool
  lessorRetainsCommercialManagement : Bool
  deriving Repr

def Article2021VoyageCharterFacts.isVoyageCharter (facts : Article2021VoyageCharterFacts) : Bool :=
  facts.fullyMannedAndEquippedShipPlacedAtDisposalInWholeOrPart &&
    facts.forCarriageOfCargoOnSpecifiedVoyages && facts.lessorRetainsNauticalManagement &&
    facts.lessorRetainsCommercialManagement

structure Article2021ContractParticulars where
  specifiesCargoNatureAndQuantity : Bool
  specifiesLoadingAndDischargePlaces : Bool
  specifiesTimeAllowedForOperations : Bool
  deriving Repr

def Article2021ContractParticulars.complies (facts : Article2021ContractParticulars) : Bool :=
  facts.specifiesCargoNatureAndQuantity && facts.specifiesLoadingAndDischargePlaces &&
    facts.specifiesTimeAllowedForOperations

structure Article2022LessorConduct where
  shipPresentedSeaworthy : Bool
  shipProperlyMannedAndEquippedForVoyage : Bool
  presentedAtAgreedPlaceAndTime : Bool
  keptShipSeaworthy : Bool
  exercisedAllDiligenceWithinMeansToProsecuteVoyage : Bool
  deriving Repr

def Article2022LessorConduct.complies (facts : Article2022LessorConduct) : Bool :=
  facts.shipPresentedSeaworthy && facts.shipProperlyMannedAndEquippedForVoyage &&
    facts.presentedAtAgreedPlaceAndTime && facts.keptShipSeaworthy &&
    facts.exercisedAllDiligenceWithinMeansToProsecuteVoyage

/-- The lessor bears responsibility unless the statutory defence is established. -/
def article2023LessorLiable (lossOrDamageToPropertyReceivedOnBoard
    lessorProvedNoCausalFailureToPerform : Bool) : Bool :=
  lossOrDamageToPropertyReceivedOnBoard && !lessorProvedNoCausalFailureToPerform

/-- The amount assumes liability and inputs for the assessed loss and any applicable contractual limit. -/
def article2023LossWithinStipulatedLimit (assessedLoss : Nat) (contractLimit : Option Nat) : Nat :=
  min assessedLoss (contractLimit.getD assessedLoss)

def article2024CargoLoadingComplies (loadedAgreedQuality loadedAgreedQuantity : Bool) : Bool :=
  loadedAgreedQuality && loadedAgreedQuantity

def article2024FailureToLoadExcusesStipulatedFreight : Bool := false

/-- The optional indemnity is present if the charterer resiliates before loading begins. -/
def article2024ResiliationIndemnity (chartererResiliatedBeforeLoadingStarted : Bool)
    (lessorsInjury stipulatedFreight : Nat) : Option Nat :=
  if chartererResiliatedBeforeLoadingStarted then some (min lessorsInjury stipulatedFreight)
  else none

theorem article2024_resiliationIndemnity_capped (injury freight amount : Nat)
    (award : article2024ResiliationIndemnity true injury freight = some amount) :
    amount ≤ freight := by
  simp [article2024ResiliationIndemnity] at award
  rw [← award]
  exact Nat.min_le_right _ _

inductive Article2025OperationTimeSource where
  | contract
  | reasonableTimeOrPortCustom
  deriving Repr, DecidableEq

def article2025OperationTimeSource (contractSpecifiesTime : Bool) :
    Article2025OperationTimeSource :=
  if contractSpecifiesTime then .contract else .reasonableTimeOrPortCustom

/-- Separately fixed loading and discharge times are not reversible. -/
def article2025MustCountOperationsSeparately (loadingAndDischargeTimesFixedSeparately : Bool) :
    Bool :=
  loadingAndDischargeTimesFixedSeparately

/-- The selected time is notice to the charterer that the ship is ready for the operation. -/
def article2026OperationTimeStartsAt {Time : Type} (shipArrivedAtPortBeforeReadinessNotice : Bool)
    (lessorReadinessNoticeTime : Option Time) : Option Time :=
  if shipArrivedAtPortBeforeReadinessNotice then lessorReadinessNoticeTime else none

/--
The chargeable period for demurrage, as a supplement to freight. Durations
use a common unit and the actual duration reflects time required for the operation.
-/
def article2027DemurrageDuration (allowedTime actualTimeRequired : Nat)
    (overrunAttributableToLessor : Bool) : Nat :=
  if overrunAttributableToLessor then 0 else actualTimeRequired - allowedTime

/-- Qualifying custom-based rates are supplied after assessment of reasonableness. -/
def article2027DemurrageRate {Rate : Type} (contractRate reasonablePortCustomRate : Option Rate)
    (reasonableMaritimeCustomRate : Rate) : Rate :=
  contractRate.getD (reasonablePortCustomRate.getD reasonableMaritimeCustomRate)

inductive Article2028VoyageProgress where
  | inProgress
  | completed
  | completionImpossible (causeAttributableToLessor : Bool)
  deriving Repr, DecidableEq

inductive Article2028FreightConsequence where
  | notYetDueUnderOrdinaryRule
  | ordinaryFreightDue
  | noneDueUnderImpossibilityRule
  | dueProportionatelyToDistanceTravelled
  deriving Repr, DecidableEq

def article2028FreightConsequence (progress : Article2028VoyageProgress) :
    Article2028FreightConsequence :=
  match progress with
  | .inProgress => .notYetDueUnderOrdinaryRule
  | .completed => .ordinaryFreightDue
  | .completionImpossible true => .noneDueUnderImpossibilityRule
  | .completionImpossible false => .dueProportionatelyToDistanceTravelled

inductive Article2029SuperiorForceEvent where
  | voyageImpossibleBeforeCommencement
  | temporarilyPreventsSailingOrContinuingVoyage
  deriving Repr, DecidableEq

inductive Article2029SuperiorForceEffect where
  | resolvedByLawWithoutDamagesToEitherParty
  | continuesWithoutFreightReductionOrDelayDamages
  deriving Repr, DecidableEq

def article2029SuperiorForceEffect (event : Article2029SuperiorForceEvent) :
    Article2029SuperiorForceEffect :=
  match event with
  | .voyageImpossibleBeforeCommencement => .resolvedByLawWithoutDamagesToEitherParty
  | .temporarilyPreventsSailingOrContinuingVoyage =>
    .continuesWithoutFreightReductionOrDelayDamages

end QuebecLaw.Obligations
