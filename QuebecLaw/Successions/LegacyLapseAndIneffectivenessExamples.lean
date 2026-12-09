import QuebecLaw.Successions.LegacyLapseAndIneffectiveness

namespace QuebecLaw.Successions

example : ¬ article748_creditorLegacyPresumedCompensation := id

example : ¬ article749_ordinaryTestateRepresentation True True False True :=
  fun representation => representation.2.2.2 trivial

example : article749_particularTitleRepresentationAuthorized True := trivial

example : ¬ article750_legacyLapses True True False False True False := by
  rintro (⟨_, unavailable⟩ | refused | unworthy | ⟨_, personal⟩)
  · exact unavailable trivial
  · exact refused
  · exact unworthy
  · exact personal

example : article751_legacyLapsesForLoss True False True := ⟨trivial, Or.inr trivial⟩

example : article751_insuranceIndemnitySubstitutes .atOpeningOfLegacy True True :=
  ⟨trivial, trivial⟩

example : ¬ article752_chargeLegacyLapses True True True := fun lapse => lapse.2.2 trivial

example : article753_remunerativeLegacyLapses .tutorToMinorChild True False := ⟨trivial, id⟩

example : article754_proportionalRemuneration 600 2 6 200 := ⟨by decide, rfl⟩

example : article755_particularLegacyAccretes True True True := ⟨trivial, trivial, trivial⟩

example : article756_jointLegacyPresumption True False True .other :=
  ⟨trivial, Or.inr trivial⟩

example : ¬ article756_jointLegacyPresumption True True False .other :=
  fun joint => joint.2.elim And.right id

example : article757_conditionDeemedUnwritten False False True := Or.inr (Or.inr trivial)

example : article758_clauseDeemedUnwritten True .disinheritanceAsPenalClause := trivial

example : article759_legacyWithoutEffect .notarysFirstDegreeRelative := trivial

example : ¬ article759_legacyWithoutEffect .other := id

end QuebecLaw.Successions
