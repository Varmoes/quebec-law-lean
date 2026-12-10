import QuebecLaw.PharmacyAct.InstitutionMedicationSales

namespace QuebecLaw.PharmacyAct.InstitutionMedicationSales

private def applies : Context := ⟨True⟩
private def inapplicable : Context := ⟨False⟩

example : saleOrSupplyEligibility applies False True False False False := by
  simp [saleOrSupplyEligibility, applies]

example : ¬ saleOrSupplyEligibility applies True False False False True := by
  simp [saleOrSupplyEligibility, applies]

example : ¬ institutionalDecisionComplies applies True True False := by
  simp [institutionalDecisionComplies, applies]

example : ¬ decisionNoticeComplies applies True True False True True := by
  simp [decisionNoticeComplies, applies]

example : ¬ orderNoticeComplies applies True True True False := by
  simp [orderNoticeComplies, applies]

example : institutionMustStopSaleOrSupply applies True True := by
  simp [institutionMustStopSaleOrSupply, applies]

example : withinRegulatoryRadius applies True 33000 := by
  simp [withinRegulatoryRadius, applies]

example : ¬ withinRegulatoryRadius applies False 30000 := by
  simp [withinRegulatoryRadius, applies]

example : ¬ withinRegulatoryRadius inapplicable True 30000 := by
  simp [withinRegulatoryRadius, inapplicable]

end QuebecLaw.PharmacyAct.InstitutionMedicationSales
