import QuebecLaw.ConsumerProtection.AutomobileRepairsAndServices

namespace QuebecLaw.ConsumerProtection.AutomobileRepairsAndServices

example : ¬ applianceEstimateComplies False False False False False := by
  simp [applianceEstimateComplies]

example : prepaidExpiryProhibited True False False := by simp [prepaidExpiryProhibited]

example : ¬ timeshareDivisionApplies True False True False := by simp [timeshareDivisionApplies]

example : ¬ loyaltyProgramContract True True True := by simp [loyaltyProgramContract]

example : 179 ∈ applianceRepairCrossReferences := by decide

end QuebecLaw.ConsumerProtection.AutomobileRepairsAndServices
