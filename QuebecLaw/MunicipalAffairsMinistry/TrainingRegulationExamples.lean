import QuebecLaw.MunicipalAffairsMinistry.TrainingRegulation

open QuebecLaw.MunicipalAffairsMinistry.TrainingRegulation

example : initialTermTrainingSatisfied True 9 := by
  simp [initialTermTrainingSatisfied, ordinaryDeadlineMonths]
example : ¬ subsequentTermTrainingSatisfied True True 9 9 59 := by
  simp [subsequentTermTrainingSatisfied, ordinaryDeadlineMonths]
example : ¬ extensionAuthorized True 7 := by simp [extensionAuthorized]
example : ¬ electiveTrainingEligible True False True := by simp [electiveTrainingEligible]
example : scheduleOneDurationSatisfied 90 120 120 120 := by simp [scheduleOneDurationSatisfied]
example : ¬ scheduleOneDurationSatisfied 89 121 120 120 := by simp [scheduleOneDurationSatisfied]
example : scheduleTwoDurationSatisfied 60 60 := by simp [scheduleTwoDurationSatisfied]
