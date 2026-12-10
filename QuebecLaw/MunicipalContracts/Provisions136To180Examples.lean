import QuebecLaw.MunicipalContracts.Provisions136To180

namespace QuebecLaw.MunicipalContracts.Provisions136To180

example : administeringMinisterIsRevenue .complianceDocuments True := trivial
example : ¬ administeringMinisterIsRevenue .designationOfRegulatoryOffences False := id
example : ¬ administeringMinisterIsRevenue .supplementaryAwardAuthorizationConditionOrRule True := id

example : employeeMayExerciseRevenueFunctions .buildingAuthority .complianceDocuments True True :=
  ⟨trivial, trivial⟩

example : ¬ employeeMayExerciseRevenueFunctions .constructionCommission
    .designationOfRegulatoryOffences True False := fun h => h.2

end QuebecLaw.MunicipalContracts.Provisions136To180
