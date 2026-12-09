import QuebecLaw.ProfessionalCode.DentalLaboratoryDirection

namespace QuebecLaw.ProfessionalCode.DentalLaboratoryDirection

example : ¬ laboratoryOperationGate True False False := by simp [laboratoryOperationGate]

example : laboratoryOperationGate True True False := by simp [laboratoryOperationGate]

example : ¬ laboratoryIssuanceDuty True True False := by simp [laboratoryIssuanceDuty]

example : chapterException True True False False False False True True := by
  simp [chapterException]

example : ¬ chapterException False True False False False False True True := by
  simp [chapterException]

end QuebecLaw.ProfessionalCode.DentalLaboratoryDirection
