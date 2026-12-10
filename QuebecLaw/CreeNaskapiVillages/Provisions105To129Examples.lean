import QuebecLaw.CreeNaskapiVillages.Provisions105To129

namespace QuebecLaw.CreeNaskapiVillages.Provisions105To129

example : ¬ HistoricalMunicipalRegimeApplies True True := by
  simp [HistoricalMunicipalRegimeApplies]

example : ¬ HistoricalTaxSurchargeWithinLimit True True True 100 11 := by
  simp [HistoricalTaxSurchargeWithinLimit]

example : HistoricalTaxSurchargeWithinLimit True True True 100 10 := by
  simp [HistoricalTaxSurchargeWithinLimit]

example : ¬ HistoricalAssessmentForWaterNonusersAvailable True True True False := by
  simp [HistoricalAssessmentForWaterNonusersAvailable]

example : TemporaryMunicipalAmendmentsCease True := by
  simp [TemporaryMunicipalAmendmentsCease]

end QuebecLaw.CreeNaskapiVillages.Provisions105To129
