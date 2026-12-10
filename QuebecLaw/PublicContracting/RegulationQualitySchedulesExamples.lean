import QuebecLaw.PublicContracting.RegulationQualitySchedules

open QuebecLaw.PublicContracting.RegulationQualitySchedules

example : lowestPriceQualityGate True True [true, true, true] :=
  ⟨trivial, trivial, by decide, by decide⟩
example : ¬ lowestPriceQualityGate True True [true, true, false] := by
  simp [lowestPriceQualityGate, List.all]
example : adjustedPriceGridRequirements True True [50, 30, 20] :=
  ⟨trivial, trivial, by decide, by decide⟩
example : ¬ adjustedPriceGridRequirements True True [50, 30, 21] := by
  simp [adjustedPriceGridRequirements, List.sum]
example : criterionHasAcceptableScore 70 := by simp [criterionHasAcceptableScore]
example : ¬ criterionHasAcceptableScore 69 := by simp [criterionHasAcceptableScore]
