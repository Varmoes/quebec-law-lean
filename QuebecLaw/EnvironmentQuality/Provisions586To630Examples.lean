import QuebecLaw.EnvironmentQuality.Provisions586To630

open QuebecLaw.EnvironmentQuality.Provisions586To630

example : additionalPenalPrescriptionScope False False True False False := by
  unfold additionalPenalPrescriptionScope
  decide

example : ¬ municipalityMayProsecute True True False := by
  unfold municipalityMayProsecute
  decide

example : ¬ municipalCourtCostPortionBelongsToMunicipality True False True False := by
  unfold municipalCourtCostPortionBelongsToMunicipality
  decide

example : ¬ territorialExemptionEffective True True True False := by
  unfold territorialExemptionEffective
  decide

example : provincialRegulationPriority True False False ∧
    ¬ provincialRegulationPriority True True False := by
  unfold provincialRegulationPriority
  decide

example : ¬ environmentalRecordAccessRight True True False True := by
  unfold environmentalRecordAccessRight
  decide

example : ¬ waterUsePublicationComplies True True True False True := by
  unfold waterUsePublicationComplies
  decide

example : registerWaterImpactEntryRequired True True := by
  unfold registerWaterImpactEntryRequired
  decide
