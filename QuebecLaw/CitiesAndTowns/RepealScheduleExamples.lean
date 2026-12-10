import QuebecLaw.CitiesAndTowns.RepealSchedule

open QuebecLaw.CitiesAndTowns.RepealSchedule

example : ¬ predecessorProvisionRepealed .section4a True True False := by
  simp [predecessorProvisionRepealed, excepted]
example : ¬ predecessorProvisionRepealed .section658 True True True := by
  simp [predecessorProvisionRepealed, excepted]
example : predecessorProvisionRepealed .section576 True True False := by
  simp [predecessorProvisionRepealed, excepted]
example : ¬ predecessorProvisionRepealed .other True False False := by
  simp [predecessorProvisionRepealed, excepted]
