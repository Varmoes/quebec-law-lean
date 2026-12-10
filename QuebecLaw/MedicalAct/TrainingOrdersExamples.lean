import QuebecLaw.MedicalAct.TrainingOrders

namespace QuebecLaw.MedicalAct.TrainingOrders

example : secondParagraphThresholdYears true = 2 := rfl
example : secondParagraphThresholdYears false = 3 := rfl
example : section55Ground False 0 3 12 False False := by simp [section55Ground]
example : ¬ section55Ground False 0 3 13 False False := by simp [section55Ground]
example : section55Ground False 0 0 11 False False := by simp [section55Ground]
example : ¬ fieldChangeNotice True False := by simp [fieldChangeNotice]

end QuebecLaw.MedicalAct.TrainingOrders
