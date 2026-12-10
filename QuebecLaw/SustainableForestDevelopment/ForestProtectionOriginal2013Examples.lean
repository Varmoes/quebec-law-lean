import QuebecLaw.SustainableForestDevelopment.ForestProtectionOriginal2013

namespace QuebecLaw.SustainableForestDevelopment.ForestProtectionOriginal2013

example : originalRegulationCommencement 20130718 := by simp [originalRegulationCommencement]

example : ¬ originalEditionApplies True 20130717 := by simp [originalEditionApplies]

example : originalEditionApplies True 20130718 := by simp [originalEditionApplies]

example : ¬ originalEditionApplies False 20130718 := by simp [originalEditionApplies]

example : fireSuppressionReimbursementRate True True 50 := by
  simp [fireSuppressionReimbursementRate]

example : ¬ actionPlanReimbursementRate True True 49 := by simp [actionPlanReimbursementRate]

example : ¬ originalSmokingProhibition True True True 401 true := by
  simp [originalSmokingProhibition]

example : originalRegulatoryOffence True 7 := by simp [originalRegulatoryOffence]

example : ¬ originalRegulatoryOffence True 4 := by simp [originalRegulatoryOffence]

example : originalReplacesRegulation "A-18.1" 10 := by simp [originalReplacesRegulation]

end QuebecLaw.SustainableForestDevelopment.ForestProtectionOriginal2013
