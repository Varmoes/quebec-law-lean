import QuebecLaw.Derivatives.MarketOversightAndRegistration

namespace QuebecLaw.Derivatives.MarketOversightAndRegistration

example : ¬ financialFilingCompliant True True 91 := by simp [financialFilingCompliant]
example : ¬ dealerDeemedPublishedMarket True True := by simp [dealerDeemedPublishedMarket]
example : ¬ conductPrescriptionAvailable (.authority True False) True True := by
  simp [conductPrescriptionAvailable, ConductAuthority.authorized]
example : ¬ authorityAmendmentOrderAvailable .en True False True := by
  simp [authorityAmendmentOrderAvailable, Edition.entityScope]
example : ¬ securitiesRegistrantDeemedRegistered True False True True := by
  simp [securitiesRegistrantDeemedRegistered]
example : bestExecutionCompliant True True False := by simp [bestExecutionCompliant]
example : ¬ bestExecutionCompliant True False False := by simp [bestExecutionCompliant]

end QuebecLaw.Derivatives.MarketOversightAndRegistration
