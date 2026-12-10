import QuebecLaw.MunicipalTerritory.Provisions441To484

namespace QuebecLaw.MunicipalTerritory.Provisions441To484

example : ¬ pre1989MunicipalityContinues True True := fun h => h.2 trivial
example : ¬ historicWaterBoundaryExtensionPower False True True := fun h => h.1
example : historicalWaterBoundaryResolutionFilingComplies True True True :=
  ⟨trivial, trivial, trivial⟩
example : waterBoundaryDecisionCommencementDay 15 (some 20) = 20 := rfl
example : legacyProceedingMayContinueUnderFormerRule True True True :=
  ⟨trivial, trivial, trivial⟩
example : ¬ legacyActRetainsEffect True True True True := fun h => h.2.2.2 trivial

end QuebecLaw.MunicipalTerritory.Provisions441To484
