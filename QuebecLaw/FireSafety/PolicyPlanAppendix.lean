namespace QuebecLaw.FireSafety.PolicyPlanAppendix

/-- Appendix E distinguishes the accompanying documents prescribed by law
    from the appendix's non-exhaustive guide to preparing the proposed plan. -/
def requiredPlanDocumentsAccompanyProposal (verifiedPolicyEditionApplies
    proposedCoverPlan allDocumentsRequiredByActAccompany : Prop) : Prop :=
  verifiedPolicyEditionApplies ∧
    (proposedCoverPlan → allDocumentsRequiredByActAccompany)

/-- Selected Appendix E guide topics. These are document findings.
    Meeting the guide is distinct from a ministerial attestation. -/
structure PlanGuideFindings where
  preventionPlanningDescribed : Prop
  buildingFireResponsePlanningDescribed : Prop
  resourceOptimizationDescribed : Prop
  otherDisasterAndAccidentRisksIncluded : Prop
  includedOtherRiskPlanningDescribed : Prop

def selectedPlanGuideTopicsAddressed (verifiedPolicyEditionApplies : Prop)
    (findings : PlanGuideFindings) : Prop :=
  verifiedPolicyEditionApplies ∧ findings.preventionPlanningDescribed ∧
    findings.buildingFireResponsePlanningDescribed ∧ findings.resourceOptimizationDescribed ∧
    (findings.otherDisasterAndAccidentRisksIncluded → findings.includedOtherRiskPlanningDescribed)

end QuebecLaw.FireSafety.PolicyPlanAppendix
