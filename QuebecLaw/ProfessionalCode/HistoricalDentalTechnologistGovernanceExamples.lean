import QuebecLaw.ProfessionalCode.HistoricalDentalTechnologistGovernance

namespace QuebecLaw.ProfessionalCode.HistoricalDentalTechnologistGovernance

variable (archived : VerifiedHistoricalApplicability)

example : boardSeatCount archived true = 9 := rfl
example : regionalDirectorSeats archived .west true = 4 := rfl
example : electoralRegionAdministrativeCodes archived .east = [1, 2, 3, 4, 9, 10, 11, 12, 17] :=
  rfl

example : filingDeadlineMet archived 30 30 960 := by
  simp [filingDeadlineMet]

example : ¬ filingDeadlineMet archived 30 30 961 := by
  simp [filingDeadlineMet]

example : ¬ electronicBallotAccessAvailable archived True False := by
  simp [electronicBallotAccessAvailable]

example : ¬ electronicVoteCountComplies archived True True True 10 2 := by
  simp [electronicVoteCountComplies]

example : ¬ travelAllowanceRequired archived True True 50 := by
  simp [travelAllowanceRequired]

end QuebecLaw.ProfessionalCode.HistoricalDentalTechnologistGovernance
