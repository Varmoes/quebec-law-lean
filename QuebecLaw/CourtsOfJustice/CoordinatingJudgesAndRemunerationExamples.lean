import QuebecLaw.CourtsOfJustice.CoordinatingJudgesAndRemuneration

namespace QuebecLaw.CourtsOfJustice.CoordinatingJudgesAndRemuneration

example : ¬termWithinLimit 4 := by simp [termWithinLimit]
example : ¬mayExerciseCourtJurisdiction True False "C-27" := by
  simp [mayExerciseCourtJurisdiction, designationRestrictedChapters]
example : ¬residenceDecisionMayBeMade True True True True False := by
  simp [residenceDecisionMayBeMade]
example : councilAppealTimely 10 25 := by simp [councilAppealTimely]
example : retainedCompensation true 7 100 80 = 20 := by decide
example : retainedCompensation true 6 100 80 = 0 := by decide
example : retiredJudgeDailyPay true 100 0 = none := by decide
example : retiredJudgeDailyPay true 100 20 = some 5 := by decide

end QuebecLaw.CourtsOfJustice.CoordinatingJudgesAndRemuneration
