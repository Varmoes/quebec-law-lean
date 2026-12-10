import QuebecLaw.HistoricalRoads.Provisions001To040

namespace QuebecLaw.HistoricalRoads.Provisions001To040

example : ¬ dumpDefinition 19930401 True True := by simp [dumpDefinition, historicalApplicability]
example : ¬ dumpDefinition 19920101 False True := by simp [dumpDefinition, historicalApplicability]
example : legacyMunicipalImprovementResolution 19920101 True True True 19221228 := by
  simp [legacyMunicipalImprovementResolution, historicalApplicability]
example : ¬ legacyMunicipalImprovementResolution 19920101 True True True 19221229 := by
  simp [legacyMunicipalImprovementResolution, historicalApplicability]
example : ¬ ordinaryRoadsideDumpOffence 19920101 True True True True True 100 := by
  simp [ordinaryRoadsideDumpOffence, historicalApplicability]
example : roadsideDumpFineBounds 19920101 125 True := by
  simp [roadsideDumpFineBounds, historicalApplicability]
example : ¬ roadsideDumpFineBounds 19920101 126 True := by
  simp [roadsideDumpFineBounds, historicalApplicability]
example : ordinaryImprovementSubsidyRelation 19920101 True True 1000 500 := by
  simp [ordinaryImprovementSubsidyRelation, historicalApplicability]
example : listedProvincialHighway 19920101 True "Chambly road" := by
  unfold listedProvincialHighway historicalApplicability provincialHighwayNames
  decide

end QuebecLaw.HistoricalRoads.Provisions001To040
