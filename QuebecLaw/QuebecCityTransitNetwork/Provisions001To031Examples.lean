import QuebecLaw.QuebecCityTransitNetwork.Provisions001To031

namespace QuebecLaw.QuebecCityTransitNetwork.Provisions001To031

example : ¬ networkExpropriationPermitRestrictionApplies True True True True := by
  simp [networkExpropriationPermitRestrictionApplies]

example : ¬ networkAssetFinancingCompensationWithinCap 101 100 := by
  simp [networkAssetFinancingCompensationWithinCap]

example : networkServitudePublicationRequired True False True False := by
  simp [networkServitudePublicationRequired]

example : ¬ networkMinisterialPowerDelegableToMobilite True True True := by
  simp [networkMinisterialPowerDelegableToMobilite]

example : ¬ networkProgressReportComplies 46 True True True := by
  simp [networkProgressReportComplies]

end QuebecLaw.QuebecCityTransitNetwork.Provisions001To031
