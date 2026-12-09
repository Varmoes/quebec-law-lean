import QuebecLaw.ProfessionalCode.HistoricalTechnologistRefresherTraining

namespace QuebecLaw.ProfessionalCode.HistoricalTechnologistRefresherTraining

example : ¬ trainingMayBeImposed False True True False False False False := fun h => h.1
example : trainingMayBeImposed True True False False False True False :=
  ⟨trivial, trivial, Or.inr (Or.inr (Or.inr (Or.inl trivial)))⟩
example : durationWithinCaps True 1000 12 := ⟨trivial, Nat.le_refl 1000, Nat.le_refl 12⟩
example : ¬ priorHearingOpportunityComplies True True True 10 24 :=
  fun h => (by decide : ¬ 10 + 15 ≤ 24) h.2.2.2
example : decisionEffectDateCorrect True 10 40 := ⟨trivial, rfl⟩
example : ¬ boardMayReduceRequirements True True True False := fun h => h.2.2.2

end QuebecLaw.ProfessionalCode.HistoricalTechnologistRefresherTraining
