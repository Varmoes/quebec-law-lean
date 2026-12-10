import QuebecLaw.MunicipalCode.Provisions1306To1350

namespace QuebecLaw.MunicipalCode.Provisions1306To1350

example : ¬ largeMunicipalityAuditReportTimely 10000 31 True True := by
  simp [largeMunicipalityAuditReportTimely]

example : ratepayerAuditRequired 10 500 True True False True := by
  simp [ratepayerAuditRequired]

example : ¬ clerkAuditShortagePaymentTimely 16 True := by
  simp [clerkAuditShortagePaymentTimely]

example : annualMunicipalTaxInterestRatePercent none = 5 := by decide

example : ¬ thirdPartyTaxSubrogationEffective True True True True False := by
  simp [thirdPartyTaxSubrogationEffective]

example : sharedTransitRegistrationTaxAdopted 10 15 True True True True True := by
  simp [sharedTransitRegistrationTaxAdopted]

example : ¬ sharedTransitRegistrationTaxAdopted 9 15 True True True True True := by
  simp [sharedTransitRegistrationTaxAdopted]

end QuebecLaw.MunicipalCode.Provisions1306To1350
