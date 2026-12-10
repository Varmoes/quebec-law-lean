import QuebecLaw.TaxationAct.Provisions7741To8040

namespace QuebecLaw.TaxationAct.Provisions7741To8040

example : section1121_13 100 70 = 70 := rfl

example : section1129_0_0_4_2 20260131 20260331 = 20260131 := rfl

example : ¬ section1129_4_3_23_1 "1029.8.36.0.3.48" False := by
  simp [section1129_4_3_23_1]

example : section1129_12_14 200 100 50 30 = (5000, 100) := rfl

example : section1129_12_33 913 300 = (273900, 1826) := rfl

example : ¬ section1129_12_24 20090623 True := by
  simp [section1129_12_24]

example : section1129_25_2 660000000 = (150000000, 100) := rfl

example : ¬ inApplicableEdition False (section1129_26_1 90) := by
  simp [inApplicableEdition]

end QuebecLaw.TaxationAct.Provisions7741To8040
