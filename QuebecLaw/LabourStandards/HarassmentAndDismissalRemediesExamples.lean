import QuebecLaw.LabourStandards.HarassmentAndDismissalRemedies

namespace QuebecLaw.LabourStandards

example : section123_15TribunalRemedyAvailable .punitiveDamages true false true = false := rfl
example : section123_15LostWageIndemnityWithinCeiling 11 10 = false := by decide
example : section123_16RemedyExcludedForPeriod .moralDamages true = true := rfl
example : section123_16RemedyExcludedForPeriod .punitiveDamages true = false := rfl
example : section123_16DecisionMustBeReserved
    .neededPsychologicalSupportForTribunalSetReasonablePeriod true = true := rfl
example : section123_17SettlementConfidentialityApplies true true = true := rfl
example : section123_17ReleaseFromConfidentialityApplies true true true false true = false := rfl
example : section124ComplaintMayProceed .mailedToCommissionAddress true true false 45 =
    true := by decide
example : section124ComplaintMayProceed .filedWithAdministrativeLabourTribunal true true true 45 =
    false := by decide
example : section124CommissionFilingOmissionInopposable true 46 = false := by decide
example : section125SettlementRulesApply 4 = true := by decide
example : section125SettlementRulesApply 1 = false := by decide
example : section125CommissionMustGiveReasonsCopy true false = false := rfl
example : section126ReferralRequiredWithoutDelay true true = false := rfl
example : section126_1CommissionMayRepresent true true = false := rfl
example : section127AppliesWithNecessaryModifications .labourCodeSection100_12 true = true := rfl
example : section128RemedyAvailable true true .reinstatement = false := rfl
example : section128RemedyAvailable true true (.limitedWageAndBenefitsIndemnity 20 20) =
    true := by decide
example : section128RemedyAvailable true false (.wageIndemnity 21 20) = false := by decide
example : section130DismissalDecisionAppealable = false := rfl
example : section130DismissalDecisionBindsBothSides true = true := rfl
example : section131DecisionTransmissionComplies true = true := rfl

end QuebecLaw.LabourStandards
