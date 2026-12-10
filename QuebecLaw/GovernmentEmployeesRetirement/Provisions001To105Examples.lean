import QuebecLaw.GovernmentEmployeesRetirement.Provisions001To105

namespace QuebecLaw.GovernmentEmployeesRetirement.Provisions001To105

open Std.Internal (Rat)

private def applicable : Context := ⟨fun _ => True⟩
private def unverified : Context := ⟨fun _ => False⟩

example : ceaseEmployeeStatusAt71 applicable 2020 2020 12 31 := by
  simp [ceaseEmployeeStatusAt71, applicable]

example : ¬ ceaseEmployeeStatusAt71 applicable 2020 2021 12 31 := by
  simp [ceaseEmployeeStatusAt71, applicable]

example : accruedPensionEligibility applicable True False 60 30 :=
  ⟨trivial, trivial, Or.inr (Or.inr (Or.inl ⟨by decide, by decide⟩))⟩

example : post2009AnnualPension applicable True 10 30 50000 40000 34000 :=
  ⟨trivial, trivial, by decide, by decide, by decide, by decide⟩

example : ¬ post2009AnnualPension applicable True 10 31 50000 40000 34800 := by
  intro h
  exact absurd h.2.2.2.2.1 (by decide)

example : ¬ post2009AnnualPension unverified True 10 30 50000 40000 34000 := by
  intro h
  exact h.1

example : monthlyActuarialReduction applicable True 20000 12 1200 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : paidUnionReleaseAdjustedSalary applicable True True 50000 4000 46000 4000 :=
  ⟨trivial, trivial, trivial, by decide, by decide⟩

example : ordinaryAge65CoordinationReduction applicable True True 38 60000 50000 12250 :=
  ⟨trivial, trivial, trivial, by decide, by decide⟩

end QuebecLaw.GovernmentEmployeesRetirement.Provisions001To105
