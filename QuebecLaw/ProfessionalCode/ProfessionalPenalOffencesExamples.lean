import QuebecLaw.ProfessionalCode.ProfessionalPenalOffences

namespace QuebecLaw.ProfessionalCode.ProfessionalPenalOffences

example : fineBounds true false = (2500, 62500) := by decide

example : fineBounds false true = (10000, 250000) := by decide

example : reservedDesignationOffence False False False False False True := by
  simp [reservedDesignationOffence]

example : ¬ listedDesignationInducementOffence True False False True False := by
  simp [listedDesignationInducementOffence]

example : reprisalPresumed False False False True False False := by
  simp [reprisalPresumed]

end QuebecLaw.ProfessionalCode.ProfessionalPenalOffences
