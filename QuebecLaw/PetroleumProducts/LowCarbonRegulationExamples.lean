import QuebecLaw.PetroleumProducts.LowCarbonRegulation

namespace QuebecLaw.PetroleumProducts.LowCarbonRegulationExamples

open QuebecLaw.PetroleumProducts.LowCarbonRegulation

example : gasolineRate True .combined2025And2026 12 :=
  ⟨True.intro, rfl⟩

example : ¬ gasolineRate True (.calendarYear 2025) 12 :=
  fun rate => Option.noConfusion rate.2

example : dieselRate True (.calendarYear 2030) 10 :=
  ⟨True.intro, rfl⟩

example : ¬ dieselRate False (.calendarYear 2030) 10 :=
  fun rate => rate.1

example : creditSaleGate True True True True .combined2025And2026 True 2027 4 30 :=
  ⟨True.intro, True.intro, True.intro, True.intro, True.intro, by decide, by decide, by decide,
    by decide, by decide, fun _ => by decide⟩

example : creditCarryoverGate True True .gasoline (.calendarYear 2024) .combined2025And2026 12
    (12 / 5) :=
  ⟨True.intro, True.intro, .from2024, ⟨True.intro, rfl⟩, by decide, by decide⟩

example : crossFuelCreditConversion True True .gasoline .diesel 100 33 :=
  ⟨True.intro, True.intro, by decide, by decide⟩

example : reportFilingTiming True True True .transitional2025 2026 4 30 :=
  ⟨True.intro, True.intro, True.intro, Or.inr ⟨by decide, Or.inr ⟨rfl, by decide⟩⟩⟩

example : ¬ requiredReportItem True .transitional2025 8 :=
  fun item => (by decide : ¬ ((1 ≤ 8 ∧ 8 ≤ 5) ∨ (9 ≤ 8 ∧ 8 ≤ 12))) item.2

end QuebecLaw.PetroleumProducts.LowCarbonRegulationExamples
