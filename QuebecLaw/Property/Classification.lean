namespace QuebecLaw.Property

/-- Article 898.1. Animals form a distinct legal category, with property rules
applicable alongside the specific statutes protecting animals. -/
inductive LegalSubject where
  | animal
  | property
  deriving DecidableEq, Repr

structure AnimalLegalStatus where
  subject : LegalSubject
  sentient : Bool
  hasBiologicalNeeds : Bool
  propertyRulesApply : Bool
  specificAnimalProtectionStatutesApply : Bool
  deriving DecidableEq, Repr

def article898_1AnimalLegalStatus : AnimalLegalStatus :=
  ⟨.animal, true, true, true, true⟩

inductive PropertyForm where
  | corporeal
  | incorporeal
  deriving DecidableEq, Repr

inductive PropertyKind where
  | immovable
  | movable
  deriving DecidableEq, Repr

/-- Article 899. The movable or immovable classification applies to both
corporeal and incorporeal property. -/
structure PropertyClassification where
  form : PropertyForm
  kind : PropertyKind
  deriving DecidableEq, Repr

inductive LandObject where
  | land
  | permanentConstructionOrWorkOnLand
  | integralPart
  | unseparatedPlantOrMineral
  | soilProductSubjectToDisposition
  | other
  deriving DecidableEq, Repr

def article900Classification : LandObject → Option PropertyKind
  | .land | .permanentConstructionOrWorkOnLand | .integralPart |
      .unseparatedPlantOrMineral => some .immovable
  | .soilProductSubjectToDisposition | .other => none

def article900MayTreatAsMovable : LandObject → Bool
  | .soilProductSubjectToDisposition => true
  | _ => false

def article901IntegralPart (incorporated losesIndividuality ensuresUtility : Bool) : Bool :=
  incorporated && losesIndividuality && ensuresUtility

def article902RetainsImmovableCharacter
    (integralPart temporarilyDetached destinedForReplacement : Bool) : Bool :=
  integralPart && temporarilyDetached && destinedForReplacement

/-- Article 903. The first input includes continued attachment to the immovable. -/
def article903AttachedMovableTreatedAsImmovable
    (remainsPermanentlyPhysicallyAttached retainsIndividuality notIncorporated ensuresUtility
      usedForEnterpriseOrActivities : Bool) : Bool :=
  remainsPermanentlyPhysicallyAttached && retainsIndividuality && notIncorporated &&
    ensuresUtility && !usedForEnterpriseOrActivities

inductive ImmovableRightOrAction where
  | realRightInImmovable
  | actionToAssertSuchRight
  | actionToObtainPossession
  | other
  deriving DecidableEq, Repr

def article904ClassifiedAsImmovable (kind : ImmovableRightOrAction) : Bool :=
  kind != .other

def article905MovableByTransportability (transportable : Bool) : Bool :=
  transportable

def article906DeemedCorporealMovable (waveOrEnergy harnessedAndPutToUse : Bool) : Bool :=
  waveOrEnergy && harnessedAndPutToUse

def article907Classification (statutoryClassification : Option PropertyKind) : PropertyKind :=
  statutoryClassification.getD .movable

/-- Article 908. This classification is relative to the property relationship. -/
inductive PropertyEconomicKind where
  | capital
  | fruits
  | revenues
  deriving DecidableEq, Repr

inductive CapitalBasis where
  | producesFruitsOrRevenues
  | usedForEnterprise
  | corporateOrPartnershipShare
  | reinvestmentOfFruitsOrRevenues
  | disposalProceedsOrReinvestment
  | replacementIndemnity
  | intellectualOrIndustrialPropertyRight
  | proceedsWithoutAlienatingIntellectualOrIndustrialRight
  | loanInstrumentPayableInCash
  | rightTendingToIncreaseCapital
  deriving DecidableEq, Repr

def article909Capital (basis : CapitalBasis) : Bool :=
  basis != .proceedsWithoutAlienatingIntellectualOrIndustrialRight

def article910FruitsOrRevenues
    (producedWithoutAlteringSubstance derivedFromUseOfCapital rightTendingToIncreaseYield :
      Bool) : Bool :=
  producedWithoutAlteringSubstance || derivedFromUseOfCapital || rightTendingToIncreaseYield

inductive YieldBasis where
  | spontaneousProduce
  | cultivationOrWorkingOfLand
  | animalIncreaseOrProduce
  | rentOrInterest
  | dividend (distributionOfCapital : Bool)
  | leaseResiliationOrRenewalOrPrepayment
  | similarReceipt
  deriving DecidableEq, Repr

def article910ClassifyYield : YieldBasis → PropertyEconomicKind
  | .spontaneousProduce | .cultivationOrWorkingOfLand | .animalIncreaseOrProduce => .fruits
  | .rentOrInterest | .dividend false | .leaseResiliationOrRenewalOrPrepayment |
      .similarReceipt => .revenues
  | .dividend true => .capital

end QuebecLaw.Property
