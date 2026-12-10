import QuebecLaw.MiningTax.Provisions136To180

namespace QuebecLaw.MiningTax.Provisions136To180Examples

open QuebecLaw.MiningTax.Provisions136To180
open Std.Internal (Rat)

example : indefiniteCessationProfitTax True 20140101 True 0 100 16 :=
  ⟨True.intro, by decide, True.intro, by decide, by decide⟩

example : ¬ indefiniteCessationProfitTax True 20140101 True 1 100 16 :=
  fun assessment => (by decide : (1 : Rat) ≠ 0) assessment.2.2.2.1

example : minimumMiningTax True 20140101 100 80 (8 / 5) := by
  exact ⟨True.intro, by decide, by decide, by decide, by decide⟩

example : shortYearReducedRateAmount True True 73 80000000 16000000 :=
  ⟨True.intro, True.intro, by decide⟩

example : ¬ miningInstalmentExemption False 3000 3000 :=
  fun exemption => exemption.1

example : miningInstalmentExemption True 5000 3000 :=
  ⟨True.intro, Or.inr (by decide)⟩

end QuebecLaw.MiningTax.Provisions136To180Examples
