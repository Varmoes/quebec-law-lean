import QuebecLaw.MunicipalElectricPower.Provisions001To023

namespace QuebecLaw.MunicipalElectricPower.Provisions001To023

example : ¬ equivalentClassCostCapSatisfied ⟨True⟩ True True 101 100 := by
  simp [equivalentClassCostCapSatisfied]

example : commissionManagementAuthorized ⟨True⟩ True False False True True 50 := by
  simp [commissionManagementAuthorized]

example : ¬ commissionManagementAuthorized ⟨True⟩ True False False True False 50 := by
  simp [commissionManagementAuthorized]

example : ¬ nonHydroSupplyAuthorized ⟨False⟩ True True True True := by
  simp [nonHydroSupplyAuthorized]

end QuebecLaw.MunicipalElectricPower.Provisions001To023
