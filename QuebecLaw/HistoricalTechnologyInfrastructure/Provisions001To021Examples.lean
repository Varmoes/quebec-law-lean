import QuebecLaw.HistoricalTechnologyInfrastructure.Provisions001To021

namespace QuebecLaw.HistoricalTechnologyInfrastructure.Provisions001To021

example : chiefExecutiveAppointmentComplies ⟨True⟩ True 5 := by
  simp [chiefExecutiveAppointmentComplies]

example : ¬ chiefExecutiveAppointmentComplies ⟨True⟩ True 6 := by
  simp [chiefExecutiveAppointmentComplies]

example : ¬ vicePresidentAppointmentComplies ⟨True⟩ True False True 4 := by
  simp [vicePresidentAppointmentComplies]

example : ¬ bindingDocumentSignaturePrerequisiteMet ⟨False⟩ True True := by
  simp [bindingDocumentSignaturePrerequisiteMet]

example : auditCommitteeMeetingMinimumMet ⟨True⟩ 2 := by
  simp [auditCommitteeMeetingMinimumMet]

end QuebecLaw.HistoricalTechnologyInfrastructure.Provisions001To021
