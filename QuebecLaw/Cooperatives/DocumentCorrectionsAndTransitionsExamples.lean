import QuebecLaw.Cooperatives.DocumentCorrectionsAndTransitions

open QuebecLaw.Cooperatives.DocumentCorrectionsAndTransitions

example : ¬ correctedDocumentFollowUpCompliant True True True True True False :=
  fun h => (h trivial).2.2.2 trivial

example : homeEconomicsCommonSharePriceCompliant 200 True :=
  ⟨trivial, by decide, by decide⟩

example : ¬ homeEconomicsCommonSharePriceCompliant 1001 True := by
  simp [homeEconomicsCommonSharePriceCompliant]

example : legacyShareClassificationPreserved True True .preferred .preferred :=
  ⟨trivial, trivial, rfl⟩

example : legacyAmalgamationPermitted 20110213 True True True :=
  ⟨by decide, trivial, trivial, trivial⟩

example : ¬ legacyConversionPermitted 20110214 True True True := by
  simp [legacyConversionPermitted]

example : housingPortfolioException False True False := Or.inr (Or.inl trivial)
