import QuebecLaw.Derivatives.ClearingAgencyCollateral

namespace QuebecLaw.Derivatives.ClearingAgencyCollateral

example : ¬ customerCollateralUseAllowed (.customerCredit False) True := by
  simp [customerCollateralUseAllowed, CollateralPurpose.allowed]
example : ¬ collateralUseForIntermediaryDefaultAllowed True True False := by
  simp [collateralUseForIntermediaryDefaultAllowed]
example : ¬ originalMonthlyRegulatoryReportCompliant True True True 11 := by
  simp [originalMonthlyRegulatoryReportCompliant]
example : ¬ transferUponCustomerRequestRequired True True True False True := by
  simp [transferUponCustomerRequestRequired]
example : ¬ exemptionAuthorityAvailable .ontario .securitiesRegulatoryAuthority True := by
  simp [exemptionAuthorityAvailable, ExemptionJurisdiction.actorPermitted]
example : originalTextCommenced 20170703 := by simp [originalTextCommenced]

end QuebecLaw.Derivatives.ClearingAgencyCollateral
