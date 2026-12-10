import QuebecLaw.JamesBayHarvestRights.Provisions038To067

namespace QuebecLaw.JamesBayHarvestRights.Provisions038To067

example : renewedCommercialExclusivity32_1 True True 20241110 := by
  simp [renewedCommercialExclusivity32_1, renewalWindow, Renewal2025.withinRenewedPeriod,
    Renewal2025.renewalBegins, Renewal2025.fifthAnniversary]
example : ¬ renewedCommercialExclusivity32_1 True True 20291110 := by
  simp [renewedCommercialExclusivity32_1, renewalWindow, Renewal2025.withinRenewedPeriod,
    Renewal2025.renewalBegins, Renewal2025.fifthAnniversary]
example : ¬ renewedCaptiveWildlifeExclusivity32_2 True False True True 20260101 := by
  simp [renewedCaptiveWildlifeExclusivity32_2, renewalWindow, Renewal2025.withinRenewedPeriod,
    Renewal2025.renewalBegins, Renewal2025.fifthAnniversary]
example : ¬ licenceConditions32_4 True True False False 13 := by simp [licenceConditions32_4]
example : ¬ sharedNaskapiInuitApproval32_11 True True False := by simp [sharedNaskapiInuitApproval32_11]
example : ¬ outfittingConsentGate40 True True True False := by simp [outfittingConsentGate40]
example : ¬ naskapiHistoricalSitePreference43_1 True True True True True := by
  simp [naskapiHistoricalSitePreference43_1]

end QuebecLaw.JamesBayHarvestRights.Provisions038To067
