import QuebecLaw.CitiesAndTowns.Provisions456To490

namespace QuebecLaw.CitiesAndTowns.Provisions456To490

example : ¬ CityRegularSittingUsefulDocumentsAvailableInTime False True 71 := by
  simp [CityRegularSittingUsefulDocumentsAvailableInTime]

example : CityRegularSittingUsefulDocumentsAvailableInTime True False 0 := by
  simp [CityRegularSittingUsefulDocumentsAvailableInTime]

example : ¬ CityOrdinaryCouncilQuorum True 6 3 := by
  simp [CityOrdinaryCouncilQuorum]

example : CityCouncilWrittenQuestionSubstitutionAvailable True 21 := by
  simp [CityCouncilWrittenQuestionSubstitutionAvailable]

example : CitySpecialSittingNoticeServedTimely True True False True 0 2 := by
  simp [CitySpecialSittingNoticeServedTimely]

end QuebecLaw.CitiesAndTowns.Provisions456To490
