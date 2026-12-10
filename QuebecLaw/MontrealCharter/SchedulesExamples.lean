import QuebecLaw.MontrealCharter.Schedules

namespace QuebecLaw.MontrealCharter.Schedules

example : withinCityTerritory ⟨True⟩ True none := ⟨trivial, trivial, rfl⟩

example : ¬ withinCityTerritory ⟨True⟩ True (some .westmount) := by
  intro h
  cases h.2.2

example : withinFormerCityBorough ⟨True⟩ .anjou (· = .anjou) := ⟨trivial, rfl⟩

example : selectedBoroughSeats ⟨True⟩ .montrealNord 3 := ⟨trivial, rfl⟩

example : cityMayEntrustAdministration ⟨True⟩ True False True False :=
  ⟨trivial, trivial, Or.inr trivial, id⟩

example : ¬ cityMayEntrustAdministration ⟨True⟩ True True True True :=
  fun h => h.2.2.2 trivial

example : cityMayNegotiateOrEnterCommunityAgreement ⟨True⟩ True True :=
  ⟨trivial, trivial, trivial⟩

example : cityMayJoinCommunityGroup ⟨True⟩ True := ⟨trivial, trivial⟩

example : selectedSiteListed ⟨True⟩ .municipalGolf := trivial

example : ¬ withinDesignatedDowntown ⟨False⟩ True := fun h => h.1

example : originalPredecessorScheduleRepealed True := trivial

example : updatedPredecessorSectionRepealed True 201 :=
  ⟨trivial, Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by decide)))))⟩

end QuebecLaw.MontrealCharter.Schedules
