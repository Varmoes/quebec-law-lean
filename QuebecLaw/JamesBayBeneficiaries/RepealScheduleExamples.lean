import QuebecLaw.JamesBayBeneficiaries.RepealSchedule

namespace QuebecLaw.JamesBayBeneficiaries.RepealSchedule

example : historicalTextRepealed True True := by simp [historicalTextRepealed]
example : ¬ historicalTextRepealed False True := by simp [historicalTextRepealed]
example : ¬ historicalTextRepealed True False := by simp [historicalTextRepealed]

end QuebecLaw.JamesBayBeneficiaries.RepealSchedule
