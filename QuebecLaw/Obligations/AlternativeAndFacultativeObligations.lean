namespace QuebecLaw.Obligations

/--
Each entry records whether a principal prestation could be an object when
the obligation arose. Articles 1545 and 1551 allow two or more such prestations.
-/
def articles1545And1551AreAlternative (canBeObjectsAtFormation : List Bool)
    (onePerformanceDischargesWhole : Bool) : Bool :=
  decide (2 ≤ canBeObjectsAtFormation.length) &&
    canBeObjectsAtFormation.all id && onePerformanceDischargesWhole

inductive AlternativeChoiceHolder where
  | debtor
  | creditor
  deriving Repr, DecidableEq

/--
The change of holder assumes a demand has been received and the initial
holder failed to exercise the choice in the allotted period.
-/
def article1546ChoiceHolder (expresslyGrantedToCreditor initialHolderDefaultedAfterDemand : Bool) :
    AlternativeChoiceHolder :=
  match expresslyGrantedToCreditor, initialHolderDefaultedAfterDemand with
  | false, false | true, true => .debtor
  | true, false | false, true => .creditor

/-- The same restriction covers voluntary and compelled mixed partial performance. -/
def article1547MixedPerformanceBarred (combinesPartsOfDifferentPrestations : Bool) : Bool :=
  combinesPartsOfDifferentPrestations

inductive DebtorChoiceTwoPrestationImpossibility where
  | oneRemains
  | neitherRemainsWithDebtorFault (lastRemainingValue : Option Nat)
  deriving Repr, DecidableEq

inductive Article1548Effect where
  | mustPerformRemainingPrestation
  | liabilityUpToLastRemainingValue (value : Nat)
  | needsLastRemainingValue
  deriving Repr, DecidableEq

/-- In the second branch, inability to perform at least one prestation results from debtor fault. -/
def article1548Effect (facts : DebtorChoiceTwoPrestationImpossibility) : Article1548Effect :=
  match facts with
  | .oneRemains => .mustPerformRemainingPrestation
  | .neitherRemainsWithDebtorFault (some value) => .liabilityUpToLastRemainingValue value
  | .neitherRemainsWithDebtorFault none => .needsLastRemainingValue

inductive CreditorChoiceTwoPrestationImpossibility where
  | oneRemains (debtorAtFaultForImpossiblePrestation : Bool)
  | neitherRemainsBothDueToDebtorFault
  deriving Repr, DecidableEq

inductive Article1549Effect where
  | mustAcceptRemainingPrestation
  | choiceOfSpecificPerformanceOrReparationForImpossiblePrestation
  | reparationForEitherPrestation
  deriving Repr, DecidableEq

def article1549Effect (facts : CreditorChoiceTwoPrestationImpossibility) : Article1549Effect :=
  match facts with
  | .oneRemains false => .mustAcceptRemainingPrestation
  | .oneRemains true => .choiceOfSpecificPerformanceOrReparationForImpossiblePrestation
  | .neitherRemainsBothDueToDebtorFault => .reparationForEitherPrestation

def article1550AlternativeObligationExtinguished (allPrestationsImpossible
    noneImpossibleThroughDebtorFault : Bool) : Bool :=
  allPrestationsImpossible && noneImpossibleThroughDebtorFault

/-- A facultative obligation has a single principal object and an alternative way to obtain release. -/
def article1552IsFacultative (principalPrestationCount : Nat)
    (anotherPrestationMayDischargeDebtor : Bool) : Bool :=
  decide (principalPrestationCount = 1) && anotherPrestationMayDischargeDebtor

def article1552DebtorReleasedByImpossibility (principalImpossible dueToDebtorFault : Bool) :
    Bool :=
  principalImpossible && !dueToDebtorFault

inductive Article1553Performance where
  | moneyDeliveredInSatisfaction
  | actualPerformanceOfObject
  | other
  deriving Repr, DecidableEq

def Article1553Performance.constitutesPayment (performance : Article1553Performance) : Bool :=
  match performance with
  | .moneyDeliveredInSatisfaction | .actualPerformanceOfObject => true
  | .other => false

inductive Article1554PaymentStatus where
  | paidWithoutObligation
  | naturalObligationVoluntarilyDischarged
  | other
  deriving Repr, DecidableEq

/-- Whether the payment is recoverable on the grounds represented under art. 1554. -/
def Article1554PaymentStatus.recoverable (status : Article1554PaymentStatus) : Bool :=
  match status with
  | .paidWithoutObligation => true
  | .naturalObligationVoluntarilyDischarged | .other => false

/-- A qualifying third person's offer may put the creditor in default. -/
def article1555ThirdPartyOfferQualifies (offersPerformanceForDebtor benefitsDebtor
    seeksOnlyChangeOfCreditor creditorHasInterestInPersonalPerformance : Bool) : Bool :=
  offersPerformanceForDebtor && benefitsDebtor && !seeksOnlyChangeOfCreditor &&
    !creditorHasInterestInPersonalPerformance

def article1555MayCompelReceiptFromThirdPerson (creditorHasInterestInPersonalPerformance : Bool) :
    Bool :=
  !creditorHasInterestInPersonalPerformance

/-- This validity criterion concerns the payer's right in the thing due. -/
def article1556PayerMayGiveInPayment (payerHasRightToGiveThingInPayment : Bool) : Bool :=
  payerHasRightToGiveThingInPayment

/-- An independent recovery bar can apply even where payment was unauthorized. -/
def article1556RecoveryBarred (moneyOrConsumableThing creditorConsumedInGoodFaith : Bool) :
    Bool :=
  moneyOrConsumableThing && creditorConsumedInGoodFaith

theorem article1556_recoveryBarred_iff (consumable usedInGoodFaith : Bool) :
    article1556RecoveryBarred consumable usedInGoodFaith = true ↔
      consumable = true ∧ usedInGoodFaith = true := by
  simp [article1556RecoveryBarred]

end QuebecLaw.Obligations
