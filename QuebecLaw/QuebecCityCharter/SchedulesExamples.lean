import QuebecLaw.QuebecCityCharter.Schedules

namespace QuebecLaw.QuebecCityCharter.Schedules

example : withinCityTerritory ⟨True⟩ True none := ⟨trivial, trivial, rfl⟩

example : ¬ withinCityTerritory ⟨True⟩ True (some .wendakeReserve) :=
  fun h => by cases h.2.2

example : boroughCouncillorAllocation ⟨True⟩ .one 5 := ⟨trivial, rfl⟩
example : boroughCouncillorAllocation ⟨True⟩ .three 4 := ⟨trivial, rfl⟩
example : boroughCouncillorAllocation ⟨True⟩ .six 3 := ⟨trivial, rfl⟩
example : ¬ boroughCouncillorAllocation ⟨False⟩ .six 3 := fun h => h.1

example : chairDesignationRequirements ⟨True⟩ True True True False :=
  ⟨trivial, trivial, trivial, trivial, id⟩

example : ¬ mayorHasCastingVote ⟨True⟩ True False := fun h => h.2.2

example : viceChairReplacesChair ⟨True⟩ True False True := ⟨trivial, trivial, Or.inr trivial⟩
example : viceChairHasSamePrivilegesAndDuties ⟨True⟩ True := ⟨trivial, trivial⟩

example : clerkPresidesUntilSelection ⟨True⟩ True True False :=
  ⟨⟨trivial, trivial, trivial⟩, id⟩

example : originalPredecessorScheduleRepealed True := trivial

example : updatedPredecessorSectionRepealed True 176 :=
  ⟨trivial, Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr rfl)))))⟩

end QuebecLaw.QuebecCityCharter.Schedules
