import QuebecLaw.ConsumerProtection.AdministrativePenaltyReview

namespace QuebecLaw.ConsumerProtection.AdministrativePenaltyReview

example : penaltyWithinLimitation True False True :=
  Or.inl ⟨trivial, trivial⟩

example : ¬ priorOffenceNoticeBarsPenalty True True True False := fun h => h.2.2.2

example : ¬ claimBearsInterest 30 := by
  unfold claimBearsInterest
  decide

example : claimBearsInterest 31 := by
  unfold claimBearsInterest
  decide

example : section277FineWithinBounds True false true 600000 :=
  ⟨trivial, by decide, by decide⟩

example : section278FineWithinBounds True true false 100000000 5000000 :=
  ⟨trivial, by decide, Or.inl (by decide)⟩

example : section278FineWithinBounds True true false 200000000 10000000 :=
  ⟨trivial, by decide, Or.inr (by decide)⟩

example : ¬ section277FineWithinBounds False true false 150000 := fun h => h.1

example : ¬ offencePresumed True True False True True :=
  fun presumed => presumed.2.2.2 ⟨trivial, trivial⟩

end QuebecLaw.ConsumerProtection.AdministrativePenaltyReview
