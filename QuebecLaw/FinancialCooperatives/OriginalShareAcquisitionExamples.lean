import QuebecLaw.FinancialCooperatives.OriginalShareAcquisition

open QuebecLaw.FinancialCooperatives.OriginalShareAcquisition

private def verifiedPastVersion : HistoricalApplicability :=
  ⟨True, True, True, True⟩

private def unverifiedVersion : HistoricalApplicability :=
  ⟨True, True, True, False⟩

example : inThirtyToFiftyPercentBand 3000 := ⟨by decide, by decide⟩

example : inThirtyToFiftyPercentBand 5000 := ⟨by decide, by decide⟩

example : ¬ inThirtyToFiftyPercentBand 5001 := by
  simp [inThirtyToFiftyPercentBand]

example : ¬ trustOrInsuranceShareAcquisition unverifiedVersion True True .direct :=
  fun h => h.1.2.2.2

example : trustOrInsuranceShareAcquisition verifiedPastVersion True True .direct :=
  ⟨⟨trivial, trivial, trivial, trivial⟩, trivial, trivial, Or.inl rfl⟩

example : ¬ temporaryShareAcquisition verifiedPastVersion True True True False .direct 10000 :=
  fun h => h.2.2.2.2.1

example : originalControlConditionDisapplied verifiedPastVersion False True False False :=
  ⟨⟨trivial, trivial, trivial, trivial⟩, Or.inr (Or.inl trivial)⟩
