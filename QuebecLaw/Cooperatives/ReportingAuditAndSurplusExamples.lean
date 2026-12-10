import QuebecLaw.Cooperatives.ReportingAuditAndSurplus

open QuebecLaw.Cooperatives.ReportingAuditAndSurplus

example : memberShareDeemedBelowThreshold False True 91 := by
  simp [memberShareDeemedBelowThreshold]

example : auditReviewSubstitutionAllowed 12 8 True :=
  ⟨trivial, by decide, by decide, by decide⟩

example : mandatoryReserveAllocationCompliant 100 20 100 10 3 7 :=
  fun _ => ⟨by decide, by decide⟩

example : ¬ mandatoryReserveAllocationCompliant 100 20 100 10 2 7 := by
  simp [mandatoryReserveAllocationCompliant]

example : memberBusinessSurplusCap 100 25 100 25 :=
  ⟨by decide, by decide, by decide⟩

example : ¬ memberBusinessSurplusCap 100 25 100 26 := by
  simp [memberBusinessSurplusCap]

example : ¬ futureRebateReserveCreationAllowed True True True := fun h => h.1 trivial
