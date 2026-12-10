import QuebecLaw.TransportAct.Provisions189To235

namespace QuebecLaw.TransportAct.Provisions189To235

example : ¬ ticketBylawEffectiveTiming True 17 18 := by
  simp [ticketBylawEffectiveTiming, Nat.max_def]

example : ¬ municipalityExcludedFromDivision True True := by
  simp [municipalityExcludedFromDivision]

example : commissionDecisionContestTimelyAndEligible False True False 30 := by
  simp [commissionDecisionContestTimelyAndEligible]

example : ¬ listedSectionDailyFineWithinBounds True true 1499 := by
  simp [listedSectionDailyFineWithinBounds]

end QuebecLaw.TransportAct.Provisions189To235
