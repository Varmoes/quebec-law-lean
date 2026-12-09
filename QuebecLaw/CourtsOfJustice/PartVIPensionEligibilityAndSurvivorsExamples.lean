import QuebecLaw.CourtsOfJustice.PartVIPensionEligibilityAndSurvivors

namespace QuebecLaw.CourtsOfJustice.PartVIPensionEligibilityAndSurvivors

example : retirementOnLeavingOfficeEligible 55 5 True False False := by
  unfold retirementOnLeavingOfficeEligible
  decide

example : ¬ retirementOnLeavingOfficeEligible 55 4 True False False := by
  unfold retirementOnLeavingOfficeEligible
  decide

example : ¬ accrualWithinAgeCutoff 20261231 2026 := by
  unfold accrualWithinAgeCutoff
  decide

example : annualPensionWholeYearsScaledCorrect 100000 10 10 1000 38000000 := by
  unfold annualPensionWholeYearsScaledCorrect
  decide

example : spouseAtDeathQualifies False True True True 1 := by
  unfold spouseAtDeathQualifies
  decide

example : ¬ spouseAtDeathQualifies False True True False 1 := by
  unfold spouseAtDeathQualifies
  decide

example : childAggregatePensionScaledCorrect false 5 1000 8000 := by
  unfold childAggregatePensionScaledCorrect
  decide

example : ¬ deferredAnnuityEntitled True True True 2 := by
  unfold deferredAnnuityEntitled
  decide

end QuebecLaw.CourtsOfJustice.PartVIPensionEligibilityAndSurvivors
