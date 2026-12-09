import QuebecLaw.Police.PoliceServiceLevels

namespace QuebecLaw.Police.PoliceServiceLevels

example : includesEarlierLevel .five .one = true := by decide
example : includesEarlierLevel .two .three = false := by decide
example : ServiceCategory.emergencyMeasures ∉ additionalServiceCategories .three := by decide
example : levelIncludesService .three .crimeAnalysis = true := by decide
example : levelIncludesService .four .saintLawrenceRecreationalBoatingSafety = false := by decide
example : levelIncludesService .five .saintLawrenceRecreationalBoatingSafety = true := by decide
example : levelIncludesService .five .coordinationOfRecoveryDuringProvincialEmergencies =
    false := by decide
example : levelOneGeneralInvestigationCovered true true = false := by decide

end QuebecLaw.Police.PoliceServiceLevels
