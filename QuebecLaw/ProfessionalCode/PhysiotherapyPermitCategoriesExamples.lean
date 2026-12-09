import QuebecLaw.ProfessionalCode.PhysiotherapyPermitCategories

namespace QuebecLaw.ProfessionalCode.PhysiotherapyPermitCategories

example : ¬ categoriesCompatible True True := by simp [categoriesCompatible]

example : ¬ assignedTreatmentAuthorized True True True True True False True True := by
  simp [assignedTreatmentAuthorized]

end QuebecLaw.ProfessionalCode.PhysiotherapyPermitCategories
