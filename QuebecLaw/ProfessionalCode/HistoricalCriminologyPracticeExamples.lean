import QuebecLaw.ProfessionalCode.HistoricalCriminologyPractice

namespace QuebecLaw.ProfessionalCode.HistoricalCriminologyPractice

example : ¬historicalRegulationApplies True 20161001 := by simp [historicalRegulationApplies]
example : ¬supervisedStudentActivityPermitted True True True True True .restraintDecision := by
  simp [supervisedStudentActivityPermitted, studentActivityInScope]
example : supervisedStudentActivityPermitted True True True True True .youthProtectionAssessment :=
  by simp [supervisedStudentActivityPermitted, studentActivityInScope]
example : ¬perActivityTrainingMet True 359 := by simp [perActivityTrainingMet]
example : recognitionApplicationTimely False 100 40 := by simp [recognitionApplicationTimely]
example : ¬recognitionApplicationTimely False 100 101 := by simp [recognitionApplicationTimely]
example : initialDefaultRemedyTimely 10 100 := by simp [initialDefaultRemedyTimely, withinDays]
example : ¬finalDefaultRemedyTimely 10 26 := by simp [finalDefaultRemedyTimely, withinDays]
example : ¬activityMustCease True True True := by simp [activityMustCease]

end QuebecLaw.ProfessionalCode.HistoricalCriminologyPractice
