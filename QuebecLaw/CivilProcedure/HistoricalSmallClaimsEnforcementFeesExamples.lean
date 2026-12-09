import QuebecLaw.CivilProcedure.HistoricalSmallClaimsEnforcementFees

namespace QuebecLaw.CivilProcedure.HistoricalSmallClaimsEnforcementFees

example : claimableUnderHistoricalTariff True True .bookVIII := by
  simp [claimableUnderHistoricalTariff]

example : claimableUnderHistoricalTariff True True .housingBoardSection73DebtOnly := by
  simp [claimableUnderHistoricalTariff]

example : ¬ claimableUnderHistoricalTariff False True .bookVIII := by
  simp [claimableUnderHistoricalTariff]

example : ¬ claimableUnderHistoricalTariff True True .other := by
  simp [claimableUnderHistoricalTariff]

example : tariffQuarterCents 39999 = 39999 := by decide

example : tariffQuarterCents 40000 = 40000 := by decide

example : tariffQuarterCents 40001 = 40000 := by decide

end QuebecLaw.CivilProcedure.HistoricalSmallClaimsEnforcementFees
