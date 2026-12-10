import QuebecLaw.SupplementalPensions.Provisions116To230
namespace QuebecLaw.SupplementalPensions.Provisions116To230

example : ordinaryTransferAgeGateway ⟨True⟩ 55 65 := ⟨True.intro, by decide⟩

example : ¬ ordinaryTransferAgeGateway ⟨True⟩ 56 65 := by
  intro h
  exact (by decide : ¬ 56 + 10 ≤ 65) h.2

example : specialImprovementPayment ⟨True⟩ (89/100) 100 20 120 5 6 :=
  ⟨True.intro, by decide, by decide, rfl⟩

example : oppositionThreshold ⟨True⟩ 100 30 :=
  ⟨True.intro, by decide, by decide, by decide⟩

example : ¬ oppositionThreshold ⟨True⟩ 0 0 := by
  intro h
  exact (by decide : ¬ 0 > 0) h.2.1

example : ¬ assetSmoothingMaximum ⟨False⟩ 4 := by
  intro h
  exact h.1

end QuebecLaw.SupplementalPensions.Provisions116To230
