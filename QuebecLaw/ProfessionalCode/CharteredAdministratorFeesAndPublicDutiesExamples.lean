import QuebecLaw.ProfessionalCode.CharteredAdministratorFeesAndPublicDuties

namespace QuebecLaw.ProfessionalCode.CharteredAdministratorFeesAndPublicDuties

def earlierCase : VersionContext := ⟨20250101, True⟩
def amendedCase : VersionContext := ⟨20260521, True⟩

example : earlierFeesBelongToCompany earlierCase True False := by
  simp [earlierFeesBelongToCompany, VersionContext.earlierOrganizationRulesApply,
    VersionContext.applies, earlierCase]

example : ¬ earlierFeesBelongToCompany amendedCase True False := by
  simp [earlierFeesBelongToCompany, VersionContext.earlierOrganizationRulesApply, amendedCase]

example : organizationInvoiceCompliant amendedCase True True := by
  simp [organizationInvoiceCompliant, VersionContext.applies, amendedCase]

example : ¬ organizationInvoiceCompliant earlierCase True True := by
  simp [organizationInvoiceCompliant, earlierCase]

example : ¬ advertisedOfferCompliant amendedCase 44 True True True := by
  simp [advertisedOfferCompliant]

end QuebecLaw.ProfessionalCode.CharteredAdministratorFeesAndPublicDuties
