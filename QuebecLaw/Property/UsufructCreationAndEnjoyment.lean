import QuebecLaw.Property.Classification

namespace QuebecLaw.Property

/-- Article 1119. Each listed dismemberment is a real right. -/
inductive OwnershipDismemberment where
  | usufruct
  | use
  | servitude
  | emphyteusis
  deriving DecidableEq, Repr

structure UsufructGrant where
  useGranted : Bool
  enjoymentGranted : Bool
  ownedByAnother : Bool
  limitedInDuration : Bool
  substancePreservationRequired : Bool

def article1120UsufructElementsMet (grant : UsufructGrant) : Bool :=
  grant.useGranted && grant.enjoymentGranted && grant.ownedByAnother &&
    grant.limitedInDuration && grant.substancePreservationRequired

inductive UsufructSource where
  | contract
  | will
  | law
  | judgment (casePrescribedByLaw : Bool)
  deriving DecidableEq, Repr

def article1121EstablishmentRoute : UsufructSource → Bool
  | .contract | .will | .law => true
  | .judgment authorized => authorized

inductive UsufructBeneficiaryArrangement where
  | single
  | joint
  | successive
  deriving DecidableEq, Repr

def article1122BeneficiariesEligible (arrangement : UsufructBeneficiaryArrangement)
    (beneficiaryExistsAtTheirOpening : List Bool) : Bool :=
  let count := beneficiaryExistsAtTheirOpening.length
  let cardinalityMatches := match arrangement with
    | .single => count == 1
    | .joint | .successive => count > 1
  cardinalityMatches && beneficiaryExistsAtTheirOpening.all id

inductive UsufructDuration where
  | fixed (years : Nat)
  | lifetimeCapped (maximumYears : Nat)
  deriving DecidableEq, Repr

/-- Use the term of the whole grant, including any successive interests. -/
def article1123Duration (expressTermInYears : Option Nat) (legalPerson : Bool) :
    UsufructDuration :=
  match expressTermInYears with
  | some years => .fixed (min years 100)
  | none => if legalPerson then .fixed 30 else .lifetimeCapped 100

inductive UsufructPropertyBasis where
  | underlyingProperty
  | accessory
  | naturalAccessionToImmovable
  | other
  deriving DecidableEq, Repr

def article1124IncludedInUsufruct (basis : UsufructPropertyBasis) : Bool :=
  basis != .other

def article1125MayRequireCessation
    (bareOwnerAct preventsFullExerciseOfUsufruct : Bool) : Bool :=
  bareOwnerAct && preventsFullExerciseOfUsufruct

def article1125RightContinuesUponAlienation (usufructExists bareOwnerAlienatesRight : Bool) :
    Bool :=
  usufructExists && bareOwnerAlienatesRight

def article1126UsufructuaryTakesProduce (usufructuary producedByProperty : Bool)
    (kind : PropertyEconomicKind) : Bool :=
  usufructuary && producedByProperty && kind != .capital

def article1127MayDisposeOfConsumable (underUsufruct cannotUseWithoutConsuming : Bool) :
    Bool :=
  underUsufruct && cannotUseWithoutConsuming

inductive ConsumableUsufructRestitution where
  | similarPropertySameQuantityAndQuality
  | cashValue
  deriving DecidableEq, Repr

def article1127RestitutionAtEnd (canReturnSimilarPropertyInSameQuantityAndQuality : Bool) :
    ConsumableUsufructRestitution :=
  if canReturnSimilarPropertyInSameQuantityAndQuality then .similarPropertySameQuantityAndQuality
  else .cashValue

end QuebecLaw.Property
