import QuebecLaw.MunicipalCommission.Provisions101To147

namespace QuebecLaw.MunicipalCommission.Provisions101To147

example : ¬ taxSaleListTransmissionTimely 9 True := by
  simp [taxSaleListTransmissionTimely]

example : taxSaleRedemptionYears true = 1 := by decide

example : taxSaleRedemptionInterestPercent 1 true = 20 := by decide

example : ¬ localMunicipalitySubjectToCommissionAudit 100000 := by
  simp [localMunicipalitySubjectToCommissionAudit]

example : ¬ commissionAuditJudicialRecourseBarApplies True True True := by
  simp [commissionAuditJudicialRecourseBarApplies]

example : commissionMayPerformMayoralFunctions True True False True := by
  simp [commissionMayPerformMayoralFunctions]

end QuebecLaw.MunicipalCommission.Provisions101To147
