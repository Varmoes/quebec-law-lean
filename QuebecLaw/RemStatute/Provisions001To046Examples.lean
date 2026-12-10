import QuebecLaw.RemStatute.Provisions001To046

namespace QuebecLaw.RemStatute.Provisions001To046

example : exclusiveFundPartnershipGate True True True 1 1 := by simp [exclusiveFundPartnershipGate]
example : ¬ exclusiveFundPartnershipGate True True True 1 2 := by simp [exclusiveFundPartnershipGate]
example : remLandUseShortenedPeriod true 60 := by simp [remLandUseShortenedPeriod]
example : remLandUseShortenedPeriod false 45 := by simp [remLandUseShortenedPeriod]
example : ¬ defaultRoadOccupationTiming True True True 59 := by simp [defaultRoadOccupationTiming]
example : defaultRoadOccupationTiming True True True 60 := by simp [defaultRoadOccupationTiming]
example : ¬ municipalInspectionWindow True False 14 := by simp [municipalInspectionWindow]
example : additionalAuthorityContributionCaps 600000000 50 := by simp [additionalAuthorityContributionCaps]
example : ¬ limitedPartnershipOwnershipThresholds True 1000 999 := by
  simp [limitedPartnershipOwnershipThresholds]
example : ¬ transferDutyException True True True True False := by simp [transferDutyException]

end QuebecLaw.RemStatute.Provisions001To046
