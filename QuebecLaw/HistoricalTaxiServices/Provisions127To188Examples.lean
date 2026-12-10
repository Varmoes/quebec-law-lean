import QuebecLaw.HistoricalTaxiServices.Provisions127To188

namespace QuebecLaw.HistoricalTaxiServices.Provisions127To188

example : ¬ historicalTaxiFineWithinBounds False "98" true 350 := by
  simp [historicalTaxiFineWithinBounds]

example : historicalTaxiFineRange "118" false = some (10000, 100000) := by decide

example : historicalTaxiRepeatFineMultiplier 2 = 3 := by decide

example : ¬ historicalTaxiInjunctionStanding True 2 True := by
  simp [historicalTaxiInjunctionStanding]

example : ¬ historicalReplacementTaxiPermitTransferRestricted True True True True := by
  simp [historicalReplacementTaxiPermitTransferRestricted]

end QuebecLaw.HistoricalTaxiServices.Provisions127To188
