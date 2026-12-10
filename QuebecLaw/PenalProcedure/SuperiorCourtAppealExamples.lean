import QuebecLaw.PenalProcedure.SuperiorCourtAppeal

namespace QuebecLaw.PenalProcedure.SuperiorCourtAppeal

example : firstAppealTiming 30 False False False := by simp [firstAppealTiming]

example : ¬ firstAppealTiming 31 False False False := by simp [firstAppealTiming]

example : firstAppealTiming 31 True True True := by simp [firstAppealTiming]

example : ¬ automaticStay True True := by simp [automaticStay]

example : automaticStay True False := by simp [automaticStay]

example : courtOfAppealPanel 3 False := by simp [courtOfAppealPanel]

example : ¬ courtOfAppealPanel 4 False := by simp [courtOfAppealPanel]

example : courtOfAppealPanel 5 True := by simp [courtOfAppealPanel]

end QuebecLaw.PenalProcedure.SuperiorCourtAppeal
