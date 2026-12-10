import QuebecLaw.ProvincialElections.ElectionOfficerRemuneration

namespace QuebecLaw.ProvincialElections.ElectionOfficerRemuneration

example : returningOfficerBaseRate True True 4500 4500 := ⟨trivial, trivial, rfl⟩

example : ¬ trainingRemuneration True True True False := fun h => h.2.2.2

example : ¬ reimbursableTravel True True True True True .meal := fun h => h.2.2.2.2

example : permittedTariffIncrease True True True 2000000 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ permittedTariffIncrease True True True 2000001 :=
  fun h => (by decide : ¬ 2000001 ≤ 2000000) h.2.2.2

end QuebecLaw.ProvincialElections.ElectionOfficerRemuneration
