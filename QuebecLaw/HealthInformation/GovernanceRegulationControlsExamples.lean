import QuebecLaw.HealthInformation.GovernanceRegulationControls

namespace QuebecLaw.HealthInformation.GovernanceRegulationControls

example : ¬ originalRegulationApplies True 20240630 := by
  unfold originalRegulationApplies
  decide

example : originalRegulationApplies True 20240701 := by
  unfold originalRegulationApplies
  decide

example : ¬ destructionContractConformsUnderFrenchReportingTerm
    ⟨True, True, True, True, True, False, True⟩ := by
  unfold destructionContractConformsUnderFrenchReportingTerm destructionContractCoreConforms
  decide

example : productOrServiceEvaluationRequired False True := Or.inr trivial

example : ¬ trainingTransitionalScopeApplies 20241201 := by
  unfold trainingTransitionalScopeApplies
  decide

example : ¬ interimLoggingAndRegisterRuleApplies True True := by
  unfold interimLoggingAndRegisterRuleApplies
  decide

example : ¬ interimGovernanceAssessmentConformsUnderFrenchLoggingTerm
    ⟨True, True, True, False, False, True, False⟩ := by
  unfold interimGovernanceAssessmentConformsUnderFrenchLoggingTerm interimGovernanceAssessmentConforms
  decide

end QuebecLaw.HealthInformation.GovernanceRegulationControls
