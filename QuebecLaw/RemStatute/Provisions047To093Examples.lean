import QuebecLaw.RemStatute.Provisions047To093

namespace QuebecLaw.RemStatute.Provisions047To093

example : ¬ historicalRemShareSubscriptionFundingAuthorized 20200401 1 True True := by
  simp [historicalRemShareSubscriptionFundingAuthorized]
example : remShareSubscriptionFundingAuthorized 24700000 True := by
  simp [remShareSubscriptionFundingAuthorized]
example : ¬ remShareSubscriptionFundingAuthorized 24700001 True := by
  simp [remShareSubscriptionFundingAuthorized]
example : ¬ remExpropriationPriorRulesPreserved True False True := by
  simp [remExpropriationPriorRulesPreserved]
example : historicalRemDuesRatePercentage 20191231 true = some 65 := by decide
example : historicalRemDuesRatePercentage 20200101 true = some 80 := by decide
example : historicalRemDuesRatePercentage 20210101 true = none := by decide
example : ¬ bridgeBonaventureDuesActionsTimely True False 20260912 := by
  simp [bridgeBonaventureDuesActionsTimely]

end QuebecLaw.RemStatute.Provisions047To093
