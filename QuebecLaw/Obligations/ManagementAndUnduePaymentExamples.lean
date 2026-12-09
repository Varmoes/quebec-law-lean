import QuebecLaw.Obligations.ManagementAndUnduePayment

namespace QuebecLaw.Obligations

example : article1483NoticeDutyMet true false = false := rfl
example : article1483NoticeDutyMet false false = true := rfl
example : article1483NoticeDutyMet true true = true := rfl

example : article1484MustContinueManagement false false = true := rfl
example : article1484MustContinueManagement true false = false := rfl
example : article1484MustContinueManagement false true = false := rfl
example : article1484SimpleAdministrationDutyApplies true false = false := rfl
example : article1484SimpleAdministrationDutyApplies true true = true := rfl

example : article1485LiquidatorMustAct true true true = true := rfl
example : article1485LiquidatorMustAct false true true = false := rfl
example : article1485LiquidatorMustAct true false true = false := rfl
example : article1485LiquidatorMustAct true true false = false := rfl
example : article1485ImmediateAccountingDutyApplies true = true := rfl

example : article1486ExpenseReimbursementDue true .necessary = true := rfl
example : article1486ExpenseReimbursementDue true .useful = true := rfl
example : article1486ExpenseReimbursementDue true .neither = false := rfl
example : article1486ExpenseReimbursementDue false .necessary = false := rfl
example : article1486IndemnityDue true true true = false := rfl
example : article1486IndemnityDue true true false = true := rfl
example : article1486PrincipalMustFulfilCommitment true false .necessary = false := rfl
example : article1486PrincipalMustFulfilCommitment true true .useful = true := rfl
example : ManagementNecessityOrUtility.neither.qualifies = false := rfl
example : article1488GoodFaithPossessorRulesApply true = true := rfl

example : article1489ManagerBoundToThirdPerson .manager true = true := rfl
example : article1489ManagerBoundToThirdPerson .principal true = false := rfl
example : article1489ManagerBoundToThirdPerson .principal false = true := rfl

example : article1490PrincipalObligationLimit 100 50 = 50 := by decide
example : article1490PrincipalObligationLimit 100 150 = 100 := by decide
example : article1490PrincipalObligationLimit 100 0 = 0 := by decide

example : article1491RestitutionResult .error true none =
    .recipientMustRestorePayment := rfl
example : article1491RestitutionResult .error true (some .destroyedTitle) =
    .recipientExceptionRecourseAgainstTrueDebtorReserved := rfl
example : article1491RestitutionResult .error false (some .relinquishedSecurity) =
    .recipientMustRestorePayment := rfl
example : article1491RestitutionResult .onlyToAvoidInjuryWhileProtestingNoDebt true
    (some .claimPrescribed) = .recipientExceptionRecourseAgainstTrueDebtorReserved := rfl
example : article1491RestitutionResult .other true none =
    .noRestitutionGroundUnderArticle1491 := rfl
example : article1492RestitutionOfPrestationsRulesApply true = true := rfl

end QuebecLaw.Obligations
