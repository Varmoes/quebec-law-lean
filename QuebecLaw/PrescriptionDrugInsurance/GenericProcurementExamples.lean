import QuebecLaw.PrescriptionDrugInsurance.GenericProcurement

namespace QuebecLaw.PrescriptionDrugInsurance.GenericProcurement

open Std.Internal (Rat)

example : AnnualRule .ordinary ⟨50, 100⟩ .ordinary :=
  .ordinaryWithin ⟨by decide, by decide, by decide, by decide⟩

example : AnnualRule .ordinary ⟨55, 100⟩ (.reduced (5 / 100)) :=
  .ordinaryExcess ⟨by decide, by decide, by decide, by decide⟩
    (by decide) (by decide) (by decide) (by decide)

example : AnnualRule (.reduced (5 / 100)) ⟨45, 100⟩ .noExcessAfterReduction :=
  .followingExcess (by decide) (by decide)
    ⟨by decide, by decide, by decide, by decide⟩

example : ¬ AnnualRule (.reduced (5 / 100)) ⟨46, 100⟩ .noExcessAfterReduction := by
  intro h
  cases h with
  | followingExcess _ _ within =>
      exact (by decide : ¬ ((46 : Rat) ≤ 100 * (1 / 2 - 5 / 100))) within.2.2.2

example : ¬ AnnualRule .noExcessAfterReduction ⟨51, 100⟩ .ordinary := by
  intro h
  cases h with
  | followingReduction within =>
      exact (by decide : ¬ ((51 : Rat) ≤ 100 * (1 / 2))) within.2.2.2

example : AnnualRule .noExcessAfterReduction ⟨50, 100⟩ .ordinary :=
  .followingReduction ⟨by decide, by decide, by decide, by decide⟩

end QuebecLaw.PrescriptionDrugInsurance.GenericProcurement
