import QuebecLaw.EnvironmentQuality.HistoricalWaterworksApplication

namespace QuebecLaw.EnvironmentQuality.HistoricalWaterworksApplication

example : applicable ⟨False, True, True⟩ true := by simp [applicable]
example : ¬ applicable ⟨False, True, True⟩ false := by simp [applicable]
example : ¬ applicable ⟨False, True, False⟩ true := by simp [applicable]
example : ¬ smallDrinkingWaterExemption4 ⟨True, False, False⟩ True 20 21 := by
  simp [smallDrinkingWaterExemption4, applicable]
example : ¬ campPriorNotice5_2 ⟨True, False, False⟩ True True 21 3 := by
  simp [campPriorNotice5_2, applicable]
example : lakeWithdrawalLimit9_4 ⟨True, False, False⟩ True 15 := by
  simp [lakeWithdrawalLimit9_4, applicable]
example : authorizationTerm15 ⟨False, True, True⟩ True 5 := by
  simp [authorizationTerm15, applicable]

end QuebecLaw.EnvironmentQuality.HistoricalWaterworksApplication
