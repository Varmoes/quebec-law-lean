import QuebecLaw.Cooperatives.FormationAndCapacity

open QuebecLaw.Cooperatives.FormationAndCapacity

example : ¬ constitutionObjectEligible True False True False False :=
  fun h => h.2 (Or.inr (Or.inl trivial))

example : ¬ constitutionApplicationEligible 4 True True True True := by
  simp [constitutionApplicationEligible]

example : minorMayBeFounder True := trivial

example : ¬ minorFounderFullAgeDeemed 13 True := by
  simp [minorFounderFullAgeDeemed]

example : organizationMeetingCallValid False True 2 :=
  Or.inr ⟨trivial, by decide⟩

example : ¬ additionalFounder True True := fun h => h.2 trivial

example : securitiesPaymentPermitted True True 100 10 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ financialAssistanceAuthorized True False False True False 13 := by
  simp [financialAssistanceAuthorized]

example : thirdPartyPresumptionsUnavailable False True := Or.inr trivial
