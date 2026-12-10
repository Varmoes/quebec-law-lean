import QuebecLaw.SustainableForestDevelopment.HistoricalForestRoyaltiesSchedules

namespace QuebecLaw.SustainableForestDevelopment.HistoricalForestRoyaltiesSchedules

example : ¬ scheduleIHistoricalTariffZoneApplies False True True :=
  fun facts => facts.1

example : scheduleIHistoricalZoneCount True 187 :=
  ⟨True.intro, rfl⟩

example : HistoricalForestGroup.mixedSoftwoodBirch ∈
    scheduleIIListedForestGroups .spreadingCommercialThinning := by
  simp [scheduleIIListedForestGroups]

example : HistoricalForestGroup.whiteCedar ∉ scheduleIIListedForestGroups .commercialThinning :=
  by decide

example : scheduleIIHistoricalTreatmentCreditAvailable .improvementCutting .whiteCedar
    True True True True False True True :=
  ⟨True.intro, True.intro, by simp [scheduleIIListedForestGroups], True.intro, True.intro,
    Or.inr ⟨True.intro, True.intro⟩⟩

example : ¬ scheduleIIHistoricalTreatmentCreditAvailable .improvementCutting .whiteCedar
    True True True True False True False := by
  rintro ⟨_, _, _, _, _, h | ⟨_, h⟩⟩ <;> exact h

end QuebecLaw.SustainableForestDevelopment.HistoricalForestRoyaltiesSchedules
