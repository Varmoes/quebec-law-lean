import QuebecLaw.IndustrialAccidents.HomeAssistanceAndVocationalRehabilitation

namespace QuebecLaw.IndustrialAccidents

example : adaptationCostsMeetDocumentationConditions true true 1 = false := by decide
example : commissionMustCoverSupplementalAdaptationInsuranceAndMaintenance true true = true := rfl
example : homeAssistanceMayBeGranted true false true = false := rfl
example : hiringCostWithinPersonalHomeAssistance true = true := rfl
example : monthlyHomeAssistanceWithinBaseCeiling true 801 = false := by decide
example : periodicHomeAssistanceReevaluationMeetsPurpose true = true := rfl
example : homeAssistancePaymentCeases true false false .other = true := rfl
example : homeAssistancePaymentIntervalWeeks = 2 := rfl
example : childCareExpensesMayBeReimbursed false true false true false false = true := rfl
example : residentialMaintenanceExpensesWithinSection165 .french true false true 1000 =
    false := by decide
example : residentialMaintenanceExpensesWithinSection165 .english true false true 1000 =
    true := by decide
example : vocationalRehabilitationObjectiveWithinSection166 .suitableEmployment true = false := rfl
example : VocationalRehabilitationMeasure.permittedCategory (.otherPrescribedMeasure false) =
    false := rfl
example : alternativeEmploymentCapacityBasisMeetsSection167_1 true false true = true := rfl
example : progressiveReturnEmployerSupportMeetsSection167_2 true true true 9 = false := by decide
example : workerMayTakeEmploymentInjuryRefresherProgram .industrialEstablishment true false false =
    true := rfl
example : restorativeProgramWorkflowMeetsSection169 true true false = false := rfl
example : suitableEmploymentProgramMayIncludeAdditionalWorkAdaptations true false = false := rfl
example : commissionMayRequireReturnToWorkInformation .workersUnionRepresentative true =
    true := rfl
example : employerMustCooperateInImplementingRehabilitationMeasures true true = false := rfl
example : employerReinstatementEffect .equivalentEmployment true false true =
    .deemedAbleFromCapacityDate := rfl
example : employerReinstatementEffect .equivalentEmployment false true true =
    .noEffectEstablished := rfl
example : commissionMayOrderReturnToWorkAdministrativePenalty true false true 9 =
    false := by decide
example : returnToWorkAdministrativePenaltyAmount 600 500 = 500 := by decide

end QuebecLaw.IndustrialAccidents
