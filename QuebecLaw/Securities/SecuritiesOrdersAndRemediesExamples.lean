import QuebecLaw.Securities.SecuritiesOrdersAndRemedies

namespace QuebecLaw.Securities.SecuritiesOrdersAndRemedies

example : ¬ affectedPersonApplicationAllowed True (.amendmentOrRevocation True True 14) := by
  simp [affectedPersonApplicationAllowed, OrderApplication.requirementsMet]
example : ¬ distributionTermsOrderRequired True True True := by
  simp [distributionTermsOrderRequired]
example : ¬ distributionTermsChallengeAvailable True True := by simp [distributionTermsChallengeAvailable]
example : ceaseTradeOrActivityOrderEffective True False True True := by
  simp [ceaseTradeOrActivityOrderEffective]
example : ¬ filingMayBeRefused True True True := by simp [filingMayBeRefused]

end QuebecLaw.Securities.SecuritiesOrdersAndRemedies
