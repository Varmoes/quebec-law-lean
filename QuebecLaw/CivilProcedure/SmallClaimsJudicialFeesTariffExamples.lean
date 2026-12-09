import QuebecLaw.CivilProcedure.SmallClaimsJudicialFeesTariff

namespace QuebecLaw.CivilProcedure.SmallClaimsJudicialFeesTariff

example : applicationFeeUnder2026Tariff .naturalPerson 0 = none := by decide
example : applicationFeeUnder2026Tariff .naturalPerson 1 = some 12100 := by decide
example : applicationFeeUnder2026Tariff .legalPerson 500000 = some 19100 := by decide
example : defenceFeeUnder2026Tariff .naturalPerson 500001 = some 22300 := by decide
example : defenceFeeUnder2026Tariff .legalPerson 1000000 = some 31800 := by decide
example : revocationFeeUnder2026Tariff .naturalPerson 1000001 = some 24100 := by decide
example : revocationFeeUnder2026Tariff .legalPerson 1500000 = some 38200 := by decide
example : revocationFeeUnder2026Tariff .legalPerson 1500001 = none := by decide
example : initialExecutionFeeUnder2026Tariff .legalPerson true true = 6975 := by decide
example : initialExecutionFeeUnder2026Tariff .naturalPerson false true = 0 := by decide
example : oppositionFeeUnder2026Tariff .legalPerson 2 = 38200 := by decide

example : tariffTemporalApplication True 20160101 := by
  simp [tariffTemporalApplication]

end QuebecLaw.CivilProcedure.SmallClaimsJudicialFeesTariff
