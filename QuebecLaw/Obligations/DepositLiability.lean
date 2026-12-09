namespace QuebecLaw.Obligations

inductive Article2288SalePayment where
  | priceReceived (price : Nat)
  | priceUnpaid
  deriving Repr, DecidableEq

inductive Article2288RepresentativeDuty where
  | returnPriceReceived (price : Nat)
  | assignClaimAgainstBuyer
  deriving Repr, DecidableEq

/-- The special rule concerns a representative's good-faith sale without knowledge of the deposit. -/
def article2288RepresentativeDuty (sellerIsDepositarysHeirOrLegalRepresentative soldDepositedProperty
    soldInGoodFaith sellerUnawareOfDeposit : Bool) (payment : Article2288SalePayment) :
    Option Article2288RepresentativeDuty :=
  if sellerIsDepositarysHeirOrLegalRepresentative && soldDepositedProperty &&
      soldInGoodFaith && sellerUnawareOfDeposit then
    some (match payment with
      | .priceReceived price => .returnPriceReceived price
      | .priceUnpaid => .assignClaimAgainstBuyer)
  else none

inductive Article2289LiabilityBasis where
  | gratuitousNotRequiredByDepositary
  | onerousOrRequiredByDepositary
  deriving Repr, DecidableEq

def article2289DepositaryLiableForLoss (basis : Article2289LiabilityBasis)
    (propertyLost faultCausedLoss depositaryProvedSuperiorForce : Bool) : Bool :=
  propertyLost && match basis with
    | .gratuitousNotRequiredByDepositary => faultCausedLoss
    | .onerousOrRequiredByDepositary => !depositaryProvedSuperiorForce

/-- Checks the grounds for discretionary reduction, not the amount awarded. -/
def article2290CourtMayReduceDamages (depositGratuitous
    documentsMoneyOrValuablesReceivedWithoutRequiredNatureOrValueDisclosure : Bool) : Bool :=
  depositGratuitous || documentsMoneyOrValuablesReceivedWithoutRequiredNatureOrValueDisclosure

def article2291RestitutionPlace {Place : Type} (depositDeliveryPlace : Place)
    (otherAgreedPlace : Option Place) : Place :=
  otherAgreedPlace.getD depositDeliveryPlace

inductive Article2292RestitutionCostBearer where
  | depositor
  | depositary
  deriving Repr, DecidableEq

def article2292RestitutionCostBearer (depositOnerous unknownToDepositorMovedElsewhereThanAgreed
    movedToPreserveProperty : Bool) : Article2292RestitutionCostBearer :=
  if depositOnerous || (unknownToDepositorMovedElsewhereThanAgreed && !movedToPreserveProperty)
  then .depositary
  else .depositor

/-- Amounts use one unit and represent the already assessed and disjoint components. -/
structure Article2293Amounts where
  preservationExpenses : Nat
  lossCausedByProperty : Nat
  agreedRemuneration : Nat
  deriving Repr

def Article2293Amounts.totalOwed (amounts : Article2293Amounts) : Nat :=
  amounts.preservationExpenses + amounts.lossCausedByProperty + amounts.agreedRemuneration

def Article2293Amounts.mayRetainUntilPaid (amounts : Article2293Amounts) (paid : Nat) :
    Bool :=
  decide (paid < amounts.totalOwed)

def article2294PrematureRestitutionIndemnityOwed
    (termAgreedInDepositarysSoleInterest injuryCausedByPrematureRestitution : Bool) : Bool :=
  termAgreedInDepositarysSoleInterest && injuryCausedByPrematureRestitution

inductive Article2295NecessityCause where
  | accident
  | superiorForce
  | other
  deriving Repr, DecidableEq

def article2295IsNecessaryDeposit (cause : Article2295NecessityCause)
    (unforeseenAndUrgentNecessityCompelledEntrustingPropertyToAnother : Bool) : Bool :=
  unforeseenAndUrgentNecessityCompelledEntrustingPropertyToAnother && decide (cause ≠ .other)

/-- Applies where it is a necessary deposit under art. 2295 or an applicable presumption. -/
def article2296MayRefuseNecessaryDeposit (seriousReason : Bool) : Bool :=
  seriousReason

def article2296DepositaryLiableForLoss (propertyLost faultCausedLoss : Bool) : Bool :=
  article2289DepositaryLiableForLoss .gratuitousNotRequiredByDepositary propertyLost
    faultCausedLoss false

/-- This raises the presumption without deciding whether it is rebutted. -/
def article2297PresumedNecessaryDeposit (depositInHealthOrSocialServicesEstablishment : Bool) :
    Bool :=
  depositInHealthOrSocialServicesEstablishment

end QuebecLaw.Obligations
