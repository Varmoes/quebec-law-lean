import QuebecLaw.Watercourses.Provisions065To128

namespace QuebecLaw.Watercourses.Provisions065To128

example : hydraulicCharge2026CentsPerThousandKWh = 409 := rfl
example : ¬ hydraulicChargeExemptionApplies True False False True False := fun h => h.2.1 trivial
example : section83_5FineWithinRange True .other 3000000 :=
  ⟨trivial, by decide, by decide⟩
example : repeatFineBoundMatches 3 1000 3000 := ⟨by decide, rfl⟩
example : penalProceedingTimely False True True := Or.inr ⟨trivial, trivial⟩
example : noticeInterestAccrues False 31 := ⟨id, by decide⟩
example : ¬ regulatoryFineMaximumPermitted True .naturalPerson 500001 :=
  fun h => (by decide : ¬ 500001 ≤ 500000) h.2

end QuebecLaw.Watercourses.Provisions065To128
