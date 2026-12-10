import QuebecLaw.ConsumerProtection.AdvertisingAndProhibitedPractices

namespace QuebecLaw.ConsumerProtection.AdvertisingAndProhibitedPractices

example : ¬ unauthorizedIdentityOrImageUseProhibited True True True True := by
  simp [unauthorizedIdentityOrImageUseProhibited]

example : ¬ thirdPartyDebtSettlementDisclosureProhibited True True False True True := by
  simp [thirdPartyDebtSettlementDisclosureProhibited]

example : thirdPartyDebtSettlementDisclosureProhibited True True False True False := by
  simp [thirdPartyDebtSettlementDisclosureProhibited]

example : transactionWithoutAssessmentProhibited True False True False False := by
  simp [transactionWithoutAssessmentProhibited]

example : ¬ creditRateAdvertisingComplies True True True True True False := by
  simp [creditRateAdvertisingComplies]

example : ¬ commercialAdvertisingToChildrenProhibited True True True := by
  simp [commercialAdvertisingToChildrenProhibited]

end QuebecLaw.ConsumerProtection.AdvertisingAndProhibitedPractices
