import QuebecLaw.Obligations.PaymentImputationAndTender

namespace QuebecLaw.Obligations

/-- The count concerns debts owed by one debtor that are already eligible for compensation. -/
def article1677PaymentImputationApplies (eligibleDebtsOwedBySameDebtor : Nat) : Bool :=
  decide (1 < eligibleDebtsOwedBySameDebtor)

/--
When neither party directs imputation, reuse the art. 1572 ranking for an
already classified set of debts of the same debtor eligible for compensation.
-/
def article1677DefaultPriorityDebts {DebtId : Type} (debts : List (Article1572Debt DebtId)) :
    Option (List DebtId) :=
  if article1677PaymentImputationApplies debts.length then some (article1572PriorityDebts debts)
  else none

/--
The cap under art. 1678 for invoking what is owed to a solidary co-debtor,
or what a solidary co-creditor owes, is that person's share.
-/
def article1678CompensationWithinShare (otherwiseCompensableAmount coPartysShare : Nat) : Nat :=
  min otherwiseCompensableAmount coPartysShare

theorem article1678_compensation_le_share (amount share : Nat) :
    article1678CompensationWithinShare amount share ≤ share :=
  Nat.min_le_right _ _

inductive Article1679SuretyCompensationDirection where
  | suretyInvokesCreditorsDebtToPrincipalDebtor
  | principalDebtorInvokesCreditorsDebtToSurety
  deriving Repr, DecidableEq

def Article1679SuretyCompensationDirection.permitted (direction : Article1679SuretyCompensationDirection) :
    Bool :=
  match direction with
  | .suretyInvokesCreditorsDebtToPrincipalDebtor => true
  | .principalDebtorInvokesCreditorsDebtToSurety => false

inductive Article1680ClaimTransferStatus where
  | unconditionalAcquiescence (compensationAvailableBeforeAcquiescence : Bool)
  | noAcquiescenceButOpposable (originalCreditorsDebtAroseAfterOpposability : Bool)
  | other
  deriving Repr, DecidableEq

/-- Applies to an assignment or hypothec of the original creditor's claim. -/
def Article1680ClaimTransferStatus.barsCompensation (status : Article1680ClaimTransferStatus) :
    Bool :=
  match status with
  | .unconditionalAcquiescence availableBefore => availableBefore
  | .noAcquiescenceButOpposable debtAroseAfter => debtAroseAfter
  | .other => false

/-- Articles outside this provision may impose other requirements on compensation. -/
def article1681BarsEffectOrRenunciation (prejudicesThirdPersonsAcquiredRights : Bool) :
    Bool :=
  prejudicesThirdPersonsAcquiredRights

def article1682BarsPriorityOrHypothec (debtorCouldInvokeCompensation
    debtorNeverthelessPaid prejudicesThirdPerson : Bool) : Bool :=
  debtorCouldInvokeCompensation && debtorNeverthelessPaid && prejudicesThirdPerson

/-- In the ordinary art. 1683 case, the creditor and debtor are the same person. -/
def article1683ObligationExtinguishedByConfusion (creditorAndDebtorUnited : Bool) : Bool :=
  creditorAndDebtorUnited

/-- Article 1683 leaves the cases where the effects of ceased confusion end to separate assessment. -/
def article1683EffectsOfConfusionCease (confusionCeased qualifyingCase : Bool) : Bool :=
  confusionCeased && qualifyingCase

inductive Article1684ConfusionRoles where
  | creditorAndDebtor
  | suretyAndCreditor
  | suretyAndPrincipalDebtor
  deriving Repr, DecidableEq

inductive Article1684ConfusionEffect where
  | principalExtinguishedAndAvailsSureties
  | principalSurvivesConfusion
  deriving Repr, DecidableEq

def article1684ConfusionEffect (roles : Article1684ConfusionRoles) :
    Article1684ConfusionEffect :=
  match roles with
  | .creditorAndDebtor => .principalExtinguishedAndAvailsSureties
  | .suretyAndCreditor | .suretyAndPrincipalDebtor => .principalSurvivesConfusion

/--
The extinguished portion where the creditor unites with a solidary co-debtor
or the debtor unites with a solidary co-creditor, with amounts in a common unit.
-/
def article1685AmountExtinguished (outstandingAmount affectedSolidaryPartysShare : Nat) :
    Nat :=
  min outstandingAmount affectedSolidaryPartysShare

theorem article1685_extinguishedAmount_le_share (amount share : Nat) :
    article1685AmountExtinguished amount share ≤ share :=
  Nat.min_le_right _ _

def article1686HypothecExtinguishedByConfusion (hypothecaryCreditorAndOwnerUnited : Bool) :
    Bool :=
  hypothecaryCreditorAndOwnerUnited

def article1686HypothecRevives (previouslyExtinguishedByConfusion hypothecaryCreditorEvicted
    evictionAttributableToCreditor : Bool) : Bool :=
  previouslyExtinguishedByConfusion && hypothecaryCreditorEvicted &&
    !evictionAttributableToCreditor

inductive ReleaseScope where
  | complete
  | partialRelease
  deriving Repr, DecidableEq

/-- A classified release under art. 1687 is complete unless partial release is stipulated. -/
def article1687ReleaseScope (creditorReleasesDebtor partialReleaseStipulated : Bool) :
    Option ReleaseScope :=
  if creditorReleasesDebtor then some (if partialReleaseStipulated then .partialRelease else .complete)
  else none

inductive ReleaseExpression where
  | express
  | tacit
  deriving Repr, DecidableEq

inductive ReleaseActNature where
  | onerous
  | gratuitous
  deriving Repr, DecidableEq

structure Article1688ReleaseClassification where
  expression : ReleaseExpression
  nature : ReleaseActNature
  deriving Repr, DecidableEq

/-- The nature is that of the underlying act; absence of evidence does not establish tacit release. -/
def article1688ClassifyRelease (establishedExpression : Option ReleaseExpression)
    (actNature : ReleaseActNature) : Option Article1688ReleaseClassification :=
  establishedExpression.map fun expression => ⟨expression, actNature⟩

end QuebecLaw.Obligations
