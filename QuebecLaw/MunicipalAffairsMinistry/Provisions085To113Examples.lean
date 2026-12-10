import QuebecLaw.MunicipalAffairsMinistry.Provisions085To113

namespace QuebecLaw.MunicipalAffairsMinistry.Provisions085To113

example : unroundedTransferTenthsOfCent21_26 1655500000000 1000000000 = 10000000000 := rfl
example : nearestMillion21_26 500000000 0 := by simp [nearestMillion21_26]
example : nearestMillion21_26 500000000 1 := by simp [nearestMillion21_26]
example : ¬ nearestMillion21_26 500000001 0 := by simp [nearestMillion21_26]
example : ¬ mayMakeDevelopmentAgreement21_30 .localMunicipalityInRegionalCountyMunicipality True False := by
  simp [mayMakeDevelopmentAgreement21_30]
example : mayMakeDevelopmentAgreement21_30 .creeNationGovernment True False := by
  simp [mayMakeDevelopmentAgreement21_30]
example : ¬ formerRegulationOrOrderContinues32 True True False False := by simp [formerRegulationOrOrderContinues32]
example : capitaleNationaleArchivedAssignment38 .IV4 := by simp [capitaleNationaleArchivedAssignment38]

end QuebecLaw.MunicipalAffairsMinistry.Provisions085To113
