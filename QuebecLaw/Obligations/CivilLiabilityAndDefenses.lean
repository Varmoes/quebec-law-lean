import QuebecLaw.Obligations.SimulationAndCivilLiability

namespace QuebecLaw.Obligations

inductive CivilFaultDegree where
  | ordinary
  | gross
  | intentional
  deriving Repr, DecidableEq

def CivilFaultDegree.isIntentionalOrGross (fault : CivilFaultDegree) : Bool :=
  match fault with
  | .intentional | .gross => true
  | .ordinary => false

/--
Checks the exception to article 1461's protection for a custodian of an
adult not endowed with reason. The supplied fault concerns the custodian's
own exercise of custody.
-/
def article1461CustodyProtectionException (custodianFault : Option CivilFaultDegree) : Bool :=
  custodianFault.any CivilFaultDegree.isIntentionalOrGross

/-- The counterfactual wrongfulness of the person’s conduct is a necessary condition. -/
def article1462NecessaryFaultConditionMet (conductWouldOtherwiseBeWrongful : Bool) : Bool :=
  conductWouldOtherwiseBeWrongful

inductive Article1463PrincipalEffect where
  | reparationWithRecourseAgainstSubordinate
  | requirementsNotEstablished
  deriving Repr, DecidableEq

def article1463PrincipalEffect (principalSubordinateRelationship
    performingDuties : Bool) (injuryCausedBySubordinateFault : Option CivilInjuryKind) :
    Article1463PrincipalEffect :=
  if principalSubordinateRelationship && performingDuties &&
      injuryCausedBySubordinateFault.isSome then
    .reparationWithRecourseAgainstSubordinate
  else
    .requirementsNotEstablished

inductive Article1464Circumstance where
  | illegalAct
  | beyondAuthority
  | unauthorizedAct
  | actedAsPeaceOfficer
  | other
  deriving Repr, DecidableEq

/-- Checks only whether this circumstance alone is insufficient to displace performance of duties. -/
def article1464CircumstanceAloneDoesNotDisplaceDuties (stateOrPublicLegalPersonSubordinate : Bool)
    (circumstance : Article1464Circumstance) : Bool :=
  stateOrPublicLegalPersonSubordinate &&
    match circumstance with
    | .illegalAct | .beyondAuthority | .unauthorizedAct | .actedAsPeaceOfficer => true
    | .other => false

def article1465CustodianMustMakeReparation (custodyOfThing : Bool)
    (injuryCausedByAutonomousAct : Option CivilInjuryKind)
    (provedNoFault : Bool) : Bool :=
  custodyOfThing && injuryCausedByAutonomousAct.isSome && !provedNoFault

theorem article1465_custodianMustMakeReparation_iff (custody : Bool)
    (injury : Option CivilInjuryKind) (provedNoFault : Bool) :
    article1465CustodianMustMakeReparation custody injury provedNoFault = true ↔
      custody = true ∧ injury.isSome = true ∧ provedNoFault = false := by
  simp [article1465CustodianMustMakeReparation, and_assoc]

structure Article1466AnimalLiability where
  ownerMustMakeReparation : Bool
  userAlsoLiable : Bool
  deriving Repr, DecidableEq

/-- The owner's liability under article 1466 does not turn on present custody. -/
def article1466AnimalLiability (injuryCausedByAnimal : Option CivilInjuryKind)
    (userMakingUseWhenInjuryCaused : Bool) : Article1466AnimalLiability :=
  ⟨injuryCausedByAnimal.isSome, injuryCausedByAnimal.isSome && userMakingUseWhenInjuryCaused⟩

inductive Article1467RuinExtent where
  | total
  | partialRuin
  deriving Repr, DecidableEq

inductive Article1467OriginOfRuin where
  | lackOfRepair
  | constructionDefect
  | other
  deriving Repr, DecidableEq

/-- Evaluates the owner's rule for classified total or partial ruin of the immovable. -/
def article1467OwnerMustMakeReparation (ownsImmovable : Bool)
    (_extent : Article1467RuinExtent) (origin : Article1467OriginOfRuin)
    (injuryCausedByRuin : Option CivilInjuryKind) : Bool :=
  ownsImmovable && injuryCausedByRuin.isSome &&
    match origin with
    | .lackOfRepair | .constructionDefect => true
    | .other => false

inductive Article1468MovableSupplierRole where
  | manufacturer
  | distributesUnderOwnNameOrAsOwn
  | supplier
  | other
  deriving Repr, DecidableEq

/--
Classifies a covered role in a movable's distribution chain and injury to a
third person caused by a safety defect. Incorporation of the movable in
an immovable does not by itself remove it from the rule.
-/
def article1468MustMakeReparation (role : Article1468MovableSupplierRole)
    (thirdPersonInjuryCausedBySafetyDefect : Option CivilInjuryKind) : Bool :=
  thirdPersonInjuryCausedBySafetyDefect.isSome &&
    match role with
    | .manufacturer | .distributesUnderOwnNameOrAsOwn | .supplier => true
    | .other => false

/--
Applies the expected-safety standard after classification in light of all
the circumstances. Listed defect examples are relevant to that assessment.
-/
def article1469HasSafetyDefect (providesSafetyNormallyExpected : Bool) : Bool :=
  !providesSafetyNormallyExpected

structure Article1470EventFacts where
  unforeseeable : Bool
  irresistible : Bool
  deriving Repr

/-- The two criteria apply to an external cause as well as any other event. -/
def Article1470EventFacts.qualifiesAsSuperiorForce (facts : Article1470EventFacts) : Bool :=
  facts.unforeseeable && facts.irresistible

def article1470SuperiorForceDefense (event : Article1470EventFacts)
    (provedInjuryResultedFromEvent undertookToMakeReparation : Bool) : Bool :=
  event.qualifiesAsSuperiorForce && provedInjuryResultedFromEvent &&
    !undertookToMakeReparation

theorem article1470_superiorForceDefense_iff (event : Article1470EventFacts)
    (proved undertook : Bool) :
    article1470SuperiorForceDefense event proved undertook = true ↔
      event.unforeseeable = true ∧ event.irresistible = true ∧ proved = true ∧ undertook = false := by
  simp [article1470SuperiorForceDefense, Article1470EventFacts.qualifiesAsSuperiorForce, and_assoc]

inductive Article1471BeneficialAct where
  | comesToAssistanceOfAnother
  | gratuitousDispositionForAnother (unselfishMotive : Bool)
  | other
  deriving Repr, DecidableEq

/-- The optional degree concerns the actor's own fault that caused the injury. -/
def article1471Exempt (act : Article1471BeneficialAct)
    (ownFaultCausingInjury : Option CivilFaultDegree) : Bool :=
  let qualifyingAct := match act with
    | .comesToAssistanceOfAnother => true
    | .gratuitousDispositionForAnother unselfish => unselfish
    | .other => false
  qualifyingAct && !(ownFaultCausingInjury.any CivilFaultDegree.isIntentionalOrGross)

/-- Purpose of public health or safety may support the general-interest showing. -/
def article1472TradeSecretDefense (injuryCausedByTradeSecretDisclosure
    provedGeneralInterestPrevailedOverSecrecy : Bool) : Bool :=
  injuryCausedByTradeSecretDisclosure && provedGeneralInterestPrevailedOverSecrecy

end QuebecLaw.Obligations
