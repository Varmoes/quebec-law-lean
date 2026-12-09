import QuebecLaw.AntiCorruption.CommissionerAuditsAndInvestigations

namespace QuebecLaw.AntiCorruption

example : commissionerMayConductOrAssignProsecutorRequestedInvestigation true = true := rfl
example : associateAuditsFunctionAuthorized false true = false := rfl
example : associateInvestigationsUnitOversight false true = true := rfl
example : commissionerDocumentAttributable false true = true := rfl
example : commissionerSignatureDelegationEffective true = true := rfl
example : commissionerDocumentEvidence true true true = false := rfl
example : commissionerExternalAgreementAuthorized true true false = false := rfl
example : commissionerPersonnelMinimumRequirementsMet true true = false := rfl
example : commissionerPoliceWorkDirectionApplies true true = false := rfl
example : contractingAuditMayEnterPremises true true false true = false := rfl
example : contractingAuditDocumentCooperationRequired true true = true := rfl
example : contractingAuditorMustIdentify true = true := rfl
example : contractingAuditorMustShowAuthorization true false = false := rfl
example : antiCorruptionPolicePeaceOfficerThroughoutQuebec true = true := rfl
example : antiCorruptionPoliceSchedulesAOathsAndBOathsRequired false = false := rfl
example : specializedInvestigatorExemptFromPoliceAct115FirstParagraph4 true = true := rfl
example : auditOrInvestigationOffenceFineRange true false = (5000, 30000) := rfl
example : auditOrInvestigationOffenceFineRange false true = (30000, 200000) := rfl
example : ancillaryAuditOrInvestigationOffence .hinderOrAttempt false true = true := rfl
example : designatedAuditTeamMustAuditAndCommunicateFindings true false true = false := rfl
example : designatedInvestigationUnitMustConductRequestedInvestigation true true = true := rfl
example : coveredBodyMustProvideInformationToCommissioner true true true false = false := rfl
example : antiCorruptionUnitMayExchangeInformation true true false = false := rfl
example : commissionerMustNotifyProsecutorAtStart true = true := rfl

end QuebecLaw.AntiCorruption
