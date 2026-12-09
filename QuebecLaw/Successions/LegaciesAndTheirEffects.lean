namespace QuebecLaw.Successions

def article736PropertyDevolvesIntestate (testamentaryProvisionEffective : Bool) : Bool :=
  !testamentaryProvisionEffective

inductive Article737LegacyClass where
  | universal
  | generalTitle
  | particularTitle
  deriving Repr, DecidableEq

/-- The second argument is the classified result of the testator sufficiently
expressing a different intention. -/
def article737LegacyClassification (defaultClass : Article737LegacyClass)
    (sufficientlyExpressedDifferentIntention : Option Article737LegacyClass) :
    Article737LegacyClass :=
  sufficientlyExpressedDifferentIntention.getD defaultClass

def article738HeirAtOpening (legacyClass : Article737LegacyClass) (accepted : Bool) : Bool :=
  accepted && legacyClass != .particularTitle

inductive Article739SeisinEvent where
  | death
  | eventGivingEffectToLegacy
  deriving Repr, DecidableEq

def article739ParticularLegateeSeisin (accepted : Bool)
    (applicableEvent : Article739SeisinEvent) : Option Article739SeisinEvent :=
  if accepted then some applicableEvent else none

def article739DebtLiabilityCeiling (valueOfPropertyTaken debtsValue otherSuccessionPropertyValue :
    Nat) : Nat :=
  min valueOfPropertyTaken (debtsValue - otherSuccessionPropertyValue)

def article740ParticularLegateeCanReceive (hasQualitiesRequiredToInherit unworthy : Bool) :
    Bool :=
  hasQualitiesRequiredToInherit && !unworthy

inductive Article740UnworthinessTarget where
  | heir
  | colegateeByParticularTitle
  | other
  deriving Repr, DecidableEq

def article740ParticularLegateeMayApply (target : Article740UnworthinessTarget) : Bool :=
  target != .other

inductive Article741SuccessorRule where
  | deliberation
  | exerciseOfOption
  | effectsOfOption
  deriving Repr, DecidableEq

def article741RulesApplicableToParticularLegatee : List Article741SuccessorRule :=
  [.deliberation, .exerciseOfOption, .effectsOfOption]

inductive Article742ParticularLegateeRule where
  | petitionOfInheritance (adaptedAsRequired : Bool)
  | effectsOnTransmission (adaptedAsRequired : Bool)
  | otherBookProvisionConcerningLegatees
  deriving Repr, DecidableEq

def article742RuleApplies : Article742ParticularLegateeRule → Bool
  | .petitionOfInheritance adapted | .effectsOnTransmission adapted => adapted
  | .otherBookProvisionConcerningLegatees => true

inductive Article742_1TestatorRelation where
  | personWhoCommittedAssault
  | relativeOfPersonWhoCommittedAssault
  | other
  deriving Repr, DecidableEq

def article742_1DeemedFirstDegreeDescendant (bornAsResultOfProvedAssault
    sufficientlyExpressedContraryIntention : Bool) (testator : Article742_1TestatorRelation) :
    Bool :=
  bornAsResultOfProvedAssault && !sufficientlyExpressedContraryIntention && testator != .other

def article742_1RecognizingJudgmentMayProveAssault (judgmentRecognizesExistence : Bool) : Bool :=
  judgmentRecognizesExistence

def article742_2CourtMayOrderAnalysis (forArticle742_1 assaultProved : Bool) : Bool :=
  forArticle742_1 && assaultProved

structure Article742_2OrderConditions where
  protectsIntegrityOrRespectForBodyAsFarAsPossible : Bool
  specifiesNatureDateAndPlace : Bool
  specifiesExpert : Bool
  specifiesUseOfSample : Bool
  specifiesConfidentialityOfResults : Bool
  deriving Repr

def article742_2ConditionsCompliant (conditions : Article742_2OrderConditions) : Bool :=
  conditions.protectsIntegrityOrRespectForBodyAsFarAsPossible &&
    conditions.specifiesNatureDateAndPlace && conditions.specifiesExpert &&
    conditions.specifiesUseOfSample && conditions.specifiesConfidentialityOfResults

def article742_2CourtMayDrawNegativePresumption (analysisOrdered unjustifiedRefusal : Bool) :
    Bool :=
  analysisOrdered && unjustifiedRefusal

inductive Article743AccrualStart where
  | openingOfSuccession
  | provisionTakesEffect
  deriving Repr, DecidableEq

def article743FruitAndRevenueAccrualStart (effectiveAtOpening : Bool) : Article743AccrualStart :=
  if effectiveAtOpening then .openingOfSuccession else .provisionTakesEffect

def article744DeliveryCompliant (conditionAsAtDeath accessoriesIncluded : Bool) : Bool :=
  conditionAsAtDeath && accessoriesIncluded

def article744AttachedSecurityRightDelivered (rightAttachedToBequeathedSecurity
    rightAlreadyExercised : Bool) : Bool :=
  rightAttachedToBequeathedSecurity && !rightAlreadyExercised

def article745PresumedIncluded (accessoryOrAnnexedImmovable acquiredAfterWillSigned
    formsWholeWithBequeathedImmovable : Bool) : Bool :=
  accessoryOrAnnexedImmovable && acquiredAfterWillSigned && formsWholeWithBequeathedImmovable

def article746OperationPresumedIncluded (acquiredOrCreatedAfterWillSigned
    formsEconomicUnitWithBequeathedEnterpriseAtDeath : Bool) : Bool :=
  acquiredOrCreatedAfterWillSigned && formsEconomicUnitWithBequeathedEnterpriseAtDeath

inductive Article747LegacyRight where
  | term (testatorDied : Bool)
  | condition (purelyPersonal : Bool)
  deriving Repr, DecidableEq

def article747TermRightAcquiredAtDeath (testatorDied : Bool) : Bool :=
  testatorDied

def article747RightTransmissible : Article747LegacyRight → Bool
  | .term died => died
  | .condition personal => !personal

end QuebecLaw.Successions
