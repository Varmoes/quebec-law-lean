import QuebecLaw.HealthSystemGovernance.Provisions1391To1666

namespace QuebecLaw.HealthSystemGovernance.Provisions1391To1666

private def applies : Context := ⟨fun _ => True⟩
private def inapplicable : Context := ⟨fun _ => False⟩

example : ministryEmployeesTransferredAtAgreedDate applies True True True 20240930 := by
  simp [ministryEmployeesTransferredAtAgreedDate, applies]

example : ¬ ministryEmployeesTransferredAtAgreedDate applies True True True 20241001 := by
  simp [ministryEmployeesTransferredAtAgreedDate, applies]

example : interimQuarterlyFinancialReportDeadline applies True True 10 40 := by
  simp [interimQuarterlyFinancialReportDeadline, applies]

example : ¬ interimQuarterlyFinancialReportDeadline applies True True 10 41 := by
  simp [interimQuarterlyFinancialReportDeadline, applies]

example : ¬ permitBecomesInterimEstablishmentDeed applies True True False := by
  simp [permitBecomesInterimEstablishmentDeed, applies]

example : ¬ interimInsuredServicesInformationDisclosure applies True True False := by
  simp [interimInsuredServicesInformationDisclosure, applies]

example : ¬ transitionalGovernmentRegulationPower applies True 20270930 := by
  simp [transitionalGovernmentRegulationPower, applies]

example : transitionalGovernmentRegulationPower applies True 20270929 := by
  simp [transitionalGovernmentRegulationPower, applies]

example : ¬ transitionalGovernmentRegulationPower inapplicable True 20270929 := by
  simp [transitionalGovernmentRegulationPower, inapplicable]

end QuebecLaw.HealthSystemGovernance.Provisions1391To1666
