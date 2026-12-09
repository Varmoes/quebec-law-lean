namespace QuebecLaw.Prescription

inductive Article2910RightKind where
  | ownership
  | dismembermentOfOwnership
  | other
  deriving Repr, DecidableEq

def Article2910RightKind.acquirableThroughPossession (kind : Article2910RightKind) : Bool :=
  kind != .other

/-- The conditions for useful possession are supplied from the Book on Property. -/
def article2911PossessionQualifies (possessionConformsToPropertyRules : Bool) : Bool :=
  possessionConformsToPropertyRules

inductive Article2912SuccessorTitle where
  | particular
  | universal
  | general
  deriving Repr, DecidableEq

inductive Article2912PossessionEffect where
  | mayJoinPossessionToPredecessors
  | continuesPredecessorsPossession
  deriving Repr, DecidableEq

def Article2912SuccessorTitle.possessionEffect (title : Article2912SuccessorTitle) :
    Article2912PossessionEffect :=
  match title with
  | .particular => .mayJoinPossessionToPredecessors
  | .universal | .general => .continuesPredecessorsPossession

/-- Merely extending detention past the agreed term does not turn it into qualifying possession. -/
def article2913DetentionCanGroundPrescription (_extendsBeyondAgreedTerm : Bool) : Bool :=
  false

inductive Article2914InterversionCause where
  | titleFromThirdPerson
  | actIncompatibleWithPrecariousHolding
  deriving Repr, DecidableEq

/--
Classification of the interversion cause and actual owner knowledge are
supplied. The returned day is when the qualifying possession can begin to count.
-/
def article2914EffectiveFrom (cause : Option Article2914InterversionCause)
    (dayOwnerLearnedOfCause : Option Int) : Option Int :=
  if cause.isSome then dayOwnerLearnedOfCause else none

/-- Determines only that dismemberment or precarious holding does not bar the third person. -/
def article2915ThirdPersonMayPrescribeAgainstOwner (claimantIsThirdPerson
    propertyDismemberedOrHeldPrecariously : Bool) : Bool :=
  claimantIsThirdPerson && propertyDismemberedOrHeldPrecariously

inductive Article2916PossessorRole where
  | institute
  | universalSuccessorOfInstitute
  | generalSuccessorOfInstitute
  | other
  deriving Repr, DecidableEq

/-- Assumes prescription is asserted against the substitute. -/
def Article2916PossessorRole.barredBeforeOpening (role : Article2916PossessorRole)
    (substitutionOpened : Bool) : Bool :=
  role != .other && !substitutionOpened

inductive AcquisitivePeriodUnit where
  | days
  | months
  | years
  deriving Repr, DecidableEq

structure AcquisitivePeriod where
  amount : Nat
  unit : AcquisitivePeriodUnit
  deriving Repr, DecidableEq

/-- A special period must be one determined by law. -/
def article2917AcquisitivePeriod (specialStatutoryPeriod : Option AcquisitivePeriod) :
    AcquisitivePeriod :=
  specialStatutoryPeriod.getD ⟨10, .years⟩

/--
Article 2918 concerns an immovable possessed as owner for ten years and
requires the judicial application route; filing is not a grant of title.
-/
def article2918ConditionsMetForJudicialRoute (possessedImmovableAsOwner
    judicialApplicationMade : Bool) (qualifyingYearsAsOwner : Nat) : Bool :=
  possessedImmovableAsOwner && judicialApplicationMade && decide (10 ≤ qualifyingYearsAsOwner)

/-- Applies to qualifying possession in good faith of movable property. -/
def article2919MayAcquireMovable (qualifyingGoodFaithPossession : Bool)
    (completedYearsSinceOwnerDispossessed : Nat) : Bool :=
  qualifyingGoodFaithPossession && decide (3 ≤ completedYearsSinceOwnerDispossessed)

/--
The owner's right to revendicate during the article 2919 three-year period,
unless the movable was acquired under judicial authority.
-/
def article2919RevindicationAvailableWithinPeriod (acquiredUnderJudicialAuthority : Bool)
    (completedYearsSinceOwnerDispossessed : Nat) : Bool :=
  !acquiredUnderJudicialAuthority && decide (completedYearsSinceOwnerDispossessed < 3)

/--
Assesses good faith at acquisition for this acquirer and each prior
acquirer whose possession is joined. The start of effective possession is separate.
-/
def article2920GoodFaithRequirementMet (currentAcquirerInGoodFaithWhenAcquiring : Bool)
    (joinedPriorAcquirersGoodFaithWhenAcquiring : List Bool) : Bool :=
  currentAcquirerInGoodFaithWhenAcquiring && joinedPriorAcquirersGoodFaithWhenAcquiring.all id

end QuebecLaw.Prescription
