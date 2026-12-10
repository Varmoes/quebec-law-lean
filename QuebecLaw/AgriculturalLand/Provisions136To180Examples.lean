import QuebecLaw.AgriculturalLand.Provisions136To180

namespace QuebecLaw.AgriculturalLand.Provisions136To180

example : exclusionAdmissible65_0_3 False True False := by simp [exclusionAdmissible65_0_3]
example : defaultSiteSearchArea65_1 true = .regionalCountyMunicipality := rfl
example : ¬ permitScope75 True 4 := by simp [permitScope75]
example : ¬ acquisitionDefinition79_0_3 True False True False False := by simp [acquisitionDefinition79_0_3]
example : acquisitionAuthorizationRequired79_0_6 True False False False True False False 1000 1000 := by
  simp [acquisitionAuthorizationRequired79_0_6]
example : ¬ acquisitionAuthorizationRequired79_0_6 True False False True False False True 0 1000 := by
  simp [acquisitionAuthorizationRequired79_0_6]
example : ¬ observationsBeforeDecision79_0_10 True True True 9 := by simp [observationsBeforeDecision79_0_10]

end QuebecLaw.AgriculturalLand.Provisions136To180
