import QuebecLaw.FinancialDistribution.AccountingAndRecordsRetention

open QuebecLaw.FinancialDistribution.AccountingAndRecordsRetention

example : ¬ registryMaintenanceComplies True True True False := by
  simp [registryMaintenanceComplies]

example : ¬ separateAccountEntryComplies True True True True True False := by
  simp [separateAccountEntryComplies]

example : separateAccountEntryComplies True True True True False False := by
  simp [separateAccountEntryComplies]

example : latestClientRecordEvent 4 6 5 = 6 := rfl

example : ¬ recordDestructionAllowed True True False := by
  simp [recordDestructionAllowed]

example : ¬ destructionMustPreserveConfidentiality True False := by
  simp [destructionMustPreserveConfidentiality]
