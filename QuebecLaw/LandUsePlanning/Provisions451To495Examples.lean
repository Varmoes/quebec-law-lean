import QuebecLaw.LandUsePlanning.Provisions451To495

open QuebecLaw.LandUsePlanning.Provisions451To495

example : ¬ architecturalPlanDecisionComplies True True False False False := by
  unfold architecturalPlanDecisionComplies
  decide

example : ¬ noticeOfMotionBarsPermit True True False True := by
  unfold noticeOfMotionBarsPermit
  decide

example : ¬ infrastructureContributionRequirementAvailable True False True True False := by
  unfold infrastructureContributionRequirementAvailable
  decide

example : infrastructureAgreementRequirementAvailable True True True := by
  unfold infrastructureAgreementRequirementAvailable
  decide

example : conditionalUseNoticeComplies 14 True False False False ∧
    ¬ conditionalUseNoticeComplies 14 False True True True := by
  unfold conditionalUseNoticeComplies
  decide

example : ¬ differentiatedReplacementStandardApplies True True True True True := by
  unfold differentiatedReplacementStandardApplies
  decide

example : differentiatedZoningFineRangeValid 1000 10000 ∧
    ¬ differentiatedZoningFineRangeValid 1000 10001 := by
  unfold differentiatedZoningFineRangeValid
  decide

example : ¬ buildingDeteriorationNoticeMayBeRegistered True True True := by
  unfold buildingDeteriorationNoticeMayBeRegistered
  decide
