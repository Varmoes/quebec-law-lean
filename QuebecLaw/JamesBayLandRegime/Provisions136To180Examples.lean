import QuebecLaw.JamesBayLandRegime.Provisions136To180

namespace QuebecLaw.JamesBayLandRegime.Provisions136To180

example : ¬ noCompensationForDirectBenefit130 True True False False := by
  simp [noCompensationForDirectBenefit130]
example : deemedDirectBenefit133 False False True True := by simp [deemedDirectBenefit133]
example : moneyCompensationFallback135 True 120 := by simp [moneyCompensationFallback135]
example : disputeForum137 false = .tribunal := rfl
example : ¬ specialCategoryPublicService138 True True True 11 := by simp [specialCategoryPublicService138]
example : mineralExerciseGate145 True True False True := by simp [mineralExerciseGate145]
example : ¬ governmentChoiceFallback159 True True 121 := by simp [governmentChoiceFallback159]
example : ¬ soapstoneCancellation173 True True True 29 := by simp [soapstoneCancellation173]

end QuebecLaw.JamesBayLandRegime.Provisions136To180
