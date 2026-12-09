import QuebecLaw.IndustrialAccidents.SupplierRecoveryAndInspection

namespace QuebecLaw.IndustrialAccidents.SupplierRecoveryAndInspection

example : supplierForRecovery true true = false := by decide
example : supplierForInspection true = true := by decide
example : commissionPaymentProhibited true true true true = true := by decide
example : recoveryDecisionProcedureComplies true true true false true true = false := by decide
example : recoverableSupplierDebt true 8000 = 8000 := by decide
example : recoverableSupplierDebt false 8000 = 0 := by decide
example : supplierCourtContestAvailable 30 = true := by decide
example : supplierCourtContestAvailable 31 = false := by decide
example : enterpriseSetoffAvailable true false true = true := by decide
example : supplierRecoveryCertificateAvailable true false true = false := by decide
example : supplierDecisionEnforceableAsJudgment true true = true := by decide
example : beneficiaryReimbursementAmount true true 8000 = 0 := by decide
example : beneficiaryReimbursementAmount true false 8000 = 8000 := by decide
example : inspectionActivityPermitted true true (.enterPremises true false) = false := by decide
example : inspectionActivityPermitted true true (.demandInformationOrRelatedDocument true) = true :=
  by decide
example : inspectorCredentialDutySatisfied true true false = false := by decide
example : disclosureToCommissionRequired true false true = true := by decide
example : reportToContractMonitorRequired false true = false := by decide
example : inspectorImmuneFromProceedings true false = false := by decide

end QuebecLaw.IndustrialAccidents.SupplierRecoveryAndInspection
