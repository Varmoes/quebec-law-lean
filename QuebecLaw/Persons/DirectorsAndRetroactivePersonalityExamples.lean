import QuebecLaw.Persons.DirectorsAndRetroactivePersonality

namespace QuebecLaw.Persons

example : article321_directorMandataryDuties True True True := ⟨trivial, trivial, trivial⟩

example : ¬ article322_directorConductRequired True True True True False := fun duty => duty.2.2.2.2

example : ¬ article323_profitableUseProhibited True True True := fun prohibition =>
  prohibition.2.2 trivial

example : ¬ article324_disclosureRequired False True True False False False := fun requirement =>
  (requirement (Or.inr trivial)).2.2

example : article325_abstentionRequirement True True False False := fun _ noNecessity _ =>
  noNecessity trivial

example : ¬ article326_reliefPrerequisites False True False := fun requirements => requirements.2.2

example : ¬ article327_disqualified True False False False False True := by
  rintro (bankrupt | prohibited | ⟨_, noException⟩)
  · exact bankrupt
  · exact prohibited
  · exact noException trivial

example : article327_disqualified True False False True False True := Or.inl trivial

example : article328_annulmentOnSoleGroundBarred True True := ⟨trivial, trivial⟩

example : article329_disqualificationOrderGround True False False True :=
  ⟨trivial, Or.inr (Or.inr trivial)⟩

example : article330_prohibitionWithinLimit 8 8 := Nat.le_refl _

example : ¬ article331_retroactivePersonalityPrerequisites ⟨True, True, True, True, True⟩ False :=
  fun requirements => requirements.2.2.2.2.2

example : ¬ article332_mayContest True False := fun eligibility => eligibility.2

example : article333_personalityEffective 5 6 := by change 5 ≤ 6; decide

example : ¬ article334_bylawDerogationAllowed True False True := fun eligibility => eligibility.2.1

end QuebecLaw.Persons
