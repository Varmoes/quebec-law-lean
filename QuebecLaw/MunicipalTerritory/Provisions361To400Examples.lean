import QuebecLaw.MunicipalTerritory.Provisions361To400

namespace QuebecLaw.MunicipalTerritory.Provisions361To400

example : ¬ RegionalCountyDivisionInstrumentContinues True False True False := by
  simp [RegionalCountyDivisionInstrumentContinues]

example : RegionalTerritoryTransferAmendmentObjectionTimely True 30 := by
  simp [RegionalTerritoryTransferAmendmentObjectionTimely]

example : ¬ RegionalTerritoryTransferAmendmentObjectionTimely True 31 := by
  simp [RegionalTerritoryTransferAmendmentObjectionTimely]

example : RegionalTerritoryTransferOrderEffectiveDate 20260101 none = 20260101 := rfl

example : ¬ MunicipalTerritoryRuleBreachDoesNotInvalidateAct True True := by
  simp [MunicipalTerritoryRuleBreachDoesNotInvalidateAct]

end QuebecLaw.MunicipalTerritory.Provisions361To400
