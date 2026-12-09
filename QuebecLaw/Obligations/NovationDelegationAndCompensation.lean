namespace QuebecLaw.Obligations

inductive Article1665NovationContext where
  | withSolidaryDebtor
  | withPrincipalDebtor
  deriving Repr, DecidableEq

inductive RequiredAccessionStatus where
  | notRequired
  | requiredAndGranted
  | requiredAndRefused
  | requiredAndUnresolved
  deriving Repr, DecidableEq

inductive Article1665Effect where
  | otherSolidaryDebtorsReleasedAsToCreditor
  | suretiesReleased
  | formerClaimSubsists
  | awaitingAccessionResult
  deriving Repr, DecidableEq

/--
Accession concerns the co-debtors or sureties, as applicable. Release is
from the former claim and does not determine obligations under the new contract.
-/
def article1665Effect (context : Article1665NovationContext)
    (accession : RequiredAccessionStatus) : Article1665Effect :=
  match accession with
  | .requiredAndRefused => .formerClaimSubsists
  | .requiredAndUnresolved => .awaitingAccessionResult
  | .notRequired | .requiredAndGranted =>
    match context with
    | .withSolidaryDebtor => .otherSolidaryDebtorsReleasedAsToCreditor
    | .withPrincipalDebtor => .suretiesReleased

/-- Caps the amount of the novation opposable to the other solidary creditors, in a common unit. -/
def article1666OpposabilityCap (amountToSetUp consentingCreditorsShare : Nat) : Nat :=
  min amountToSetUp consentingCreditorsShare

theorem article1666_opposabilityWithinShare (amount share : Nat) :
    article1666OpposabilityCap amount share ≤ share :=
  Nat.min_le_right amount share

inductive Article1667PaymentDesignation where
  | delegationOfPayment
  | mereIndicationOfPayment
  deriving Repr, DecidableEq

def article1667PaymentDesignation (delegatePersonallyBoundToDelegatee : Bool) :
    Article1667PaymentDesignation :=
  if delegatePersonallyBoundToDelegatee then .delegationOfPayment else .mereIndicationOfPayment

inductive Article1668AcceptedDelegationEffect where
  | rightsAgainstDelegatorRetained
  | delegatorDischarged
  deriving Repr, DecidableEq

/-- Applies where the delegatee has accepted the delegation. -/
def article1668Effect (clearIntentToDischargeDelegator : Bool) :
    Article1668AcceptedDelegationEffect :=
  if clearIntentToDischargeDelegator then .delegatorDischarged else .rightsAgainstDelegatorRetained

/--
The defense concerns the delegator. Article 1669's bar does not apply
if nothing was owed to the delegatee when the delegation took place.
The delegate's separate recourse against the delegator is preserved.
-/
def article1669DefenseBarredAgainstDelegatee (defenseAvailableAgainstDelegator
    somethingOwedToDelegateeAtDelegation : Bool) : Bool :=
  defenseAvailableAgainstDelegator && somethingOwedToDelegateeAtDelegation

/-- A defense available to the delegator against the delegatee can be asserted, subject to the set-off exception. -/
def article1670DelegateMayRaiseDefense (availableToDelegatorAgainstDelegatee
    compensationBetweenDelegatorAndDelegatee : Bool) : Bool :=
  availableToDelegatorAgainstDelegatee && !compensationBetweenDelegatorAndDelegatee

inductive Article1671ExtinctionCause where
  | payment
  | expiryOfExtinctiveTerm
  | novation
  | prescription
  | compensation
  | confusion
  | release
  | impossibilityOfPerformance
  | discharge
  | otherEstablishedCodeCause
  deriving Repr, DecidableEq

/-- Assumes any supplied cause has independently been established. -/
def article1671ObligationExtinguished (establishedCause : Option Article1671ExtinctionCause) :
    Bool :=
  establishedCause.isSome

structure Article1672Offset where
  extinguishedFromEach : Nat
  firstRemaining : Nat
  secondRemaining : Nat
  deriving Repr, DecidableEq

/-- Reciprocal debts already found compensable are offset in a common unit. -/
def article1672Offset (firstDebt secondDebt : Nat) : Article1672Offset :=
  let extinguished := min firstDebt secondDebt
  ⟨extinguished, firstDebt - extinguished, secondDebt - extinguished⟩

theorem article1672_extinguishesLesserDebt (first second : Nat) :
    (article1672Offset first second).extinguishedFromEach = min first second := rfl

inductive Article1672CompensationDirection where
  | betweenPrivatePersons
  | invokedByState
  | invokedAgainstState
  deriving Repr, DecidableEq

def Article1672CompensationDirection.allowedUnderStateRule
    (direction : Article1672CompensationDirection) : Bool :=
  match direction with
  | .betweenPrivatePersons | .invokedByState => true
  | .invokedAgainstState => false

structure Article1673DebtFacts where
  certain : Bool
  liquid : Bool
  exigible : Bool
  deriving Repr

def Article1673DebtFacts.qualifies (debt : Article1673DebtFacts) : Bool :=
  debt.certain && debt.liquid && debt.exigible

inductive Article1673SubjectPair where
  | sumsOfMoney
  | quantifiedFungiblesIdenticalInKind
  | incompatible
  deriving Repr, DecidableEq

/-- Coexistence and reciprocity are classified conditions at the relevant time. -/
def article1673AutomaticCompensationConditions (reciprocalDebtsCoexist : Bool)
    (firstDebt secondDebt : Article1673DebtFacts) (subjects : Article1673SubjectPair) : Bool :=
  reciprocalDebtsCoexist && firstDebt.qualifies && secondDebt.qualifies && subjects != .incompatible

/-- Art. 1673 permits applying for liquidation to set up the debt in compensation. -/
def article1673MaySeekJudicialLiquidation (applicationToSetUpDebtForCompensation : Bool) :
    Bool :=
  applicationToSetUpDebtForCompensation

inductive Article1674PaymentPlaces where
  | samePlace
  | differentPlaces (deliveryExpensesAccountedForIfAny : Bool)
  deriving Repr, DecidableEq

def Article1674PaymentPlaces.satisfyPlaceRule (places : Article1674PaymentPlaces) : Bool :=
  match places with
  | .samePlace => true
  | .differentPlaces expensesAccounted => expensesAccounted

/-- The grace period does not defeat an otherwise qualifying compensation. -/
def article1675GraceDoesNotPreventCompensation (otherwiseQualifying : Bool) : Bool :=
  otherwiseQualifying

/-- The relevant claim and debt are classified before applying this statutory bar. -/
def article1676CompensationBarred (claimFromIntentionalHarm debtObjectExemptFromSeizure :
    Bool) : Bool :=
  claimFromIntentionalHarm || debtObjectExemptFromSeizure

end QuebecLaw.Obligations
