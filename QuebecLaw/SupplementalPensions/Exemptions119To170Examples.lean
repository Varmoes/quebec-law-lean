import QuebecLaw.SupplementalPensions.Exemptions119To170

namespace QuebecLaw.SupplementalPensions.Exemptions119To170

example : fundingPolicyThresholdsForRetention True True 100 105 := by
  unfold fundingPolicyThresholdsForRetention
  decide

example : ¬ fundingPolicyThresholdsForRetention True True 99 105 := by
  unfold fundingPolicyThresholdsForRetention
  decide

example : nonIndexationSurplusCap True True True True 25 20 20 := by
  unfold nonIndexationSurplusCap
  decide

example : ¬ nonIndexationSurplusCap True True True True 25 20 21 := by
  unfold nonIndexationSurplusCap
  decide

example : withdrawalStatementAndChoicePeriods True True 60 30 := by
  unfold withdrawalStatementAndChoicePeriods
  decide

example : ¬ withdrawalStatementAndChoicePeriods True True 60 29 := by
  unfold withdrawalStatementAndChoicePeriods
  decide

example : ¬ withdrawalStatementAndChoicePeriods False True 60 30 := by
  unfold withdrawalStatementAndChoicePeriods
  decide

example : withdrawalPaymentSolvencyRatio True 1000 5 4 1250 := by
  unfold withdrawalPaymentSolvencyRatio
  decide

example : remainingBalanceProportionalAllocation True 600 8 24 200 := by
  unfold remainingBalanceProportionalAllocation
  decide

end QuebecLaw.SupplementalPensions.Exemptions119To170
