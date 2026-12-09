namespace QuebecLaw.Obligations

/-- Assess notice of the undertaken management once informing the principal was possible. -/
def article1483NoticeDutyMet (couldInformPrincipal informedAsSoonAsPossible : Bool) : Bool :=
  !couldInformPrincipal || informedAsSoonAsPossible

/--
The takeover input is restricted to the principal, an authorized tutor,
mandatary or temporary representative, or the succession liquidator as applicable.
-/
def article1484MustContinueManagement (canWithdrawWithoutRiskOfLoss
    eligiblePersonAbleToTakeOver : Bool) : Bool :=
  !canWithdrawWithoutRiskOfLoss && !eligiblePersonAbleToTakeOver

def article1484SimpleAdministrationDutyApplies (dutyOfSimpleAdministration
    compatibleInCircumstances : Bool) : Bool :=
  dutyOfSimpleAdministration && compatibleInCircumstances

/-- The actor is the liquidator of the manager's succession. -/
def article1485LiquidatorMustAct (awareOfManagement matterAlreadyBegun
    actionNecessaryToPreventLoss : Bool) : Bool :=
  awareOfManagement && matterAlreadyBegun && actionNecessaryToPreventLoss

def article1485ImmediateAccountingDutyApplies (awareOfManagement : Bool) : Bool :=
  awareOfManagement

inductive ManagementNecessityOrUtility where
  | necessary
  | useful
  | neither
  deriving Repr, DecidableEq

/-- Under art. 1487, classify the item when it was incurred or contracted. -/
def ManagementNecessityOrUtility.qualifies
    (statusAtTimeIncurredOrContracted : ManagementNecessityOrUtility) : Bool :=
  match statusAtTimeIncurredOrContracted with
  | .necessary | .useful => true
  | .neither => false

/-- Failure to attain the desired result is immaterial to this duty. -/
def article1486ExpenseReimbursementDue (managementConditionsFulfilled : Bool)
    (expenseAtTimeIncurred : ManagementNecessityOrUtility) : Bool :=
  managementConditionsFulfilled && expenseAtTimeIncurred.qualifies

def article1486IndemnityDue (managementConditionsFulfilled injuryResultedFromManagement
    injuryDueToManagersFault : Bool) : Bool :=
  managementConditionsFulfilled && injuryResultedFromManagement && !injuryDueToManagersFault

def article1486PrincipalMustFulfilCommitment (managementConditionsFulfilled
    contractedWithThirdPersonInPrincipalsNameOrForBenefit : Bool)
    (commitmentAtTimeContracted : ManagementNecessityOrUtility) : Bool :=
  managementConditionsFulfilled && contractedWithThirdPersonInPrincipalsNameOrForBenefit &&
    commitmentAtTimeContracted.qualifies

/-- Refers qualifying immovable disbursements to the rules for good-faith possessors. -/
def article1488GoodFaithPossessorRulesApply (managersDisbursementOnPrincipalsImmovable : Bool) :
    Bool :=
  managersDisbursementOnPrincipalsImmovable

inductive ManagementContractName where
  | manager
  | principal
  deriving Repr, DecidableEq

/-- The manager's obligation toward a contracting third person; separate remedies may subsist. -/
def article1489ManagerBoundToThirdPerson (contractedInNameOf : ManagementContractName)
    (principalBoundToThirdPerson : Bool) : Bool :=
  match contractedInNameOf with
  | .manager => true
  | .principal => !principalBoundToThirdPerson

/-- Applies when management was inopportunely undertaken. Values use the same unit. -/
def article1490PrincipalObligationLimit (claimedAmount principalsEnrichment : Nat) : Nat :=
  min claimedAmount principalsEnrichment

theorem article1490_obligationLeEnrichment (claimed enrichment : Nat) :
    article1490PrincipalObligationLimit claimed enrichment ≤ enrichment := by
  exact Nat.min_le_right claimed enrichment

inductive Article1491PaymentBasis where
  | error
  | onlyToAvoidInjuryWhileProtestingNoDebt
  | other
  deriving Repr, DecidableEq

/-- Each listed loss of the recipient's recourse results from the payment. -/
inductive Article1491RecipientConsequence where
  | claimPrescribed
  | destroyedTitle
  | relinquishedSecurity
  deriving Repr, DecidableEq

inductive Article1491RestitutionResult where
  | recipientMustRestorePayment
  | recipientExceptionRecourseAgainstTrueDebtorReserved
  | noRestitutionGroundUnderArticle1491
  deriving Repr, DecidableEq

def article1491RestitutionResult (basis : Article1491PaymentBasis)
    (recipientActedInGoodFaith : Bool)
    (consequenceOfPayment : Option Article1491RecipientConsequence) :
    Article1491RestitutionResult :=
  match basis with
  | .other => .noRestitutionGroundUnderArticle1491
  | .error | .onlyToAvoidInjuryWhileProtestingNoDebt =>
    if recipientActedInGoodFaith && consequenceOfPayment.isSome then
      .recipientExceptionRecourseAgainstTrueDebtorReserved
    else .recipientMustRestorePayment

/-- Where repayment of an undue payment is required, use the restitution of prestations regime. -/
def article1492RestitutionOfPrestationsRulesApply (unduePaymentRestitutionRequired : Bool) :
    Bool :=
  unduePaymentRestitutionRequired

end QuebecLaw.Obligations
