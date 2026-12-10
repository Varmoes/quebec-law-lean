import QuebecLaw.WildlifeConservation.ExclusiveRightsLeaseTermination

namespace QuebecLaw.WildlifeConservation.ExclusiveRightsLeaseTermination

example : ¬ postingDutyCommenced 20270331 := by unfold postingDutyCommenced; decide
example : territoryPostingCompliant 20270331 False False False False := by
  intro h
  exact ((by decide : ¬ 20270401 ≤ 20270331) h).elim
example : annualHuntingRent 1 = 22201 := by decide
example : annualFishingRent .french 2 = 7923 := by decide
example : annualFishingRent .english 2 = 15846 := by decide
example : ¬ regionalCompositionException .english True 3 400 :=
  fun h => (by decide : 3 ≠ 2) h.2.2
example : compensationYears 12 = 9 := rfl
example : ¬ legacyOutfitterConstructionException True True 20250401 :=
  fun h => (by decide : ¬ 20250401 < 20250401) h.2.2

end QuebecLaw.WildlifeConservation.ExclusiveRightsLeaseTermination
