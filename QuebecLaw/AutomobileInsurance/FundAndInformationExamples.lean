import QuebecLaw.AutomobileInsurance.FundAndInformation

namespace QuebecLaw.AutomobileInsurance.FundAndInformation

example : excludedFromSAAQApplication False False False False False True := by
  simp [excludedFromSAAQApplication]

example : ¬ judgmentNoticeRequirementMet True False := by
  simp [judgmentNoticeRequirementMet]

example : ¬ maySetPassengerTransportContribution True False True True True := by
  simp [maySetPassengerTransportContribution]

example : healthServicesPayment1998 1998 88654360 := ⟨rfl, rfl⟩

example : ¬ fallbackHealthServicesPayment 1999 88654360 False := by
  simp [fallbackHealthServicesPayment]

example : ¬ mayExchangeNecessaryHealthCostInformation True True True True True True False := by
  simp [mayExchangeNecessaryHealthCostInformation]

end QuebecLaw.AutomobileInsurance.FundAndInformation
