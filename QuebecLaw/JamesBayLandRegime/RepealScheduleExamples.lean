import QuebecLaw.JamesBayLandRegime.RepealSchedule

namespace QuebecLaw.JamesBayLandRegime.RepealSchedule

example : historicalTextRepealed True True := by simp [historicalTextRepealed]
example : ¬ historicalTextRepealed True False := by simp [historicalTextRepealed]
example : ¬ historicalTextRepealed False True := by simp [historicalTextRepealed]

end QuebecLaw.JamesBayLandRegime.RepealSchedule
