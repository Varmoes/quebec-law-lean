import QuebecLaw.ProvincialElections.Schedules

namespace QuebecLaw.ProvincialElections.Schedules

private def verified : Applicability := ⟨True⟩

example : magdalenReferenceLines = (2830, 2880, 3660, 3740) := by decide

example : scheduleIIslandIncluded verified (some .brion) False :=
  ⟨trivial, Or.inl rfl⟩

example : scheduleIIslandIncluded verified none True :=
  ⟨trivial, Or.inr trivial⟩

example : 529 ∈ scheduleIISections := by decide

example : scheduleIIOath verified True True True True True :=
  ⟨trivial, trivial, trivial, trivial, trivial, trivial⟩

example : (ballotFormFeatures .standard).numberedStubAndCounterfoil = true := rfl

example : (ballotFormFeatures .outsideQuebec).numberedStubAndCounterfoil = false := rfl

example : ¬ ballotMatchesModeledForm verified .outsideDivision (ballotFormFeatures .outsideQuebec) :=
  fun h => (by decide : ballotFormFeatures .outsideQuebec ≠ ballotFormFeatures .outsideDivision) h.2

example : ¬ marchConsolidationRepeals verified True True .section574SecondParagraph :=
  fun h => (by decide : MarchPredecessorUnit.section574SecondParagraph ≠ .otherUnit) h.2.2.2

example : ¬ septemberUpdateRepeals verified True False :=
  fun h => h.2.2

end QuebecLaw.ProvincialElections.Schedules
