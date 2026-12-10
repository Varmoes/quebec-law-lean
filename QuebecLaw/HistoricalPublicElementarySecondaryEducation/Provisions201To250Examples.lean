import QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions201To250

namespace QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions201To250

example : ¬ longTermVacancyElection true 12 := by
  simp [longTermVacancyElection]

example : longTermVacancyElection false 12 := by
  simp [longTermVacancyElection]

example : shortTermVacancyAppointment 12 15 := by
  simp [shortTermVacancyAppointment]

example : councilQuorum 9 5 := by
  simp [councilQuorum]

example : ¬ underHistoricalAct False (councilQuorum 9 5) := by
  simp [underHistoricalAct]

end QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions201To250
