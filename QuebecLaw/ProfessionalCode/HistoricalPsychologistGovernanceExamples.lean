import QuebecLaw.ProfessionalCode.HistoricalPsychologistGovernance

namespace QuebecLaw.ProfessionalCode.HistoricalPsychologistGovernance

variable (historical : VerifiedHistoricalApplicability)

example : ¬ annualMeetingNoticeComplies historical True True True True 29 := by
  simp [annualMeetingNoticeComplies]

example : generalMeetingQuorum historical 50 := by
  simp [generalMeetingQuorum]

example : ¬ attendanceAllowanceAvailable historical True False True := by
  simp [attendanceAllowanceAvailable]

example : departureAllowanceRequired historical False True True := by
  simp [departureAllowanceRequired]

example : ¬ exceptionalDepartureAllowanceAvailable historical True True False False := by
  simp [exceptionalDepartureAllowanceAvailable]

end QuebecLaw.ProfessionalCode.HistoricalPsychologistGovernance
