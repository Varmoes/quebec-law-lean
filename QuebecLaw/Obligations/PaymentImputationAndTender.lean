namespace QuebecLaw.Obligations

/-- Whether the debtor's specified imputation is allowed as to maturity. -/
def article1569ImputationAllowed (targetIsNotYetDue anotherDebtIsDue creditorConsented
    agreedPaymentMayBeMadeInAdvance : Bool) : Bool :=
  !(targetIsNotYetDue && anotherDebtIsDue) || creditorConsented ||
    agreedPaymentMayBeMadeInAdvance

def article1570CapitalPreferenceAllowed (interestOrPeriodicPaymentsOutstanding
    creditorConsented : Bool) : Bool :=
  !interestOrPeriodicPaymentsOutstanding || creditorConsented

structure Article1570PaymentAllocation where
  appliedToInterest : Nat
  appliedToPrincipal : Nat
  unapplied : Nat
  deriving Repr, DecidableEq

/-- Default allocation for a payment toward principal and interest in a common unit. -/
def article1570AllocateInterestFirst (payment interestDue principalDue : Nat) :
    Article1570PaymentAllocation :=
  let interest := min payment interestDue
  let principal := min (payment - interest) principalDue
  ⟨interest, principal, payment - interest - principal⟩

theorem article1570_noPrincipalWhenPaymentDoesNotExceedInterest (payment interest principal : Nat)
    (coveredByInterest : payment ≤ interest) :
    (article1570AllocateInterestFirst payment interest principal).appliedToPrincipal = 0 := by
  simp [article1570AllocateInterestFirst, Nat.min_eq_left coveredByInterest]

def article1571MayReimputeAfterAcquittance (acceptedSpecificImputationAtPayment
    annulmentGroundEstablished : Bool) : Bool :=
  !acceptedSpecificImputationAtPayment || annulmentGroundEstablished

/-- Relative interest is ranked by the caller; a higher rank means greater interest. -/
structure Article1572Debt (DebtId : Type) where
  id : DebtId
  isDue : Bool
  interestRank : Nat
  dueDay : Int

/--
When neither party imputes payment, select due debts with the highest debtor
interest and earliest maturity. If several remain they share proportionately.
An empty result leaves the no-due-debt case outside this calculation.
-/
def article1572PriorityDebts {DebtId : Type} (debts : List (Article1572Debt DebtId)) :
    List DebtId :=
  let due := debts.filter (·.isDue)
  let highest := due.filter fun debt =>
    due.all fun other => other.interestRank ≤ debt.interestRank
  let earliest := highest.filter fun debt =>
    highest.all fun other => debt.dueDay ≤ other.dueDay
  earliest.map (·.id)

structure Article1573TenderFacts where
  creditorRefusesOrNeglectsPayment : Bool
  placesPropertyDueAtDisposalAtProperTimeAndPlace : Bool
  includesInterestAndPeriodicPaymentsDue : Bool
  /-- Of the unliquidated expenses actually owed, subject to making up a deficiency. -/
  includesReasonableAmountForUnliquidatedExpenses : Bool

def Article1573TenderFacts.checkRequirements (facts : Article1573TenderFacts) : Bool :=
  facts.creditorRefusesOrNeglectsPayment &&
    facts.placesPropertyDueAtDisposalAtProperTimeAndPlace &&
    facts.includesInterestAndPeriodicPaymentsDue &&
    facts.includesReasonableAmountForUnliquidatedExpenses

inductive MonetaryTenderForm where
  | legalCurrencyAtPayment
  | creditorOrderCheque (certifiedByInstitutionOperatingInQuebec : Bool)
  | undertaking (institutionOperatesInQuebec irrevocable unconditional indefinite
      promisesTenderedAmountToCreditorOnAcceptanceOrCourtValidation : Bool)
  | other
  deriving Repr, DecidableEq

def MonetaryTenderForm.satisfiesArticle1574 (form : MonetaryTenderForm) : Bool :=
  match form with
  | .legalCurrencyAtPayment => true
  | .creditorOrderCheque certified => certified
  | .undertaking institution irrevocable unconditional indefinite pays =>
    institution && irrevocable && unconditional && indefinite && pays
  | .other => false

inductive TenderEvidence where
  /-- The reasons field is satisfied if no reasons were given. -/
  | notarialActEnMinute (recordsCreditorAnswer recordsAnyReasonsGivenForRefusal : Bool)
  | judicialDeclaration (recorded : Bool)
  | otherManner (proved : Bool)
  deriving Repr, DecidableEq

def TenderEvidence.satisfiesArticle1575 (evidence : TenderEvidence) : Bool :=
  match evidence with
  | .notarialActEnMinute answer reasons => answer && reasons
  | .judicialDeclaration recorded => recorded
  | .otherManner proved => proved

/-- This rule concerns tenders made by judicial declaration. -/
def article1576RequiresDeposit (tenderOfMoneyOrSecurities : Bool) : Bool :=
  tenderOfMoneyOrSecurities

inductive Article1577WrittenNotice where
  | readyAtDebtorDomicileOrLocationOfProperty (performanceDueThere : Bool)
  | asksCreditorWhetherWillingToReceive (performanceDueElsewhere transportDifficult
      reasonToExpectRefusal noTimelyIndicationOfWillingness : Bool)
  deriving Repr, DecidableEq

def Article1577WrittenNotice.equivalentToTender (notice : Article1577WrittenNotice) : Bool :=
  match notice with
  | .readyAtDebtorDomicileOrLocationOfProperty dueThere => dueThere
  | .asksCreditorWhetherWillingToReceive elsewhere difficult reason noneTimely =>
    elsewhere && difficult && reason && noneTimely

/-- The debtor's written notice to the creditor identifies the deposit of the money or securities due. -/
def article1578DepositNoticeEquivalentToTender (moneyOrSecuritiesDue deposited
    writtenNoticeOfDepositGivenToCreditor : Bool) : Bool :=
  moneyOrSecuritiesDue && deposited && writtenNoticeOfDepositGivenToCreditor

structure Article1579TenderContent where
  identifiesDebtNatureAndTitle : Bool
  identifiesCreditorOrPayees : Bool
  describesTenderedProperty : Bool
  isCash : Bool
  itemizesCashByDenomination : Bool

def Article1579TenderContent.checkRequirements (contents : Article1579TenderContent) : Bool :=
  contents.identifiesDebtNatureAndTitle && contents.identifiesCreditorOrPayees &&
    contents.describesTenderedProperty && (!contents.isCash || contents.itemizesCashByDenomination)

inductive Article1580CreditorConduct where
  | refusesValidTenderWithoutJustification
  | refusesToActOnEquivalentNotice
  | clearlyDeclaresIntentToRefuseAnyTender
  | cannotBeFoundDespiteDebtorDiligence
  | other
  deriving Repr, DecidableEq

def Article1580CreditorConduct.inDefaultByOperationOfLaw (conduct : Article1580CreditorConduct) :
    Bool :=
  match conduct with
  | .other => false
  | _ => true

/-- Express advance refusal is the branch that expressly dispenses with tender and notice. -/
def Article1580CreditorConduct.dispensesWithTenderAndNotice (conduct : Article1580CreditorConduct) :
    Bool :=
  match conduct with
  | .clearlyDeclaresIntentToRefuseAnyTender => true
  | _ => false

end QuebecLaw.Obligations
