import QuebecLaw.CivilProcedure.HistoricalSmallClaimsMediationPilot

namespace QuebecLaw.CivilProcedure.HistoricalSmallClaimsMediationPilot

example : historicallyApplicable True 20150515 := by
  unfold historicallyApplicable
  decide

example : ¬ historicallyApplicable True 20180515 := by
  unfold historicallyApplicable
  decide

example : ¬ historicallyApplicable False 20180514 := by
  unfold historicallyApplicable
  decide

example : ¬ mediationRequired True 20180514 True True True True := by
  unfold mediationRequired historicallyApplicable
  decide

example : ¬ absenceCancellationAvailable True 20180514 29 True := by
  unfold absenceCancellationAvailable historicallyApplicable
  decide

example : sessionHeldTimely True 20180514 45 True := by
  unfold sessionHeldTimely historicallyApplicable
  decide

example : ¬ sessionHeldTimely True 20180514 45 False := by
  unfold sessionHeldTimely historicallyApplicable
  decide

example : ¬ separateCommunicationsSatisfied True 20180514 True True True False := by
  unfold separateCommunicationsSatisfied historicallyApplicable
  decide

end QuebecLaw.CivilProcedure.HistoricalSmallClaimsMediationPilot
