namespace QuebecLaw.Obligations

structure Article2480PolicyFacts where
  generalPolicyParticularsMet : Bool
  statesApplicableExclusionsBeyondOrdinaryMeaning : Bool
  statesApplicableObjectOrClassLimitations : Bool
  statesInsuredCancellationConditions : Bool
  statesPostLossReinstatementOrContinuationConditions : Bool
  deriving Repr

def Article2480PolicyFacts.checkParticulars (facts : Article2480PolicyFacts) : Bool :=
  facts.generalPolicyParticularsMet && facts.statesApplicableExclusionsBeyondOrdinaryMeaning &&
    facts.statesApplicableObjectOrClassLimitations && facts.statesInsuredCancellationConditions &&
    facts.statesPostLossReinstatementOrContinuationConditions

/-- The direct and immediate injury test uses facts at the time of loss. -/
def article2481InsurableInterestAtLoss (lossMayCauseDirectInjury
    lossMayCauseImmediateInjury : Bool) : Bool :=
  lossMayCauseDirectInjury && lossMayCauseImmediateInjury

inductive Article2482PropertyKind where
  | future
  | incorporeal
  | other
  deriving Repr, DecidableEq

/-- The two categories whose eligibility is expressly recognized by article 2482. -/
def Article2482PropertyKind.eligibilityExpresslyRecognized (kind : Article2482PropertyKind) :
    Bool :=
  match kind with
  | .future | .incorporeal => true
  | .other => false

inductive Article2483BeneficiaryClass where
  | policyholder
  | knownOtherBeneficiary
  | potentialOtherBeneficiary
  deriving Repr, DecidableEq

inductive Article2483ClauseEffect where
  | insuranceForPolicyholderBenefit
  | stipulationForAnother
  deriving Repr, DecidableEq

/-- A clause taken out on behalf of whomever it may concern. -/
def article2483ClauseEffect (beneficiary : Article2483BeneficiaryClass) :
    Article2483ClauseEffect :=
  match beneficiary with
  | .policyholder => .insuranceForPolicyholderBenefit
  | .knownOtherBeneficiary | .potentialOtherBeneficiary => .stipulationForAnother

def Article2483BeneficiaryClass.owesPremium (beneficiary : Article2483BeneficiaryClass) : Bool :=
  beneficiary == .policyholder

def article2483DefenseOpposableToBeneficiary (insurerCouldRaiseDefenseAgainstPolicyholder : Bool) :
    Bool :=
  insurerCouldRaiseDefenseAgainstPolicyholder

/-- Applies article 2484 using article 2481's loss-time interest assessment. -/
def article2484PropertyInsuranceNullForLackOfInterest (insuredHasInsurableInterestAtLoss : Bool) :
    Bool :=
  !insuredHasInsurableInterestAtLoss

inductive Article2485Loss where
  | immediateConsequenceOfFireOrCombustion
  | removalDamageAsImmediateFireConsequence
  | damageFromMeansToExtinguishFire
  | disappearanceOfInsuredThingDuringFire (insurerProvedUncoveredTheft : Bool)
  | solelyHeatWithoutFireOrCommencement
  | lightning
  | fuelExplosion
  | other
  deriving Repr, DecidableEq

inductive Article2485CoverageEffect where
  | insurerMustRepairImmediateFireDamage
  | insurerCoversDisappearance
  | insurerMustRepairEvenAbsentFire
  | noCoverageEstablishedUnderArticle2485
  deriving Repr, DecidableEq

/--
Classifies the specified fire policy rule. The supplied policy exception
concerns the immediate fire damage route. Other statutory exclusions and the
enforceability of policy terms are assessed separately.
-/
def article2485CoverageEffect (loss : Article2485Loss)
    (policyExceptionAppliesToImmediateFireDamage : Bool) : Article2485CoverageEffect :=
  match loss with
  | .immediateConsequenceOfFireOrCombustion | .removalDamageAsImmediateFireConsequence |
    .damageFromMeansToExtinguishFire =>
    if policyExceptionAppliesToImmediateFireDamage then .noCoverageEstablishedUnderArticle2485
    else .insurerMustRepairImmediateFireDamage
  | .disappearanceOfInsuredThingDuringFire insurerProvedUncoveredTheft =>
    if insurerProvedUncoveredTheft then .noCoverageEstablishedUnderArticle2485
    else .insurerCoversDisappearance
  | .lightning | .fuelExplosion => .insurerMustRepairEvenAbsentFire
  | .solelyHeatWithoutFireOrCommencement | .other => .noCoverageEstablishedUnderArticle2485

inductive Article2486Cause where
  | foreignOrCivilWar
  | riotOrCivilDisturbance
  | nuclearExplosion
  | volcanicEruption
  | earthquake
  | otherCataclysm
  | other
  deriving Repr, DecidableEq

/-- The event must have caused the fire or explosion that produced the damage. -/
def article2486ExcludedUnderFireRule (damageDueToFireOrExplosion : Bool)
    (causeOfFireOrExplosion : Article2486Cause) : Bool :=
  damageDueToFireOrExplosion && (causeOfFireOrExplosion != .other)

def article2487InsurerMustRepairRescueDamage (insuredPropertyDamaged
    damageCausedByMeasuresToSaveOrProtectIt : Bool) : Bool :=
  insuredPropertyDamaged && damageCausedByMeasuresToSaveOrProtectIt

def article2488CoveredByGeneralDescription (insuranceDescribesThingsGenerallyByPlace
    ofSameKind atSpecifiedPlaceAtLoss : Bool) : Bool :=
  insuranceDescribesThingsGenerallyByPlace && ofSameKind && atSpecifiedPlaceAtLoss

inductive Article2489ClassRestriction where
  | expresslyExcluded
  | insuredOnlyForLimitedAmount (amountInCents : Nat)
  | none
  deriving Repr, DecidableEq

inductive Article2489ClassCoverage where
  | notCovered
  | coveredUpToAmount (amountInCents : Nat)
  | coveredUnderGeneralDescription
  deriving Repr, DecidableEq

def article2489ClassCoverage (coversFurnishedResidenceOrMovablePropertyGenerally : Bool)
    (restriction : Article2489ClassRestriction) : Option Article2489ClassCoverage :=
  if coversFurnishedResidenceOrMovablePropertyGenerally then
    some <| match restriction with
      | .expresslyExcluded => .notCovered
      | .insuredOnlyForLimitedAmount amount => .coveredUpToAmount amount
      | .none => .coveredUnderGeneralDescription
  else none

end QuebecLaw.Obligations
