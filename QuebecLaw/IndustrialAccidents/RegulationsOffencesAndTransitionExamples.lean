import QuebecLaw.IndustrialAccidents.RegulationsOffencesAndTransition

namespace QuebecLaw.IndustrialAccidents

example : otherInsuranceClaimPeriodRestartsAt true true (some 45) = some 45 := by decide
example : commissionRulemakingPowerUnder454 "12" = false := by decide
example : commissionRulemakingPowerUnder454 "2.1" = true := by decide
example : industrialAccidentDraftRegulationNeedsGovernmentApproval false "3.0.2" = true := by decide
example : commissionIndustrialRegulationCommencementUnder455 "15" 10 (some 20) =
    some 20 := by decide
example : governmentIndustrialDraftPublicationRequired true false = false := by decide
example : governmentIndustrialRegulationCommencement 10 (some 15) = 20 := by decide
example : industrialEmployerOffenceUnder458 true "215(2)" = false := by decide
example : industrialMedicalRecordOffenceBaseFine false true = ⟨2000, 10000⟩ := by decide
example : industrialReturnToWorkInterferenceOffence true true = false := by decide
example : industrialFalseDeclarationOrInterferenceOffence false true true false = false := by decide
example : industrialResidualContraventionOffence true true = false := by decide
example : industrialAccidentRecidivismFine ⟨500, 1000⟩ 4 = ⟨1500, 3000⟩ := by decide
example : commissionIndustrialPenalProceedingAuthorized true false true = false := by decide
example : industrialProceedingCostsBelongToFund false true = true := by decide
example : legacyWorkersCompensationClaimRulesApply true false true = false := by decide
example : legacyClassificationOrAssessmentRulesApply true false 1985 = true := by decide
example : legacyClassificationOrAssessmentRulesApply true false 1986 = false := by decide

end QuebecLaw.IndustrialAccidents
