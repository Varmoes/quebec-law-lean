import QuebecLaw.FinancialDistribution.AlternativeDistributionChannels

namespace QuebecLaw.FinancialDistribution.AlternativeDistributionChannels

example : DigitalSpaceChangeNoticeTimely True True 30 := by
  simp [DigitalSpaceChangeNoticeTimely]

example : ¬ DigitalSpaceChangeNoticeTimely True True 31 := by
  simp [DigitalSpaceChangeNoticeTimely]

example : ¬ ClientRequestedInteractionRequiresSuspension True True False := by
  simp [ClientRequestedInteractionRequiresSuspension]

example : ProhibitedDigitalSpaceConduct False True False := by
  simp [ProhibitedDigitalSpaceConduct]

end QuebecLaw.FinancialDistribution.AlternativeDistributionChannels
