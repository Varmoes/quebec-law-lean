import QuebecLaw.HighwaySafety.LaneChangesAndPassing

namespace QuebecLaw.HighwaySafety.LaneChangesAndPassing

example : reasonablePassingDistance 50 100 := by simp [reasonablePassingDistance]

example : ¬ reasonablePassingDistance 51 149 := by simp [reasonablePassingDistance]

example : reasonablePassingDistance 51 150 := by simp [reasonablePassingDistance]

example : convoySpacing 69 True True False := by simp [convoySpacing]

example : ¬ convoySpacing 70 True True False := by simp [convoySpacing]

example : ¬ roundaboutMovement True False True := by simp [roundaboutMovement]

end QuebecLaw.HighwaySafety.LaneChangesAndPassing
