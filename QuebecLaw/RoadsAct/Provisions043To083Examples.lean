import QuebecLaw.RoadsAct.Provisions043To083

namespace QuebecLaw.RoadsAct.Provisions043To083

example : ¬ roadsideScrapyardSetbackComplies 149 0 false := by
  simp [roadsideScrapyardSetbackComplies]

example : roadsideScrapyardSetbackComplies 60 60 true := by
  simp [roadsideScrapyardSetbackComplies]

example : ¬ scrapRemovalOrderCompliance 9 True True := by
  simp [scrapRemovalOrderCompliance]

example : ¬ maintainedLegacyColonizationRoadBecomesMunicipal True True True := by
  simp [maintainedLegacyColonizationRoadBecomesMunicipal]

example : ¬ predecessorRoadRegulationContinues True True False := by
  simp [predecessorRoadRegulationContinues]

end QuebecLaw.RoadsAct.Provisions043To083
