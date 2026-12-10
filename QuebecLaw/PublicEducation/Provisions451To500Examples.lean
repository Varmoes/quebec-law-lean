import QuebecLaw.PublicEducation.Provisions451To500

namespace QuebecLaw.PublicEducation.Provisions451To500

example : ¬ centreReligiousSymbolBan True False False True True True := by
  simp [centreReligiousSymbolBan]

example : centreReligiousSymbolBan True True False True True True := by
  simp [centreReligiousSymbolBan]

example : ¬ centreRecordChangeNotice True True True True 11 := by
  simp [centreRecordChangeNotice]

example : centreRecordChangeNotice True True True True 10 := by
  simp [centreRecordChangeNotice]

example : centreProjectCostAuthorization True True False False 100 100 := by
  simp [centreProjectCostAuthorization]

example : ¬ centreProjectCostAuthorization True True False False 101 100 := by
  simp [centreProjectCostAuthorization]

example : centreProjectCostAuthorization True True True False 101 100 := by
  simp [centreProjectCostAuthorization]

example : deemedMunicipalSchoolSpaceApproval True True False := by
  simp [deemedMunicipalSchoolSpaceApproval]

example : ¬ deemedMunicipalSchoolSpaceApproval True True True := by
  simp [deemedMunicipalSchoolSpaceApproval]

example : ¬ schoolSpacePlanEffective False True 1 1 := by
  simp [schoolSpacePlanEffective]

end QuebecLaw.PublicEducation.Provisions451To500
