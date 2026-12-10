import QuebecLaw.HighwaySafety.Licensing

namespace QuebecLaw.HighwaySafety.Licensing

example : ¬ highBloodAlcoholCategory True True 159 := by simp [highBloodAlcoholCategory]

example : ¬ interlockReliefApplicationComplies True True True 59 := by
  simp [interlockReliefApplicationComplies]

example : ¬ interlockReliefMayBeRequested True 9 := by simp [interlockReliefMayBeRequested]

example : ¬ post187point1LicenceTimingComplies True 2 11 := by
  simp [post187point1LicenceTimingComplies]

end QuebecLaw.HighwaySafety.Licensing
