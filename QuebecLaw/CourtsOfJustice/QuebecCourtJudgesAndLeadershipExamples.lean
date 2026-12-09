import QuebecLaw.CourtsOfJustice.QuebecCourtJudgesAndLeadership

namespace QuebecLaw.CourtsOfJustice.QuebecCourtJudgesAndLeadership

example : courtCompositionComplies True 333 3 := by simp [courtCompositionComplies]

example : ¬ practiceRequirementMet True 9 := by simp [practiceRequirementMet]

example : ¬ judgeMayContinueAtRetirementAge False True 70 := by
  simp [judgeMayContinueAtRetirementAge]

example : seniorAssociateSubstitutes True False := by simp [seniorAssociateSubstitutes]

end QuebecLaw.CourtsOfJustice.QuebecCourtJudgesAndLeadership
