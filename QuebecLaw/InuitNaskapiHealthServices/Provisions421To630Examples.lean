import QuebecLaw.InuitNaskapiHealthServices.Provisions421To630

namespace QuebecLaw.InuitNaskapiHealthServices.Provisions421To630

example : section275 True True True False False := by simp [section275]

example : ¬ section275 True False True False False := by simp [section275]

example : section305_1 60 True := by simp [section305_1]

example : ¬ section305_1 61 True := by simp [section305_1]

example : ¬ section309_1 121 True True := by simp [section309_1]

example : section346_0_20_4 15 60 True := by simp [section346_0_20_4]

example : ¬ inApplicableEdition True False (section348 True True) := by
  simp [inApplicableEdition]

end QuebecLaw.InuitNaskapiHealthServices.Provisions421To630
