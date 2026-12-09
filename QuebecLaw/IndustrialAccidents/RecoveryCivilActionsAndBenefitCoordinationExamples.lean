import QuebecLaw.IndustrialAccidents.RecoveryCivilActionsAndBenefitCoordination

namespace QuebecLaw.IndustrialAccidents.RecoveryCivilActionsAndBenefitCoordination

example : section430OverpaymentToReimburse false 2000 1500 = some 500 := rfl
example : section430OverpaymentToReimburse true 2000 1500 = none := rfl
example : section431RecoveryWithinLimitation true true false = false := rfl
example : section432FormalNoticeComplies true true true false = false := rfl
example : section432FormalNoticeInterruptsPrescription true = true := rfl
example : section433DebtPayable true true false = false := rfl
example : section434DeductionPermitted true true false 2 100 500 16 = false := rfl
example : section434DeductionPermitted true true true 2 100 500 16 = true := rfl
example : section434DeductionPermitted true true true 2 100 12 16 = false := rfl
example : section435CertificateMayIssue true false (some 29) = false := rfl
example : section435CertificateMayIssue true true (some 0) = true := rfl
example : section435CertificateMayIssue true true none = false := rfl
example : section436DecisionEnforceableAsFinalNonappealableJudgment true = true := rfl
example : section437CommissionMayRemitDebt true true = false := rfl
example : section438WorkerActionAgainstEmployerBarred true true = true := rfl
example : section439BeneficiaryActionAgainstEmployerBarred true true = true := rfl
example : section440EmployerImmunitiesExtended .unpaidStudentTraining = true := rfl
example : section441ImmunityExceptionApplies true true (.criminalCodeFault false) = false := rfl
example : section441ImmunityExceptionApplies true true .lossExceedingBenefit = true := rfl
example : section442AdministratorDeemedMandatary true = true := rfl
example : section442ActionBarred true true true true = false := rfl
example : section443ElectionTimely .industrialAccident true true false 7 = false := rfl
example : section443ElectionTimely .industrialAccident true true true 24 = true := rfl
example : section443DeemedRenunciationApplies true true = true := rfl
example : section444DifferenceBenefit true true 7000 6000 = 1000 := rfl
example : section444DifferenceBenefit true false 7000 6000 = 0 := rfl
example : section445ExcessRecoverable true 8000 6000 = 2000 := rfl
example : section446SubrogationLimit true 7000 2000 = some 9000 := rfl
example : section446AgreementOpposableToCommission true false = false := rfl
example : section447PrescriptionInterruptedForCommission true = true := rfl
example : section448ConcurrentClaimCovered .automobileInsuranceAct true true = true := rfl
example : section448SamePeriodCumulationProhibited true false = false := rfl
example : section448ExistingPaymentContinues true true true = true := rfl
example : section449CoordinationAgreementRequired
    .otherCommissionAdministeredActWithEquivalentIndemnity true = false := rfl
example : section449AgreementComplies true true false true = false := rfl
example : section450JointDecisionComplies .french true true true false = true := rfl
example : section450JointDecisionComplies .english true true true false = false := rfl
example : section450ContestAvailable .automobileInsuranceAct true true = false := rfl
example : section450ContestDecisionAppliesAcrossPlans true = true := rfl
example : section451CommissionDecisionRequired true true = true := rfl
example : section451DecisionComplies true true false = false := rfl
example : section451ContestUnderThisActOnly true = true := rfl
example : section451ContestDecisionBindsAcrossActs true = true := rfl
example : section452ElectionRequired true true false = false := rfl
example : section452ElectionTimely true false 6 = true := rfl
example : section452ElectionTimely true false 7 = false := rfl
example : section452ElectionTimely true true 24 = true := rfl
example : section452PresumedWaiverApplies true true = true := rfl

end QuebecLaw.IndustrialAccidents.RecoveryCivilActionsAndBenefitCoordination
