import QuebecLaw.HighwaySafety.LicenceRecordsAndPenalties

namespace QuebecLaw.HighwaySafety.LicenceRecordsAndPenalties

example : fine137Applies True 30 := by simp [fine137Applies, FineBand.includes, FineBand.bounds]
example : ¬ fine137Applies True 61 := by simp [fine137Applies, FineBand.includes, FineBand.bounds]

example : ¬ fine139Applies .alcoholInterlockRequirement 200 := by
  simp [fine139Applies, Section139Breach.fineBand, FineBand.includes, FineBand.bounds]

example : fine1431Applies True .section185 600 := by
  simp [fine1431Applies, SuspensionGround.intermediate, FineBand.includes, FineBand.bounds]

example : ¬ fine1431Applies True .section2024Other 600 := by
  simp [fine1431Applies, SuspensionGround.intermediate, FineBand.includes, FineBand.bounds]

example : ¬ fine143Applies True .section20241Other 600 := by simp [fine143Applies]

example : fine1441Applies True True true 2100 := by
  simp [fine1441Applies, FineBand.includes, FineBand.bounds]

end QuebecLaw.HighwaySafety.LicenceRecordsAndPenalties
