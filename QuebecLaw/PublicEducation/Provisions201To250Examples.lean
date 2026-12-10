import QuebecLaw.PublicEducation.Provisions201To250

namespace QuebecLaw.PublicEducation.Provisions201To250

example : vicePrincipalAppointmentPermitted ⟨True⟩ False False True True := by
  simp [vicePrincipalAppointmentPermitted]

example : ¬ vicePrincipalAppointmentPermitted ⟨True⟩ True False True True := by
  simp [vicePrincipalAppointmentPermitted]

example : ¬ centreConductRulesImplementationDutyApplies ⟨True⟩ True False := by
  simp [centreConductRulesImplementationDutyApplies]

example : ¬ principalConflictLeadsToForfeiture ⟨True⟩ True True True := by
  simp [principalConflictLeadsToForfeiture]

example : frenchLanguageCentreBoardSizeComplies ⟨True⟩ True 5 5 5 := by
  simp [frenchLanguageCentreBoardSizeComplies]

end QuebecLaw.PublicEducation.Provisions201To250
