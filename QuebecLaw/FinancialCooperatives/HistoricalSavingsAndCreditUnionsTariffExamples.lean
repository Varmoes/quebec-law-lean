import QuebecLaw.FinancialCooperatives.HistoricalSavingsAndCreditUnionsTariff

open QuebecLaw.FinancialCooperatives.HistoricalSavingsAndCreditUnionsTariff

example : originalFeeDollars .incorporationAmalgamationWindingUpOrDissolution = 200 := rfl

example : originalFeeDollars .incorporationCertificateCorrectionOrLocalAddressChange = 50 := rfl

example : originalFeeVersionApplies 19920108 True := by
  simp [originalFeeVersionApplies]

example : ¬ originalFeeVersionApplies 19930401 True := by
  simp [originalFeeVersionApplies]

example : ¬ originalFeeVersionApplies 19920108 False := by
  simp [originalFeeVersionApplies]

example : ¬ feeDueAtApplication True True False := by
  simp [feeDueAtApplication]
