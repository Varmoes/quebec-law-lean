import QuebecLaw.FinancialCooperatives.HistoricalTariffIndexing2002

namespace QuebecLaw.FinancialCooperatives.HistoricalTariffIndexing2002

example : hasCommencedBy publicationDate = false := by decide
example : hasCommencedBy 20020331 = false := by decide
example : hasCommencedBy 20020401 = true := by decide

example : revocationTookEffectBy .section1_1 20020401 True := by
  simp [revocationTookEffectBy, hasCommencedBy, commencementDate]

example : ¬ revocationTookEffectBy .section1_1 20020401 False := by
  simp [revocationTookEffectBy]

example : ¬ revocationTookEffectBy .other 20020401 True := by
  simp [revocationTookEffectBy]

end QuebecLaw.FinancialCooperatives.HistoricalTariffIndexing2002
