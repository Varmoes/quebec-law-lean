import QuebecLaw.MunicipalCode.Provisions856To900

namespace QuebecLaw.MunicipalCode.Provisions856To900

example : ¬ RegionalCountyJurisdictionBylawNoEquipmentWindowSatisfied True 89 := by
  simp [RegionalCountyJurisdictionBylawNoEquipmentWindowSatisfied]

example : RegionalCountyJurisdictionBylawNoEquipmentWindowSatisfied True 180 := by
  simp [RegionalCountyJurisdictionBylawNoEquipmentWindowSatisfied]

example : ¬ LocalJurisdictionTransferEmploymentFreezeApplies True True False True := by
  simp [LocalJurisdictionTransferEmploymentFreezeApplies]

example : ¬ RegionalCountyHousingFinanceMontrealTerritorialGate False True False := by
  simp [RegionalCountyHousingFinanceMontrealTerritorialGate]

end QuebecLaw.MunicipalCode.Provisions856To900
