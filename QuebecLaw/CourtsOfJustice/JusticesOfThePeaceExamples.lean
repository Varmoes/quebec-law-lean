import QuebecLaw.CourtsOfJustice.JusticesOfThePeace

namespace QuebecLaw.CourtsOfJustice.JusticesOfThePeace

example : ¬ presidingExperience 9 True := by simp [presidingExperience]

example : presidingExperience 10 True := by simp [presidingExperience]

example : ¬ presidingAgeCessation 69 := by simp [presidingAgeCessation]

example : presidingAgeCessation 70 := by simp [presidingAgeCessation]

example : conditionsOrderCommencement 12 12 none := by simp [conditionsOrderCommencement]

example : conditionsOrderCommencement 9 12 (some 9) := by simp [conditionsOrderCommencement]

example : retiredDailyPay 250 100 25000 := by simp [retiredDailyPay]

example : ¬ retiredDailyPay 0 100 0 := by simp [retiredDailyPay]

example : ¬ telephoneAppearanceCoverage False True False False False := by
  simp [telephoneAppearanceCoverage]

end QuebecLaw.CourtsOfJustice.JusticesOfThePeace
