import QuebecLaw.TeachersPension.Schedules

namespace QuebecLaw.TeachersPension.Schedules

example : selectedInstitutionCoverage True False False True False False False :=
  ⟨trivial, Or.inr (Or.inr (Or.inl trivial))⟩

example : selectedOrganizationListed True False False True :=
  ⟨trivial, Or.inr (Or.inr trivial)⟩

example : ¬ consolidationRepeals True True True .section31SpecifiedPart :=
  fun h => (by decide : PredecessorUnit.section31SpecifiedPart ≠ .otherUnit) h.2.2.2

end QuebecLaw.TeachersPension.Schedules
