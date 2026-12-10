import QuebecLaw.HealthInformation.OversightInvestigationsAndReview

namespace QuebecLaw.HealthInformation.OversightInvestigationsAndReview

example : ¬ oversightOrderChallengeComplies True True True True True 30 11 := by
  simp [oversightOrderChallengeComplies]

example : ¬ contestationStaysExecution False True True := by simp [contestationStaysExecution]

example : ¬ bodyHasRectificationBurden True True False := by simp [bodyHasRectificationBurden]

example : memberMayExercisePowerAlone True 146 := by simp [memberMayExercisePowerAlone]

end QuebecLaw.HealthInformation.OversightInvestigationsAndReview
