import QuebecLaw.ForestStandards2017.Provisions001To028

open QuebecLaw.ForestStandards2017.Provisions001To028

example : originalEditionApplies True 20180401 := by simp [originalEditionApplies]
example : ¬ originalEditionApplies True 20180331 := by simp [originalEditionApplies]

example : listedSiteExemptionApplies True True .publicUtility 11 := by
  simp [listedSiteExemptionApplies]

example : ¬ listedSiteExemptionApplies True True .qualifyingMiningRights 11 := by
  simp [listedSiteExemptionApplies]

example : ¬ ordinaryPartialHarvestLimits .partA 40 699 16 := by
  simp [ordinaryPartialHarvestLimits]

example : ¬ corridorNewRoadComplies True True True 250 := by simp [corridorNewRoadComplies]

example : ¬ riparianPartialHarvestAvailable True True True False 30 := by
  simp [riparianPartialHarvestAvailable]
