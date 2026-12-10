import QuebecLaw.TaxAdministration.Provisions088To174

namespace QuebecLaw.TaxAdministration.Provisions088To174

private def verified : Applicability := ⟨True, True⟩
private def unverified : Applicability := ⟨False, True⟩

example : nonRenewalNotice verified 60 True False := by
  simp [nonRenewalNotice, Applicability.verified, verified]
example : ¬ nonRenewalNotice verified 61 True False := by
  simp [nonRenewalNotice, Applicability.verified, verified]
example : ¬ nonRenewalNotice unverified 60 True False := by
  simp [nonRenewalNotice, Applicability.verified, unverified]
example : salesTaxElectronicThreshold verified 1000000 True False False := by
  simp [salesTaxElectronicThreshold, Applicability.verified, verified]
example : ¬ otherTaxElectronicThreshold verified 1000000 True True := by
  simp [otherTaxElectronicThreshold, Applicability.verified, verified]
example : otherTaxElectronicThreshold verified 1000001 True True := by
  simp [otherTaxElectronicThreshold, Applicability.verified, verified]
example : recoverExcessRefund verified 120 100 20 True := by
  simp [recoverExcessRefund, Applicability.verified, verified]
example : ¬ electronicRecordPresumption verified False True True False := by
  simp [electronicRecordPresumption, Applicability.verified, verified]
example : ¬ electronicRecordPresumption verified True True True True := by
  simp [electronicRecordPresumption, Applicability.verified, verified]

end QuebecLaw.TaxAdministration.Provisions088To174
