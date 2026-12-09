import QuebecLaw.CourtsOfJustice.JudicialCouncilEthicsAndInquiries

namespace QuebecLaw.CourtsOfJustice.JudicialCouncilEthicsAndInquiries

example : mixedCommitteeComplies True 3 2 := by simp [mixedCommitteeComplies]

example : ¬ mixedCommitteeComplies True 2 3 := by simp [mixedCommitteeComplies]

example : inquiryRequired False True := by simp [inquiryRequired]

example : ¬ complaintExaminationComplies True True True := by
  simp [complaintExaminationComplies]

example : ¬ inquiryPowersApply True True := by simp [inquiryPowersApply]

end QuebecLaw.CourtsOfJustice.JudicialCouncilEthicsAndInquiries
