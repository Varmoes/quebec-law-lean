import QuebecLaw.FinancialDistribution.OriginalAlternativeDistributionForms

open QuebecLaw.FinancialDistribution.OriginalAlternativeDistributionForms

example : ¬ remunerationAmountDisclosureRequired 30 100 := by
  simp [remunerationAmountDisclosureRequired]

example : remunerationAmountDisclosureRequired 31 100 := by
  simp [remunerationAmountDisclosureRequired]

example : ¬ factSheetComplies ⟨True, True, True, True, True, True, False⟩ := by
  simp [factSheetComplies]

example : ¬ consentCategoryEntryComplies True True True False True := by
  simp [consentCategoryEntryComplies]

example : telephoneConsentFormComplies 10 True True True True := by
  simp [telephoneConsentFormComplies]

example : ¬ telephoneConsentFormComplies 11 True True True True := by
  simp [telephoneConsentFormComplies]

example : ¬ electronicConsentFormComplies False True False := by
  simp [electronicConsentFormComplies]
