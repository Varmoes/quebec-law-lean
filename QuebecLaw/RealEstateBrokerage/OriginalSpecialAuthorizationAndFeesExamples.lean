import QuebecLaw.RealEstateBrokerage.OriginalSpecialAuthorizationAndFees

namespace QuebecLaw.RealEstateBrokerage.OriginalSpecialAuthorizationAndFees

open QuebecLaw.RealEstateBrokerage.OriginalBrokerLicenceRules (OriginalVersionApplies)

example : ¬ SupplementalExamApplicationAvailable True 20100501 True 3 10 := by
  simp [SupplementalExamApplicationAvailable]

example : IndexedFeeRoundedAsRequired True 20100501 85049 850 := by
  simp [IndexedFeeRoundedAsRequired, OriginalVersionApplies]

example : IndexedFeeRoundedAsRequired True 20100501 85050 851 := by
  simp [IndexedFeeRoundedAsRequired, OriginalVersionApplies]

example : OriginalRegulationCommencedBy 20100501 := by
  simp [OriginalRegulationCommencedBy]

example : ¬ OriginalRegulationCommencedBy 20100430 := by
  simp [OriginalRegulationCommencedBy]

end QuebecLaw.RealEstateBrokerage.OriginalSpecialAuthorizationAndFees
