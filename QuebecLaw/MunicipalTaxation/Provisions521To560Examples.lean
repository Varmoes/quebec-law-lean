import QuebecLaw.MunicipalTaxation.Provisions521To560

namespace QuebecLaw.MunicipalTaxation.Provisions521To560

example : SectoralBasicRateRange244_64_16 666 1000 := by simp [SectoralBasicRateRange244_64_16]
example : ¬ SectoralBasicRateRange244_64_16 1334 1000 := by simp [SectoralBasicRateRange244_64_16]
example : StandardizedBasicRate244_64_17 [(1, 50), (3, 50)] 2 1 := by
  simp [StandardizedBasicRate244_64_17]
example : ¬ EmergencyTaxAdministrationCap244_74 31 1000 := by
  simp [EmergencyTaxAdministrationCap244_74]
example : ¬ UnworkedAgriculturalLandRate244_77 31 10 := by simp [UnworkedAgriculturalLandRate244_77]
example : ¬ MunicipalTardinessPenalty250_1 True 51 1000 12 := by
  simp [MunicipalTardinessPenalty250_1]
example : TwoInstalmentOption252 True 30000 30000 := by simp [TwoInstalmentOption252]

end QuebecLaw.MunicipalTaxation.Provisions521To560
