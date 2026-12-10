import QuebecLaw.EnvironmentQuality.HistoricalWaterworksTransitions

open QuebecLaw.EnvironmentQuality.HistoricalWaterworksTransitions

example : ¬ historicalRule False True := fun h => h.1

example : ¬ municipalRetentionCompliant 9 False True := by simp [municipalRetentionCompliant]

example : administrativePenaltyDollars .materialAndWaterStandardsFailure .other = 3500 := rfl

example : ¬ fineWithinRange .recordsRetention .naturalPerson 1999 := by
  simp [fineWithinRange, fineRange]

example : custodialComponentPermitted .closingOrFalseInformation .naturalPerson 18 :=
  ⟨rfl, rfl, by decide, by decide⟩

example : ¬ correspondingPenalGround .residual False False False False False True True :=
  fun h => h.2 trivial

example : reportDueDate 1 = 20220615 := rfl

example : ¬ historicalReportCompliant False 1 20220615 15 := fun h => h.1
