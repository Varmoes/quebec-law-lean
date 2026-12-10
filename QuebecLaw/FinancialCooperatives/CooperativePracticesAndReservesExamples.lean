import QuebecLaw.FinancialCooperatives.CooperativePracticesAndReserves

open QuebecLaw.FinancialCooperatives.CooperativePracticesAndReserves

example : networkInterestProhibited True False False False False False := by
  simp [networkInterestProhibited]

example : ¬ networkInterestProhibited False False True True False False := by
  simp [networkInterestProhibited]

example : ¬ cooperativeSetOffAvailable True True True True True True := by
  simp [cooperativeSetOffAvailable]

example : ¬ treatedAsNonThirdPerson True True True True := by
  simp [treatedAsNonThirdPerson]

example : unionSecurityAuthorizationMet False False True := by
  simp [unionSecurityAuthorizationMet]

example : ¬ generalReserveInterestUseAllowed True True False := by
  simp [generalReserveInterestUseAllowed]
