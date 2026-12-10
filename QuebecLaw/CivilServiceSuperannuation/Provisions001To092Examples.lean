import QuebecLaw.CivilServiceSuperannuation.Provisions001To092

namespace QuebecLaw.CivilServiceSuperannuation.Provisions001To092

open Std.Internal (Rat)

private def applicable : Context := ⟨fun _ => True⟩
private def unverified : Context := ⟨fun _ => False⟩

example : divisionOneOrdinaryPensionEligibility applicable 55 32 False :=
  ⟨trivial, Or.inr (Or.inr (Or.inr (Or.inl ⟨by decide, by decide⟩)))⟩

example : ¬ divisionOneAppointmentCutoff applicable 19420401 True := by
  simp [divisionOneAppointmentCutoff, applicable]

example : ¬ divisionTwoScheduleOneHistoricEntry applicable 19730701 True := by
  simp [divisionTwoScheduleOneHistoricEntry, applicable]

example : firstIndexationProration applicable 365 100 365 100 :=
  ⟨trivial, by decide, by decide, by decide, by decide⟩

example : post2009AnnualPension applicable True 10 30 50000 40000 34000 :=
  ⟨trivial, trivial, by decide, by decide, by decide, by decide⟩

example : ¬ post2009AnnualPension applicable True 10 31 50000 40000 34800 := by
  intro h
  exact absurd h.2.2.2.2.1 (by decide)

example : ¬ post2009AnnualPension unverified True 10 30 50000 40000 34000 := by
  intro h
  exact h.1

example : pre2010ContributoryPeriod applicable True 100 200 (1 / 2 : Rat) :=
  ⟨trivial, trivial, Or.inl rfl, by decide, by decide, by decide⟩

end QuebecLaw.CivilServiceSuperannuation.Provisions001To092
