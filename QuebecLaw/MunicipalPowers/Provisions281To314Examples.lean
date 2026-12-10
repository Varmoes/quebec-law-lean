import QuebecLaw.MunicipalPowers.Provisions281To314

namespace QuebecLaw.MunicipalPowers.Provisions281To314

example : MunicipalSpecialMeasureCannotRestrictActPower True True True True := by
  simp [MunicipalSpecialMeasureCannotRestrictActPower]

example : ¬ HistoricalMunicipalRoadWidthMayBeRetained False True := by
  simp [HistoricalMunicipalRoadWidthMayBeRetained]

example : ¬ TransitionalMunicipalInstrumentContinues True False True := by
  simp [TransitionalMunicipalInstrumentContinues]

example : ¬ MunicipalTransitionalBylawWindowApplies True True False := by
  simp [MunicipalTransitionalBylawWindowApplies]

end QuebecLaw.MunicipalPowers.Provisions281To314
