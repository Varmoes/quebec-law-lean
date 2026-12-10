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

example : weightedScoreHundredths [⟨50, 80, true⟩, ⟨30, 70, false⟩, ⟨20, 100, false⟩] = 8100 := rfl

example : ¬ disclosedMarginAllowed .constructionWork 4000 := by
  simp [disclosedMarginAllowed]
example : disclosedMarginAllowed .mixedConstructionAndProfessionalServices 4000 := by
  simp [disclosedMarginAllowed]
example : adjustedPriceNoGreater 11500 10000 10000 7000 1500 := by
  simp [adjustedPriceNoGreater, qualityFactorNumerator]
example : ¬ adjustedPriceNoGreater 11501 10000 10000 7000 1500 := by
  simp [adjustedPriceNoGreater, qualityFactorNumerator]
