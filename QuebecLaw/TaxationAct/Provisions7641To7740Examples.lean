import QuebecLaw.TaxationAct.Provisions7641To7740

namespace QuebecLaw.TaxationAct.Provisions7641To7740

private def applies : Context := ⟨fun _ => True⟩
private def inapplicable : Context := ⟨fun _ => False⟩

example : secondOrdinaryShareShortfall applies True False 99 100 := by
  simp [secondOrdinaryShareShortfall, applies]

example : ¬ secondOrdinaryShareShortfall applies True False 100 100 := by
  simp [secondOrdinaryShareShortfall, applies]

example : ordinaryReplacementShareTaxFormula applies True 15 1000 0 0 0 := by
  simp [ordinaryReplacementShareTaxFormula, applies]

example : ¬ nonresidentVendorPurchaserTaxBase applies True False 103 900 100 := by
  simp [nonresidentVendorPurchaserTaxBase, applies]

example : nonresidentVendorPurchaserTaxBase applies True True 103 900 100 := by
  simp [nonresidentVendorPurchaserTaxBase, applies]

example : ¬ treatyExemptPropertyPurchaseNotice applies True True True False := by
  simp [treatyExemptPropertyPurchaseNotice, applies]

example : treatyExemptPropertyPurchaseNotice applies True True False False := by
  simp [treatyExemptPropertyPurchaseNotice, applies]

example : ¬ mutualFundTrustQualification inapplicable True True True False := by
  simp [mutualFundTrustQualification, inapplicable]

example : mutualFundTrustExcessDesignationCarryForward applies True 25 100 75 := by
  simp [mutualFundTrustExcessDesignationCarryForward, applies]

end QuebecLaw.TaxationAct.Provisions7641To7740
