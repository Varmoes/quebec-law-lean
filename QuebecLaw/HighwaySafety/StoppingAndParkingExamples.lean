import QuebecLaw.HighwaySafety.StoppingAndParking

namespace QuebecLaw.HighwaySafety.StoppingAndParking

example : ¬ childCannotBeLeftUnattended True True 7 := by simp [childCannotBeLeftUnattended]

example : ¬ highSpeedRoadStoppingProhibited True True True False 70 := by
  simp [highSpeedRoadStoppingProhibited]

example : ¬ listedLocationStoppingProhibited False True True False False := by
  simp [listedLocationStoppingProhibited]

example : childRestraintRequired True False False 144 10 := by
  simp [childRestraintRequired]

end QuebecLaw.HighwaySafety.StoppingAndParking
