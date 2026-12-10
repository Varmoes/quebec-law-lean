import QuebecLaw.MunicipalRailwayCrossings.Provisions001To003

namespace QuebecLaw.MunicipalRailwayCrossings.Provisions001To003

example : MunicipalRailwayCrossingSafeguardingContributionAvailable True True True True False 8000 := by
  simp [MunicipalRailwayCrossingSafeguardingContributionAvailable]

example : ¬ MunicipalRailwayCrossingSafeguardingContributionAvailable True True True True False 8001 := by
  simp [MunicipalRailwayCrossingSafeguardingContributionAvailable]

example : ¬ MunicipalRailwayCrossingBylawOtherFormalitiesSatisfied True False := by
  simp [MunicipalRailwayCrossingBylawOtherFormalitiesSatisfied]

end QuebecLaw.MunicipalRailwayCrossings.Provisions001To003
