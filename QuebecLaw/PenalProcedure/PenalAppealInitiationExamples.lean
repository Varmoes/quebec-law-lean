import QuebecLaw.PenalProcedure.PenalAppealInitiation

namespace QuebecLaw.PenalProcedure.PenalAppealInitiation

example : ¬ workingDay True True := by simp [workingDay]

example : ¬ appealAsOfRightTimely True True 11 := by simp [appealAsOfRightTimely]

example : ¬ copyCountComplies True False False 3 := by simp [copyCountComplies]

example : ¬ transcriptAttestationTimely True True True 16 := by
  simp [transcriptAttestationTimely]

example : ¬ briefServiceComplies True True True True True 4 := by
  simp [briefServiceComplies]

end QuebecLaw.PenalProcedure.PenalAppealInitiation
