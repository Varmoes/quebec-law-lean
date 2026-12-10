import QuebecLaw.InuitNaskapiHealthServices.SeniorsResidence

namespace QuebecLaw.InuitNaskapiHealthServices.SeniorsResidence

example : section4 5 True := by simp [section4]

example : ¬ section4 6 True := by simp [section4]

example : section30 199 = 1 := rfl
example : section30 200 = 2 := rfl
example : section33 100 = 2 := rfl
example : section33 200 = 3 := rfl

example : ¬ section76 True True True True True True True := by simp [section76]

example : scheduleIIGeneralMinimum 50 = 2000000 := rfl
example : scheduleIIGeneralMinimum 51 = 5000000 := rfl

example : ¬ inHistoricalEdition False (section4 5 True) := by
  simp [inHistoricalEdition]

end QuebecLaw.InuitNaskapiHealthServices.SeniorsResidence
