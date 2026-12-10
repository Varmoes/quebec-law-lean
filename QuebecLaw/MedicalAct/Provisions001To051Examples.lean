import QuebecLaw.MedicalAct.Provisions001To051

namespace QuebecLaw.MedicalAct.Provisions001To051

example : section6 1 14 := by simp [section6]
example : ¬ section6 1 15 := by simp [section6]

example : section29 True False True := by simp [section29]
example : ¬ section29 True False False := by simp [section29]

example : section33 True False True True := by simp [section33]
example : ¬ section33 True False False True := by simp [section33]

example : section43 True False True False := by simp [section43]
example : ¬ section43 True False False False := by simp [section43]

example : ¬ inApplicableEdition True False (section12 4) := by simp [inApplicableEdition]

end QuebecLaw.MedicalAct.Provisions001To051
