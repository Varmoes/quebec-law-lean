import QuebecLaw.InuitNaskapiHealthServices.ConstructionRegulation

namespace QuebecLaw.InuitNaskapiHealthServices.ConstructionRegulation

example : coversProject True True False True False := by simp [coversProject]

example : ¬ coversProject True True True False True := by simp [coversProject]

example : ¬ section260SubmissionSatisfied False True := by simp [section260SubmissionSatisfied]

example : ¬ ministerialProcedureSatisfied True True False := by
  simp [ministerialProcedureSatisfied]

example : ¬ agencyProcedureSatisfied True False True False := by
  simp [agencyProcedureSatisfied]

end QuebecLaw.InuitNaskapiHealthServices.ConstructionRegulation
