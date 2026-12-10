import QuebecLaw.CitiesAndTowns.Provisions176To210

namespace QuebecLaw.CitiesAndTowns.Provisions176To210

example : ¬ CityFinancialReportTablingNoticeTimely True 4 := by
  simp [CityFinancialReportTablingNoticeTimely]

example : CityFinancialReportTablingNoticeTimely True 5 := by
  simp [CityFinancialReportTablingNoticeTimely]

example : ¬ CityChiefAuditorRequired 99999 := by
  simp [CityChiefAuditorRequired]

example : CityChiefAuditorAppointmentVoteAndTermSatisfied True True 8 12 10 := by
  simp [CityChiefAuditorAppointmentVoteAndTermSatisfied]

example : ¬ CityActingChiefAuditorDesignationConditionsSatisfied True True True 181 := by
  simp [CityActingChiefAuditorDesignationConditionsSatisfied]

end QuebecLaw.CitiesAndTowns.Provisions176To210
