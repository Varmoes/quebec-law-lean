import QuebecLaw.LandUsePlanning.Provisions541To585

namespace QuebecLaw.LandUsePlanning.Provisions541To585

example : demolitionReviewApplicationAvailable True 30 := ⟨trivial, by decide⟩
example : ordinaryDemolitionFineBounds.1 = 10000 := rfl
example : agriculturalCommitteeHasQuorum 4 7 := by unfold agriculturalCommitteeHasQuorum; decide
example : ¬ agriculturalCommitteeHasQuorum 3 6 := by unfold agriculturalCommitteeHasQuorum; decide
example : responsibleBodyOpinionTimely True 120 := ⟨trivial, by decide⟩
example : stateInterventionDeemedConforming False True False := Or.inr (Or.inl trivial)
example : specialPlanningOrderCommencementDay 4 (some 7) = 7 := rfl

end QuebecLaw.LandUsePlanning.Provisions541To585
