import QuebecLaw.PublicEducation.LocalNeedsFinancing2022

namespace QuebecLaw.PublicEducation.LocalNeedsFinancing2022

open Std.Internal (mkRat)

example : appliesToLocalNeeds True 2022 := by
  simp [appliesToLocalNeeds]

example : ¬ appliesToLocalNeeds True 2023 := by
  simp [appliesToLocalNeeds]

example : financingRates (mkRat 99999 100) = (26129400, 113299) := by
  decide

example : financingRates 1000 = (26129400, 87101) := by
  decide

example : partTimeAttendance 450 900 = some (mkRat 1 2) := by
  decide

example : partTimeAttendance 450 0 = none := by
  decide

example : populationDecline 1000 1010 = 0 := by
  decide

example : populationDecline 1000 900 = 90 := by
  decide

example : adjustedCount 900 90 80 30 = mkRat 9974 10 := by
  decide

example : ¬ useMinisterialEnrolmentEstimates True False := by
  simp [useMinisterialEnrolmentEstimates]

end QuebecLaw.PublicEducation.LocalNeedsFinancing2022
