import QuebecLaw.HighwaySafety.AxleLoads

namespace QuebecLaw.HighwaySafety.AxleLoads

example : tractorWheelbase26 .fr 6100 := by simp [tractorWheelbase26]
example : ¬ tractorWheelbase26 .en 6100 := by simp [tractorWheelbase26]
example : tractorWheelbase26 .fr 6200 ∧ tractorWheelbase26 .en 6200 := by
  simp [tractorWheelbase26]

example : ¬ raisedAxleGroupRetainsClass True True True True True 60 := by
  simp [raisedAxleGroupRetainsClass]

example : maximumAxleLoad .e1 6200 5900 5000 = 5500 := by decide
example : ¬ narrowTreadCapApplies .e14SelfSteering True True 385 := by
  simp [narrowTreadCapApplies]
example : keepsNormalAxleLoad .fr True True False True := by simp [keepsNormalAxleLoad]
example : ¬ keepsNormalAxleLoad .en True True False True := by
  simp [keepsNormalAxleLoad]

end QuebecLaw.HighwaySafety.AxleLoads
