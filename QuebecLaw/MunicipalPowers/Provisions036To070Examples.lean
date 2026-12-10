import QuebecLaw.MunicipalPowers.Provisions036To070

namespace QuebecLaw.MunicipalPowers.Provisions036To070

example : ¬ extraterritorialWaterBylawApplies True True False := by
  simp [extraterritorialWaterBylawApplies]

example : waterSupplySuspensionAllowed False False False False True False False False False := by
  simp [waterSupplySuspensionAllowed]

example : ¬ waterChargeDueDuringSuspension True True True := by
  simp [waterChargeDueDuringSuspension]

example : ¬ provisionalWaterBylawAllowed True False True 25 := by
  simp [provisionalWaterBylawAllowed]

example : ¬ draftWaterBylawBarsAuthorization True True True False := by
  simp [draftWaterBylawBarsAuthorization]

example : ¬ waterBylawConsultationCompliant False True True True 6 := by
  simp [waterBylawConsultationCompliant]

example : drainageDitchEligible False False 999 10 := by
  simp [drainageDitchEligible]

example : ¬ drainageDitchEligible False False 1000 10 := by
  simp [drainageDitchEligible]

example : ¬ drainageContributionBasisCompliant True False True := by
  simp [drainageContributionBasisCompliant]

example : ¬ neighbourMunicipalReimbursementDue True True True False := by
  simp [neighbourMunicipalReimbursementDue]

example : reviewApplicationTimingGate True False True := by
  simp [reviewApplicationTimingGate]

example : workDecisionStayedOnReview True False := by
  simp [workDecisionStayedOnReview]

example : ¬ spreadingRestrictionAllowed True True True True False 12 4 := by
  simp [spreadingRestrictionAllowed]

example : ¬ sanitationBylawAuthority True True := by simp [sanitationBylawAuthority]

end QuebecLaw.MunicipalPowers.Provisions036To070
