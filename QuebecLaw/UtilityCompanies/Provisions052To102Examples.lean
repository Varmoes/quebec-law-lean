import QuebecLaw.UtilityCompanies.Provisions052To102

namespace QuebecLaw.UtilityCompanies.Provisions052To102

example : shareCallSpacingAndMaximumCompliant True false 10 1 := by
  simp [shareCallSpacingAndMaximumCompliant]

example : ¬ shareCallSpacingAndMaximumCompliant True true 10 2 := by
  simp [shareCallSpacingAndMaximumCompliant]

example : ¬ municipalChiefOfficerExOfficioDirector True True 0 0 := by
  simp [municipalChiefOfficerExOfficioDirector]

example : municipalChiefOfficerExOfficioDirector True True 10 100 := by
  simp [municipalChiefOfficerExOfficioDirector]

example : ¬ utilityArrearsSuspensionGate True True True 47 := by
  simp [utilityArrearsSuspensionGate]

example : ¬ utilityArrearsSuspensionGate False True True 48 := by
  simp [utilityArrearsSuspensionGate]

example : continuingUtilityEntryObstructionPenaltyMatches True True 2 48 := by
  simp [continuingUtilityEntryObstructionPenaltyMatches]

example : ¬ coveredDebtSecurityDenominationCompliant True 199 := by
  simp [coveredDebtSecurityDenominationCompliant]

example : unauthorizedUtilityConnectionFineMatches True True 3 132 := by
  simp [unauthorizedUtilityConnectionFineMatches]

end QuebecLaw.UtilityCompanies.Provisions052To102
