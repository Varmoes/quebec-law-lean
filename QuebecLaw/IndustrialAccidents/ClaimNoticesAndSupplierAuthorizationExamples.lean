import QuebecLaw.IndustrialAccidents.ClaimNoticesAndSupplierAuthorization

namespace QuebecLaw.IndustrialAccidents

example : section273EmployerAssociationMayExerciseRights true false true = false := rfl
example : section274WorkerMustAlsoNotifyConstructionCommissionWithoutDelay true false =
    false := rfl
example : section275EmployerMustNotifyCommissionWithoutDelay true false = false := rfl
example : section276WorkerMustNotifyCommissionWithoutDelay true = true := rfl
example : section277AdditionalConstructionCommissionNoticeRequired .employerUnderSection275
    true true = true := rfl
example : section278BeneficiaryMustNotifyCommissionWithoutDelay true true false = false := rfl
example : section279RepresentativeMayAssistOrAct .mandateToMakeClaim true = true := rfl
example : section280AccidentMustBeEntered true true = false := rfl
example : section280EmployerMustProvideRequestedAccessOrCopy .workerPersonalExtract true =
    true := rfl
example : section280_1SupplierDefinitionSatisfied true true true true = false := rfl
example : section280_2AuthorizationApplicationComplete true true false = false := rfl
example : section280_3CommissionMustRefuse false = true := rfl
example : section280_4CommissionMayRequestCorrections false true true = false := rfl
example : section280_5AuthorizationRemainsValid true false true = false := rfl
example : section280_6SuspensionDurationMonths true = 12 := rfl
example : section280_6SuspensionDurationMonths false = 6 := rfl
example : section280_6PaymentAndRecoveryBarred true = true := rfl
example : section280_7RevocationRequired true 1 = false := by decide
example : section280_7RevocationRequired true 2 = true := by decide
example : section280_8NewApplicationBarred true false = false := rfl
example : section280_9AdverseDecisionNoticeRequirements .suspension true true 9 = false := by
  decide
example : section280_9AdverseDecisionNoticeRequirements .revocation true true 10 = true := by
  decide
example : section280_10DecisionCommunicationRequirements false true true = false := rfl

end QuebecLaw.IndustrialAccidents
