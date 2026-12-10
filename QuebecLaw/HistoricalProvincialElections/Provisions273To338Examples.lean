import QuebecLaw.HistoricalProvincialElections.Provisions273To338

namespace QuebecLaw.HistoricalProvincialElections.Provisions273To338

example : predecessorInstrumentContinues True True False False False := by
  simp [predecessorInstrumentContinues]

example : ¬ predecessorInstrumentContinues True True False False True := by
  simp [predecessorInstrumentContinues]

example : deemedReturningOfficerAppointment True True 19800710 1 := by
  simp [deemedReturningOfficerAppointment]

example : ¬ deemedReturningOfficerAppointment True False 19800710 1 := by
  simp [deemedReturningOfficerAppointment]

example : omitPrecinctPhrase True False := by
  simp [omitPrecinctPhrase]

example : ¬ omitPrecinctPhrase True True := by
  simp [omitPrecinctPhrase]

example : declarationNamesCharterSection 15 := by
  simp [declarationNamesCharterSection]

example : ¬ declarationNamesCharterSection 16 := by
  simp [declarationNamesCharterSection]

example : ¬ historicalDeclarationApplies True False 2 := by
  simp [historicalDeclarationApplies, underVerifiedHistoricalEdition]

end QuebecLaw.HistoricalProvincialElections.Provisions273To338
