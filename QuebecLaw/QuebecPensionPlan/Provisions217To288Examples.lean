import QuebecLaw.QuebecPensionPlan.Provisions217To288

namespace QuebecLaw.QuebecPensionPlan.Provisions217To288

example : automobileDisabilityPensionDifference True 1400 900 500 := by
  unfold automobileDisabilityPensionDifference
  decide

example : ¬ automobileDisabilityPensionDifference True 900 900 0 := by
  unfold automobileDisabilityPensionDifference
  decide

example : ¬ automobileDisabilityPensionDifference False 1400 900 500 := by
  unfold automobileDisabilityPensionDifference
  decide

example : ordinarySurvivorContributionGate True 9 3 := by
  unfold ordinarySurvivorContributionGate
  decide

example : ¬ ordinarySurvivorContributionGate True 10 3 := by
  unfold ordinarySurvivorContributionGate
  decide

example : dropoutMonthCount True 121 1 := by
  unfold dropoutMonthCount
  decide

example : dropoutMonthCount True 200 30 := by
  unfold dropoutMonthCount
  decide

example : dropoutMonthCount True 201 31 := by
  unfold dropoutMonthCount
  decide

example : basicRetirementPensionComponents True 4000 10000 10000 5166 := by
  unfold basicRetirementPensionComponents
  decide

end QuebecLaw.QuebecPensionPlan.Provisions217To288
