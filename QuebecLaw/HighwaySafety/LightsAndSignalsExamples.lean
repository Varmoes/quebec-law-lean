import QuebecLaw.HighwaySafety.LightsAndSignals

namespace QuebecLaw.HighwaySafety.LightsAndSignals

example : whiteHeadlightPerformance 10 true false True := by
  simp [whiteHeadlightPerformance]

example : ¬ whiteHeadlightPerformance 89 false true True := by
  simp [whiteHeadlightPerformance]

example : trailerIndependentBrakeRequired 1300 4000 False := by
  simp [trailerIndependentBrakeRequired]

example : ¬ trailerIndependentBrakeRequired 1000 2000 False := by
  simp [trailerIndependentBrakeRequired]

example : trailerIndependentBrakeRequired 1001 2000 False := by
  simp [trailerIndependentBrakeRequired]

end QuebecLaw.HighwaySafety.LightsAndSignals
