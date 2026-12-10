import QuebecLaw.SustainableForestDevelopment.HistoricalForestRoyaltiesLate

namespace QuebecLaw.SustainableForestDevelopment.HistoricalForestRoyaltiesLate

example : qualifiesAsForestManagementSector ⟨True⟩ True 25000 :=
  ⟨trivial, trivial, by decide⟩
example : ¬ scheduleIITreatmentValueAttributed ⟨True⟩ True False True False :=
  fun h => h.2.2.elim id (fun h => h.2)
example : annualYieldTreatmentValueMatches ⟨True⟩ True [⟨200, 100⟩, ⟨60, 90⟩] ⟨100, 80⟩ 216 :=
  ⟨trivial, trivial, rfl⟩
example : otherEligibleActivityValueMatches ⟨True⟩ True [⟨200, 100⟩, ⟨60, 90⟩] ⟨100, 80⟩ 240 :=
  ⟨trivial, trivial, rfl⟩
example : experimentalCreditWithinLimits ⟨True⟩ True 100 150 112 :=
  ⟨trivial, trivial, by decide, by decide, by decide⟩
example : privateForestThirdPartyActivityValueMatches ⟨True⟩ True True 130 20 120 :=
  ⟨trivial, trivial, trivial, rfl⟩
example : ¬ managementUnitReferenceMeansCommonArea ⟨False⟩ 20060331 := fun h => h.1

end QuebecLaw.SustainableForestDevelopment.HistoricalForestRoyaltiesLate
