namespace QuebecLaw.Obligations

/-- Assumes an obligation whose exigibility is suspended until expiry of the term. -/
def article1513MayExactPayment (termExpired : Bool) : Bool := termExpired

/-- A voluntary and error-free early performance cannot be recovered under art. 1513. -/
def article1513EarlyPerformanceIrrecoverable (performedBeforeExpiry performedFreely
    performedWithoutError : Bool) : Bool :=
  performedBeforeExpiry && performedFreely && performedWithoutError

structure Article1514ForfeitureFacts where
  debtorBecameInsolvent : Bool
  debtorDeclaredBankrupt : Bool
  /-- Includes a reduction by the debtor’s act or omission. -/
  debtorReducedGivenSecurityByOwnConduct : Bool
  creditorConsentedToReduction : Bool
  debtorFailedConditionOfTermBenefit : Bool
  deriving Repr

def Article1514ForfeitureFacts.debtorLosesBenefit (facts : Article1514ForfeitureFacts) : Bool :=
  facts.debtorBecameInsolvent || facts.debtorDeclaredBankrupt ||
    (facts.debtorReducedGivenSecurityByOwnConduct && !facts.creditorConsentedToReduction) ||
    facts.debtorFailedConditionOfTermBenefit

def article1515ImmediatelyExigible (termBenefitRenounced termForfeited : Bool) : Bool :=
  termBenefitRenounced || termForfeited

/-- Another debtor's forfeiture alone is ineffective against the co-debtor. -/
def article1516OtherDebtorsForfeitureOpposable : Bool := false

inductive ExtinctiveTermSource where
  | law
  | agreement
  deriving Repr, DecidableEq

def article1517ExtinguishedAtTerm (termSource : Option ExtinctiveTermSource)
    (termExpired : Bool) : Bool :=
  termSource.isSome && termExpired

/--
For a joint obligation, a debtor may be compelled separately only to the
extent of the debtor's debt share. A creditor may exact only their claim share.
Amounts must be expressed in a common unit of divisible performance.
-/
def article1518DemandWithinIndividualShare (amountDemanded individualShare : Nat) : Bool :=
  decide (amountDemanded ≤ individualShare)

def article1519IsDivisible (expresslyIndivisible materiallyDivisible
    intellectuallyDivisible : Bool) : Bool :=
  !expresslyIndivisible && (materiallyDivisible || intellectuallyDivisible)

theorem article1519_divisible_iff (express material intellectual : Bool) :
    article1519IsDivisible express material intellectual = true ↔
      express = false ∧ (material = true ∨ intellectual = true) := by
  simp [article1519IsDivisible]

structure Article1520IndivisibilityEffects where
  noDivisionAmongPartiesOrTheirHeirs : Bool
  eachDebtorOrHeirMayBeCompelledToPerformWhole : Bool
  eachCreditorOrHeirMayDemandWhole : Bool
  deriving Repr, DecidableEq

/-- Indivisibility produces these effects independently of solidarity. -/
def article1520Effects (indivisible : Bool) : Article1520IndivisibilityEffects :=
  ⟨indivisible, indivisible, indivisible⟩

end QuebecLaw.Obligations
