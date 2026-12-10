import QuebecLaw.BuildingsEnvironmentalPerformance.Provisions001To032

open QuebecLaw.BuildingsEnvironmentalPerformance.Provisions001To032

example : isBuilding False False True := by simp [isBuilding]

example : ¬ reportingComplies True True True True True False := by simp [reportingComplies]

example : bureauRatingReviewApplicationComplies True True 30 := by
  simp [bureauRatingReviewApplicationComplies]

example : ¬ bureauRatingReviewApplicationComplies True True 31 := by
  simp [bureauRatingReviewApplicationComplies]

example : ¬ registerInformationPublic True False True := by simp [registerInformationPublic]

example : ¬ municipalPenaltyMayBeImposed True True True True True := by
  simp [municipalPenaltyMayBeImposed]

example : fineRangeApplies True False False false 600000 := by simp [fineRangeApplies]

example : ¬ municipalProvisionDeemedUnwrittenUnderSection30 False True False False False := by
  simp [municipalProvisionDeemedUnwrittenUnderSection30]

example : municipalProvisionInoperativeUnderSection31 True True False := by
  simp [municipalProvisionInoperativeUnderSection31]
