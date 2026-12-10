import QuebecLaw.TrustCompanies.PenaltyEnforcementAndTransition

open QuebecLaw.TrustCompanies.PenaltyEnforcementAndTransition

example : ¬ tribunalPenaltyWithinPerContraventionCap 2000001 := by
  simp [tribunalPenaltyWithinPerContraventionCap]

example : defaultOffenceFineBounds true = (2000, 150000) := rfl

example : repeatOffenceFine 5000 3 = 15000 := rfl

example : ¬ offenceAttributedToParty True True := by
  simp [offenceAttributedToParty]

example : ¬ prosecutionWithinLimitationPeriods True False := by
  simp [prosecutionWithinLimitationPeriods]

example : predecessorReplaced "S-29.01" := rfl
