import QuebecLaw.InformationResourcesGovernance.Provisions068To100

namespace QuebecLaw.InformationResourcesGovernance.Provisions068To100

example : ¬ informationSecurityRegulationContentCompliant True True True False := by
  simp [informationSecurityRegulationContentCompliant]

example : ¬ auditedBodyProductionRequired True True False True := by
  simp [auditedBodyProductionRequired]

example : ¬ auditedBodyFundingRetentionOrCancellationAvailable True True False True := by
  simp [auditedBodyFundingRetentionOrCancellationAvailable]

example : ¬ transitionalSpendingProgramRequirementApplies True True 90 := by
  simp [transitionalSpendingProgramRequirementApplies]

example : transitionalSpendingProgramRequirementApplies True True 91 := by
  simp [transitionalSpendingProgramRequirementApplies]

example : ¬ priorTreasuryDecisionContinues True True True True := by
  simp [priorTreasuryDecisionContinues]

example : statutoryInformationResourcesReviewReportCycle True 10 := by
  simp [statutoryInformationResourcesReviewReportCycle]

example : ¬ statutoryInformationResourcesReviewTabledTimely True True 31 := by
  simp [statutoryInformationResourcesReviewTabledTimely]

example : informationResourcesActShortTitleAllowed True false "Loi sur les ressources informationnelles" := by
  simp [informationResourcesActShortTitleAllowed]

end QuebecLaw.InformationResourcesGovernance.Provisions068To100
