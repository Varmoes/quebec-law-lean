import QuebecLaw.TaxAdministration.InternationalExemptionSchedules

namespace QuebecLaw.TaxAdministration.InternationalExemptionSchedules

example : earlierAgreement ⟨True⟩ .unesco True :=
  ⟨True.intro, rfl, True.intro⟩

example : ¬ laterAgreement ⟨True⟩ .oif True False := by
  intro h
  exact h.2

example : multilateralFundFunction ⟨True⟩ true false true true .outsideSchedule :=
  ⟨True.intro, rfl⟩

example : cospasSarsatFunction ⟨True⟩ true true .senior :=
  ⟨True.intro, rfl⟩

example : oifFunction ⟨True⟩ false false false true true .other :=
  ⟨True.intro, rfl⟩

example : ¬ ifddFunction ⟨False⟩ true false false .senior := by
  intro h
  exact h.1

end QuebecLaw.TaxAdministration.InternationalExemptionSchedules
