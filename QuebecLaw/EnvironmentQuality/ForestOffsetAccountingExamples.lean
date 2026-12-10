import QuebecLaw.EnvironmentQuality.ForestOffsetAccounting

namespace QuebecLaw.EnvironmentQuality.ForestOffsetAccounting

example : inputAmendmentBar41 True True True := by simp [inputAmendmentBar41]
example : ¬ inputAmendmentBar41 False True True := by simp [inputAmendmentBar41]
example : statisticallySignificant56 49999 := by simp [statisticallySignificant56]
example : ¬ statisticallySignificant56 50000 := by simp [statisticallySignificant56]
example : initialSoilStockScaled57 1991 100 = 1016700 := rfl
example : ¬ leakageFromRates67 True 4 4 := by simp [leakageFromRates67]
example : outcome75 15 20 = -5 := rfl
example : ¬ ministerProjectDecision77 True True True False 90 := by simp [ministerProjectDecision77]

end QuebecLaw.EnvironmentQuality.ForestOffsetAccounting
