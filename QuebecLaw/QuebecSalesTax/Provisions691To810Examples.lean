import QuebecLaw.QuebecSalesTax.Provisions691To810

namespace QuebecLaw.QuebecSalesTax.Provisions691To810

example : fourQuarterSmallSupplierThreshold 30000 0 false := by
  simp [fourQuarterSmallSupplierThreshold]

example : ¬ currentQuarterSmallSupplierThresholdExceeded 30000 0 false := by
  simp [currentQuarterSmallSupplierThresholdExceeded]

example : directSellerBadDebtRecoveryRatio 5 60 10 120 := by
  simp [directSellerBadDebtRecoveryRatio]

example : masterPensionDeemedTaxRatio 25 120 20 1 4 false := by
  simp [masterPensionDeemedTaxRatio]

example : networkRepresentativeCommissionLimit 30000 365 := by
  simp [networkRepresentativeCommissionLimit]

example : suretyDirectInputRefundCap 80 90 20 = 70 := rfl

example : ¬ inApplicableEdition False (receivershipDivisionTrigger True) := by
  simp [inApplicableEdition]

end QuebecLaw.QuebecSalesTax.Provisions691To810
