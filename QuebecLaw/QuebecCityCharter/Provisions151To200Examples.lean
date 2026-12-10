import QuebecLaw.QuebecCityCharter.Provisions151To200

namespace QuebecLaw.QuebecCityCharter.Provisions151To200

example : ¬ WasteTreatmentContract109 True True False := by simp [WasteTreatmentContract109]
example : ¬ BoroughTariff125 True True 101 100 := by simp [BoroughTariff125]
example : MinisterMayRequireSectorApproval128 True True 75 100 := by
  simp [MinisterMayRequireSectorApproval128]
example : ¬ MinisterMayRequireSectorApproval128 True True 74 100 := by
  simp [MinisterMayRequireSectorApproval128]
example : DeemedQuarterAppropriation128_1 True 701 100 25 := by simp [DeemedQuarterAppropriation128_1]
example : ¬ TaxLimitationRoute130 True True False False := by simp [TaxLimitationRoute130]
example : SectorPropertyIncreaseCap130_1 100 105 := by simp [SectorPropertyIncreaseCap130_1]

end QuebecLaw.QuebecCityCharter.Provisions151To200
