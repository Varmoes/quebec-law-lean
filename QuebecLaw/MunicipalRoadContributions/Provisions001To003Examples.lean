import QuebecLaw.MunicipalRoadContributions.Provisions001To003

namespace QuebecLaw.MunicipalRoadContributions.Provisions001To003

example :
    HistoricalMunicipalRoadContributionConditions True True True True False True True False
      19961222 := by
  simp [HistoricalMunicipalRoadContributionConditions]

example :
    ¬ HistoricalMunicipalRoadContributionConditions True True True True False True True False
      19961223 := by
  simp [HistoricalMunicipalRoadContributionConditions]

example :
    ¬ HistoricalMunicipalRoadContributionConditions True True True False True True True False
      19961222 := by
  simp [HistoricalMunicipalRoadContributionConditions]

end QuebecLaw.MunicipalRoadContributions.Provisions001To003
