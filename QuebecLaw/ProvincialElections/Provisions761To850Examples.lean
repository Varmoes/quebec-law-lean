import QuebecLaw.ProvincialElections.Provisions761To850

namespace QuebecLaw.ProvincialElections.Provisions761To850

example : chiefAppointmentApproval True True 60 90 := by
  simp [chiefAppointmentApproval]

example : ¬ chiefAppointmentApproval True True 59 90 := by
  simp [chiefAppointmentApproval]

example : ¬ interimChiefDesignation True True 7 := by
  simp [interimChiefDesignation]

example : ¬ judicialInspectionComplianceOrder True True True 4 := by
  simp [judicialInspectionComplianceOrder]

example : ¬ advisoryCommitteeQuorum False 8 9 := by
  simp [advisoryCommitteeQuorum]

example : ¬ inApplicableEdition False (annualActivityReportDeadline 9 30) := by
  simp [inApplicableEdition]

end QuebecLaw.ProvincialElections.Provisions761To850
