import QuebecLaw.ProvincialElections.RecountCosts

namespace QuebecLaw.ProvincialElections.RecountCosts

example : noCostsAgainstPetitioner True True 2 2000 := ⟨trivial, trivial, by decide⟩

example : ¬ petitionerBearsLeadingCandidateCosts True True True 2 2000 :=
  fun h => h.2.2 ⟨trivial, trivial, by decide⟩

example : petitionerBearsLeadingCandidateCosts True True True 3 2000 :=
  ⟨trivial, trivial, fun exception => (by decide : ¬ 1000 * 3 ≤ 2000) exception.2.2⟩

example : settlementFee True True .candidate 75 := ⟨trivial, trivial, rfl⟩

example : uncontestedMeritsFee True True .respondent false 50 := ⟨trivial, trivial, rfl⟩

example : attendanceFee True True .returningOfficer 3 150 := ⟨trivial, trivial, rfl⟩

example : ¬ preTrialConferenceFee True True False 30 := fun h => h.2.2.1

end QuebecLaw.ProvincialElections.RecountCosts
