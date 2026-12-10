import QuebecLaw.ForestStandards2017.Schedules

namespace QuebecLaw.ForestStandards2017

example : commercialSpeciesListed True .partASoftwood "White cedar" := by
  simp [commercialSpeciesListed, commercialSpeciesLabels]

example : ¬ commercialSpeciesListed True .partBSoftwood "White cedar" := by
  simp [commercialSpeciesListed, commercialSpeciesLabels]

example : bothEndsCriterion .otherSoftwood ⟨50, 100⟩ ⟨60, 120⟩ := by
  simp [bothEndsCriterion, EndSurface.meetsThreshold]

example : ¬ bothEndsCriterion .hardwoodOrWhiteCedar ⟨50, 100⟩ ⟨75, 100⟩ := by
  simp [bothEndsCriterion, EndSurface.meetsThreshold]

example : oneEndCriterion .otherSoftwood ⟨2, 3⟩ := by
  simp [oneEndCriterion, EndSurface.meetsThreshold]

example : ¬ oneEndCriterion .hardwoodOrWhiteCedar ⟨2, 3⟩ := by
  simp [oneEndCriterion, EndSurface.meetsThreshold]

example : ¬ longLogMustBeDivided True True True 3740 := by
  simp [longLogMustBeDivided]

example : longLogMustBeDivided True True True 3741 := by
  simp [longLogMustBeDivided]

end QuebecLaw.ForestStandards2017
