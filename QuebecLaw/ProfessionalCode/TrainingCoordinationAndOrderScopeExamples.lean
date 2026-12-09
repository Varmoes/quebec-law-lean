import QuebecLaw.ProfessionalCode.TrainingCoordinationAndOrderScope

namespace QuebecLaw.ProfessionalCode.TrainingCoordinationAndOrderScope

example : recommendationResponse 60 True True True := by simp [recommendationResponse]

example : ¬ recommendationResponse 61 True False True := by simp [recommendationResponse]

example : ¬ constitutionByLettersPatent 59 True True True := by simp [constitutionByLettersPatent]

example : constitutionByLettersPatent 60 True True True := by simp [constitutionByLettersPatent]

example : reservedActivityCredentialGate False False True := by simp [reservedActivityCredentialGate]

example : ¬ reservedActivityCredentialGate True False False := by simp [reservedActivityCredentialGate]

example : specialDivisionScope 10 true := by simp [specialDivisionScope]

example : ¬ specialDivisionScope 20 true := by simp [specialDivisionScope]

example : specialDivisionScope 20 false := by simp [specialDivisionScope]

end QuebecLaw.ProfessionalCode.TrainingCoordinationAndOrderScope
