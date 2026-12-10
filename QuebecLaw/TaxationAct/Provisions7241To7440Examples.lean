import QuebecLaw.TaxationAct.Provisions7241To7440

namespace QuebecLaw.TaxationAct.Provisions7241To7440

example : section1049_0_0_1 1 = 1000 := rfl

example : section1049_0_0_1 50 = 5000 := rfl

example : section1049_0_5 200000 10000 = 110000 := rfl

example : section1049_14_23 500 = 10000 := rfl

example : section1053_0_1_1 180 250 = (226, 250) := rfl

example : ¬ section1056_4_0_1 20260102 20260101 True True := by
  simp [section1056_4_0_1]

example : ¬ inApplicableEdition False (section1056_8 True False False) := by
  simp [inApplicableEdition]

end QuebecLaw.TaxationAct.Provisions7241To7440
