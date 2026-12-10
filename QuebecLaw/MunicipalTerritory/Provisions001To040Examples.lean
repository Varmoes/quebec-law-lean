import QuebecLaw.MunicipalTerritory.Provisions001To040

namespace QuebecLaw.MunicipalTerritory.Provisions001To040

example : unorganizedTerritoryClass True False := ⟨trivial, id⟩
example : nameChangeObjectionTimely True 30 := ⟨trivial, by decide⟩
example : populationOrderCommencementDay 10 (some 15) = 15 := rfl
example : populationFromAmalgamationOrTotalAnnexation [10, 20, 30] = 60 := rfl
example : ordinaryUnorganizedTerritoryConstitutionPopulationGate False 300 :=
  Or.inr (by decide)
example : ¬ unorganizedTerritoryConstitutionGeographicGate False True False :=
  fun h => h.2 trivial
example : unorganizedTerritoryConstitutionApplicationThreshold True 51 100 :=
  ⟨trivial, by decide⟩

end QuebecLaw.MunicipalTerritory.Provisions001To040
