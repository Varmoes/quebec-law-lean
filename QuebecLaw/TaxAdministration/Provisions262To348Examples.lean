import QuebecLaw.TaxAdministration.Provisions262To348

namespace QuebecLaw.TaxAdministration.Provisions262To348

example : section342PenaltyTier True true true 100000 := by
  unfold section342PenaltyTier
  decide

example : section342PenaltyTier True false true 50000 := by
  unfold section342PenaltyTier
  decide

example : planningPenaltyCap True 120001 5000 120001 := by
  unfold planningPenaltyCap
  decide

example : planningPenaltyCap True 500000 5000 210000 := by
  unfold planningPenaltyCap
  decide

example : dailyReturnFilingFineFloor True 5 500 := by
  unfold dailyReturnFilingFineFloor
  decide

example : ¬ dailyReturnFilingFineFloor False 5 500 := by
  unfold dailyReturnFilingFineFloor
  decide

example : ¬ taxRecordDefaultConfidentiality True True False False True := by
  unfold taxRecordDefaultConfidentiality
  decide

example : taxRecordDefaultConfidentiality True True False False False := by
  unfold taxRecordDefaultConfidentiality
  decide

example : utilizationPlanTablingDeadline True True True 30 := by
  unfold utilizationPlanTablingDeadline
  decide

example : ¬ utilizationPlanTablingDeadline True True True 31 := by
  unfold utilizationPlanTablingDeadline
  decide

end QuebecLaw.TaxAdministration.Provisions262To348
