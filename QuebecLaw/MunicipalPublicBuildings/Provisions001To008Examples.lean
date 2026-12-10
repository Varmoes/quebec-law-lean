import QuebecLaw.MunicipalPublicBuildings.Provisions001To008

namespace QuebecLaw.MunicipalPublicBuildings.Provisions001To008

example : ¬ localPublicBuildingBylawAuthorized True False True := by
  simp [localPublicBuildingBylawAuthorized]

example : specialEstablishmentRegulationEnactorAuthorized False True := by
  simp [specialEstablishmentRegulationEnactorAuthorized]

example : ¬ outsidePublicBuildingSafetyPersonnelComply True False True := by
  simp [outsidePublicBuildingSafetyPersonnelComply]

end QuebecLaw.MunicipalPublicBuildings.Provisions001To008
