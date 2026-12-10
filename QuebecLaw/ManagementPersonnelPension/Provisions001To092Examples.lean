import QuebecLaw.ManagementPersonnelPension.Provisions001To092

namespace QuebecLaw.ManagementPersonnelPension.Provisions001To092

open Std.Internal (Rat)

private def applicable : Context := ⟨fun _ => True⟩
private def unverified : Context := ⟨fun _ => False⟩

example : minimumScheduleOnePensionableTime applicable True True (1 / 5 : Rat) :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ordinaryQualificationPeriod applicable True (2 / 5 : Rat) 24 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ ordinaryQualificationPeriod applicable True (39 / 100 : Rat) 24 := by
  intro h
  exact absurd h.2.2 (by decide)

example : ordinaryQualificationPeriod applicable True (39 / 100 : Rat) 48 :=
  ⟨trivial, trivial, by decide⟩

example : convertQualificationBalance applicable True False 12 24 :=
  ⟨trivial, Or.inl ⟨trivial, by decide⟩⟩

example : post2009AnnualPension applicable True 10 30 50000 40000 34000 :=
  ⟨trivial, trivial, by decide, by decide, by decide, by decide⟩

example : ¬ post2009AnnualPension applicable True 10 31 50000 40000 34800 := by
  intro h
  exact absurd h.2.2.2.2.1 (by decide)

example : ¬ post2009AnnualPension unverified True 10 30 50000 40000 34000 := by
  intro h
  exact h.1

example : paidUnionReleaseAdjustment applicable True True 50000 4000 46000 4000 :=
  ⟨trivial, trivial, trivial, by decide, by decide⟩

end QuebecLaw.ManagementPersonnelPension.Provisions001To092
