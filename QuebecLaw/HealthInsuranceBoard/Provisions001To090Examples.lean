import QuebecLaw.HealthInsuranceBoard.Provisions001To090

namespace QuebecLaw.HealthInsuranceBoard.Provisions001To090

example : section2_0_1 1 False := by simp [section2_0_1]
example : ¬ section2_0_1 1 True := by simp [section2_0_1]

example : section2_0_10 13 True True True := by simp [section2_0_10]
example : ¬ section2_0_10 13 True True False := by simp [section2_0_10]
example : section2_0_10 14 True True False := by simp [section2_0_10]

example : section34 100000 4 100 = (400000, 100) := rfl
example : section34_0_0_0_3 20260520 20260620 = 20260520 := rfl

example : ¬ inApplicableEdition True False (section7 15 True True) := by
  simp [inApplicableEdition]

end QuebecLaw.HealthInsuranceBoard.Provisions001To090
