import QuebecLaw.HistoricalElectoralDistricts.Provisions001To035

namespace QuebecLaw.HistoricalElectoralDistricts.Provisions001To035

example : electoralDivisionCountWithinBounds 122 := by
  simp [electoralDivisionCountWithinBounds]

example : ¬ electoralDivisionCountWithinBounds 126 := by
  simp [electoralDivisionCountWithinBounds]

example : withinOrdinaryElectorDeviation 750 125000 125 := by
  simp [withinOrdinaryElectorDeviation]

example : withinOrdinaryElectorDeviation 1250 125000 125 := by
  simp [withinOrdinaryElectorDeviation]

example : ¬ withinOrdinaryElectorDeviation 1251 125000 125 := by
  simp [withinOrdinaryElectorDeviation]

example : ¬ exceptionalElectorDeviationPermitted True True False := by
  simp [exceptionalElectorDeviationPermitted]

example : ¬ underVerifiedHistoricalEdition False (commissionerHoldover True False) := by
  simp [underVerifiedHistoricalEdition]

end QuebecLaw.HistoricalElectoralDistricts.Provisions001To035
