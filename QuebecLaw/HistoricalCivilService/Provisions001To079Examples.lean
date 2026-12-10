import QuebecLaw.HistoricalCivilService.Provisions001To079

namespace QuebecLaw.HistoricalCivilService.Provisions001To079

example : ordinaryPermanencyPrerequisites True 6 := by
  simp [ordinaryPermanencyPrerequisites]

example : ¬ ordinaryPermanencyPrerequisites True 5 := by
  simp [ordinaryPermanencyPrerequisites]

example : ¬ conflictInterestForfeitureGate True True True True := by
  simp [conflictInterestForfeitureGate]

example : ¬ suspensionReportingAndDuration True False 3 := by
  simp [suspensionReportingAndDuration]

example : statutoryStrikeRestriction True True := by
  simp [statutoryStrikeRestriction]

example : ¬ underVerifiedHistoricalEdition False (statutoryStrikeRestriction True True) := by
  simp [underVerifiedHistoricalEdition]

end QuebecLaw.HistoricalCivilService.Provisions001To079
