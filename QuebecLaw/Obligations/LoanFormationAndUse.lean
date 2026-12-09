namespace QuebecLaw.Obligations

/-- The two kinds of loan enumerated in article 2312. -/
inductive CivilCodeLoanKind where
  | loanForUse
  | simpleLoan
  deriving Repr, DecidableEq

structure LoanForUseFormationFacts where
  gratuitous : Bool
  lenderHandedOverPropertyForUse : Bool
  borrowerObligedToReturnThatPropertyAfterTime : Bool
  deriving Repr

def LoanForUseFormationFacts.article2313MeetsDefinition (facts : LoanForUseFormationFacts) :
    Bool :=
  facts.gratuitous && facts.lenderHandedOverPropertyForUse &&
    facts.borrowerObligedToReturnThatPropertyAfterTime

inductive SimpleLoanSubject where
  | money
  | otherPropertyConsumedByUse
  | otherProperty
  deriving Repr, DecidableEq

structure SimpleLoanFormationFacts where
  subject : SimpleLoanSubject
  lenderHandedOverSpecifiedQuantity : Bool
  borrowerObligedToReturnLikeQuantityKindAndQualityAfterTime : Bool
  deriving Repr

def SimpleLoanFormationFacts.article2314MeetsDefinition (facts : SimpleLoanFormationFacts) :
    Bool :=
  facts.subject != .otherProperty && facts.lenderHandedOverSpecifiedQuantity &&
    facts.borrowerObligedToReturnLikeQuantityKindAndQualityAfterTime

inductive SimpleLoanTitle where
  | gratuitous
  | onerous
  deriving Repr, DecidableEq

/-- Applies an established stipulation first, then the rebuttable statutory presumption. -/
def article2315SimpleLoanTitle (isMonetaryLoan : Bool) (stipulatedTitle : Option SimpleLoanTitle) :
    SimpleLoanTitle :=
  stipulatedTitle.getD (if isMonetaryLoan then .onerous else .gratuitous)

inductive PromiseToLendNonperformanceRemedy where
  | damagesOnly
  deriving Repr, DecidableEq

def article2316Remedy (promisorFailedToPerform : Bool) :
    Option PromiseToLendNonperformanceRemedy :=
  if promisorFailedToPerform then some .damagesOnly else none

def article2317CustodyAndPreservationDutyMet (actedWithPrudence actedWithDiligence : Bool) :
    Bool :=
  actedWithPrudence && actedWithDiligence

def article2318PermittedUse (usedForIntendedPurpose allowedThirdPersonUse lenderAuthorized : Bool) :
    Bool :=
  usedForIntendedPurpose && (!allowedThirdPersonUse || lenderAuthorized)

inductive LoanEarlyRecoveryTiming where
  | fixedTerm (beforeExpiry : Bool)
  | indeterminateTerm (borrowerStillNeedsProperty : Bool)
  deriving Repr, DecidableEq

def LoanEarlyRecoveryTiming.isEarly : LoanEarlyRecoveryTiming → Bool
  | .fixedTerm beforeExpiry => beforeExpiry
  | .indeterminateTerm borrowerStillNeedsProperty => borrowerStillNeedsProperty

def article2319LenderMayClaimEarly (timing : LoanEarlyRecoveryTiming)
    (lendersNeedUrgent lendersNeedUnforeseen borrowerDied borrowerFailedObligations : Bool) :
    Bool :=
  timing.isEarly &&
    ((lendersNeedUrgent && lendersNeedUnforeseen) || borrowerDied || borrowerFailedObligations)

inductive LoanForUseExpense where
  | use
  | preservation (necessary urgent : Bool)
  deriving Repr, DecidableEq

def article2320PreservationExpenseReimbursable : LoanForUseExpense → Bool
  | .use => false
  | .preservation necessary urgent => necessary && urgent

def article2321LenderOwesReparation
    (latentDefect lenderKnew lenderWarned borrowerInjuryResulted : Bool) : Bool :=
  latentDefect && lenderKnew && !lenderWarned && borrowerInjuryResulted

end QuebecLaw.Obligations
