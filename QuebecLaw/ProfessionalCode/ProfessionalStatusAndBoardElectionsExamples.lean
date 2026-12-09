import QuebecLaw.ProfessionalCode.ProfessionalStatusAndBoardElections

namespace QuebecLaw.ProfessionalCode.ProfessionalStatusAndBoardElections

example : ¬ selfReportingTimely True True 11 := by simp [selfReportingTimely]

example : ¬ boardAdministrationComplies True 16 := by simp [boardAdministrationComplies]

example : ¬ voterEligible True True 61 := by simp [voterEligible]

example : ¬ presidentElectionComplies True False True := by
  simp [presidentElectionComplies]

end QuebecLaw.ProfessionalCode.ProfessionalStatusAndBoardElections
