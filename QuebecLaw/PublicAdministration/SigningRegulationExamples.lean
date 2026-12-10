import QuebecLaw.PublicAdministration.SigningRegulation

open QuebecLaw.PublicAdministration.SigningRegulation

example : maySignAlone True True True False True False := by simp [maySignAlone]
example : ¬ maySignAlone False True True True False False := by simp [maySignAlone]
example : amountForThreshold [5000, 10000] = 15000 := rfl
example : riderWithinCeiling 1000 1000 := by simp [riderWithinCeiling]
example : associateSupplyAmountAuthorized .french False 25000 := by
  simp [associateSupplyAmountAuthorized]
example : ¬ associateSupplyAmountAuthorized .english False 25000 := by
  simp [associateSupplyAmountAuthorized]
example : associateSupplyAmountAuthorized .english True 25001 := by
  simp [associateSupplyAmountAuthorized]
example : materialResourcesSupplyCeiling true = 250000 := rfl
example : financialResourcesSupplyCeiling false = 20000 := rfl
