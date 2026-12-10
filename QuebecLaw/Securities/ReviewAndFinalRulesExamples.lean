import QuebecLaw.Securities.ReviewAndFinalRules

namespace QuebecLaw.Securities.ReviewAndFinalRules

example : ¬ tribunalReviewAvailable 30 True True True False := by
  simp [tribunalReviewAvailable]

example : tribunalReviewAvailable 30 True True False False := by
  simp [tribunalReviewAvailable]

example : recognizedOrganizationCost 1000 850 = 1000 := rfl
example : recognizedOrganizationCost 1000 1200 = 1200 := rfl

example : ¬ draftUnder331_1MayAdvance 29 True False False := by
  simp [draftUnder331_1MayAdvance]

example : regulationUnder331_1EffectiveDate 20240101 (some 20240201) = 20240201 := rfl

example : ¬ authorityMayRegularizeDistribution 19830406 True True := by
  simp [authorityMayRegularizeDistribution]

example : fundingSource .supplementary1982To1983 = .consolidatedRevenueFund := rfl

end QuebecLaw.Securities.ReviewAndFinalRules
