namespace QuebecLaw.Obligations

inductive Article2660HypothecaryPower where
  | followChargedProperty
  | takePossession
  | takeInPayment
  | sell
  | causeSale
  | preferenceOnSaleProceedsAccordingToRank
  deriving Repr, DecidableEq

/-- An eligible hypothec is a real right over movable or immovable property securing performance. -/
def article2660HasHypothecNature (realRightOnMovableOrImmovable
    propertyChargedForPerformanceOfObligation : Bool) : Bool :=
  realRightOnMovableOrImmovable && propertyChargedForPerformanceOfObligation

/-- Enumerates the statutory powers, subject to separate enforcement and rank rules. -/
def article2660HypothecaryPowers : List Article2660HypothecaryPower :=
  [.followChargedProperty, .takePossession, .takeInPayment, .sell, .causeSale,
    .preferenceOnSaleProceedsAccordingToRank]

/-- This checks the accessory-right condition rather than all grounds of validity. -/
def article2661AccessoryConditionMet (securedObligationSubsists : Bool) : Bool :=
  securedObligationSubsists

inductive Article2662ChargedExtent where
  | allChargedProperty
  | anyChargedItem
  | anyPartOfChargedItem
  deriving Repr, DecidableEq

/-- The entire hypothec subsists over each statutory extent despite divisibility. -/
def Article2662ChargedExtent.entireHypothecSubsists (_extent : Article2662ChargedExtent) :
    Bool :=
  true

def article2663OpposabilityPublicationConditionMet (publishedUnderApplicableBook : Bool) :
    Bool :=
  publishedUnderApplicableBook

inductive Article2664HypothecSource where
  | conventional
  | legal
  deriving Repr, DecidableEq

/-- The source must be identified and the legally authorized conditions and form met. -/
def article2664HypothecationRequirementsMet (source : Option Article2664HypothecSource)
    (authorizedConditionsMet authorizedFormUsed : Bool) : Bool :=
  source.isSome && authorizedConditionsMet && authorizedFormUsed

inductive Article2665PropertyCharacter where
  | movable
  | universalityOfMovables
  | immovable
  | universalityOfImmovables
  deriving Repr, DecidableEq

inductive Article2665HypothecCharacter where
  | movableWithoutDelivery
  | movableWithDeliveryPledge
  | immovable
  deriving Repr, DecidableEq

/-- Delivery is a supplied classification when applicable; creation conditions are separate. -/
def Article2665PropertyCharacter.hypothecCharacter (property : Article2665PropertyCharacter)
    (withDelivery : Bool) : Article2665HypothecCharacter :=
  match property with
  | .movable | .universalityOfMovables =>
    if withDelivery then .movableWithDeliveryPledge else .movableWithoutDelivery
  | .immovable | .universalityOfImmovables => .immovable

inductive Article2666ChargedPropertyScope where
  | specificCorporealOrIncorporealProperty (count : Nat)
  | allPropertyInUniversality
  deriving Repr, DecidableEq

/-- Other rules determine which grantors and universalities qualify. -/
def Article2666ChargedPropertyScope.withinStatutoryDescription
    (scope : Article2666ChargedPropertyScope) : Bool :=
  match scope with
  | .specificCorporealOrIncorporealProperty count => decide (0 < count)
  | .allPropertyInUniversality => true

inductive Article2667CostClass where
  | legitimateRecoveryCost
  | legitimateChargedPropertyConservationCost
  | professionalServiceFee
  | other
  deriving Repr, DecidableEq

structure Article2667Cost where
  amount : Nat
  kind : Article2667CostClass
  deriving Repr

def Article2667Cost.securedAmount (cost : Article2667Cost) : Nat :=
  match cost.kind with
  | .legitimateRecoveryCost | .legitimateChargedPropertyConservationCost => cost.amount
  | .professionalServiceFee | .other => 0

/-- Costs must be independently assessed and included at most once; amounts share a unit. -/
def article2667SecuredAmount (capital accruedInterest : Nat) (costs : List Article2667Cost) :
    Nat :=
  capital + accruedInterest + (costs.map Article2667Cost.securedAmount).sum

structure Article2668PropertyFacts where
  exemptFromSeizure : Bool
  movableBelongingToDebtor : Bool
  furnishesPrincipalResidence : Bool
  usedByHousehold : Bool
  necessaryToHouseholdLife : Bool
  deriving Repr

def Article2668PropertyFacts.hypothecationBarred (facts : Article2668PropertyFacts) : Bool :=
  facts.exemptFromSeizure ||
    (facts.movableBelongingToDebtor && facts.furnishesPrincipalResidence &&
      facts.usedByHousehold && facts.necessaryToHouseholdLife)

/-- Extinction of the dismemberment does not itself extend a bare-ownership hypothec. -/
def article2669BareOwnershipHypothecExtendsToFullOwnership : Bool :=
  false

/-- For property of another or future property, charge begins when the grantor acquires the right. -/
def article2670HypothecBeginsToCharge (grantorAcquiredHypothecatedRight : Bool) : Bool :=
  grantorAcquiredHypothecatedRight

def article2671HypothecExtendsByAccession (unitedToChargedPropertyByAccession : Bool) : Bool :=
  unitedToChargedPropertyByAccession

structure Article2672AttachmentFacts where
  movableChargedBySubsistingHypothec : Bool
  permanentlyPhysicallyAttachedOrJoinedToImmovable : Bool
  retainsIndividuality : Bool
  incorporatedWithImmovable : Bool
  deriving Repr

/-- Retention of movable character under art. 2672 is for enforcement of the hypothec. -/
def Article2672AttachmentFacts.retainsMovableCharacterForEnforcement
    (facts : Article2672AttachmentFacts) : Bool :=
  facts.movableChargedBySubsistingHypothec && facts.permanentlyPhysicallyAttachedOrJoinedToImmovable &&
    facts.retainsIndividuality && !facts.incorporatedWithImmovable

inductive Article2673NewMovableOrigin where
  | transformationOfChargedProperty
  | mixtureOrCombinationIncludingChargedMovables
  | other
  deriving Repr, DecidableEq

def Article2673NewMovableOrigin.hypothecChargesResult (origin : Article2673NewMovableOrigin) :
    Bool :=
  origin != .other

/-- A new owner is bound, including one acquiring by movable accession. -/
def Article2673NewMovableOrigin.hypothecBindsNewOwner (origin : Article2673NewMovableOrigin)
    (ownerAcquiredResultingMovable : Bool) : Bool :=
  origin.hypothecChargesResult && ownerAcquiredResultingMovable

end QuebecLaw.Obligations
