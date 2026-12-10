import QuebecLaw.HealthInsurance.Provisions001To117

namespace QuebecLaw.HealthInsurance.Provisions001To117

example : section14 "13.1" := by simp [section14]
example : ¬ section14 "13.2" := by simp [section14]

example : section18_3 90 True := by simp [section18_3]
example : ¬ section18_3 91 True := by simp [section18_3]

example : section22_5 True True True True := by simp [section22_5]
example : ¬ section22_5 True True False True := by simp [section22_5]

example : section31 5000 false := by simp [section31]
example : ¬ section31 5000 true := by simp [section31]

example : ¬ inApplicableEdition True False (section27 5) := by simp [inApplicableEdition]

end QuebecLaw.HealthInsurance.Provisions001To117
