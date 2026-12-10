import QuebecLaw.CitiesAndTowns.Provisions1156To1190

namespace QuebecLaw.CitiesAndTowns.Provisions1156To1190

example : CityMunicipalOmbudsmanAppointmentVoteSatisfied True 8 12 := by
  simp [CityMunicipalOmbudsmanAppointmentVoteSatisfied]

example : ¬ CityMunicipalOmbudsmanAppointmentVoteSatisfied True 7 12 := by
  simp [CityMunicipalOmbudsmanAppointmentVoteSatisfied]

example : ¬ CityMunicipalOmbudsmanReviewOrInjunctionBarred True True True True := by
  simp [CityMunicipalOmbudsmanReviewOrInjunctionBarred]

example : ¬ CityMunicipalPenalFineBelongsToMunicipality True False True := by
  simp [CityMunicipalPenalFineBelongsToMunicipality]

end QuebecLaw.CitiesAndTowns.Provisions1156To1190
