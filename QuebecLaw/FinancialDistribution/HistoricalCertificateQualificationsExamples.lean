import QuebecLaw.FinancialDistribution.HistoricalCertificateQualifications

open QuebecLaw.FinancialDistribution.HistoricalCertificateQualifications

example : ¬ personalLinesScopeAllowed (.residentialBuilding 7) := by
  simp [personalLinesScopeAllowed]

example : personalLinesAdjustmentAllowed (.residentialBuilding 6) .personalLinesClaimsAdjuster :=
  ⟨by simp [personalLinesScopeAllowed], rfl⟩

example : olderPlanningExamExempt .french True True False True False :=
  ⟨trivial, trivial, Or.inr (Or.inl trivial)⟩

example : ¬ olderPlanningExamExempt .english True True False True False := fun h => h.2.2.1

example : damageAndClaimsMinimumQualifications False False False True 30 :=
  Or.inr (Or.inr (Or.inr ⟨trivial, by decide⟩))

example : examValidityRule .personsOrGroup 1 .firstPass := rfl

example : ¬ examPasses 5999 := by simp [examPasses]
