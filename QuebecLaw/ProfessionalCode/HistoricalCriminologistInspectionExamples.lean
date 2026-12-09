import QuebecLaw.ProfessionalCode.HistoricalCriminologistInspection

namespace QuebecLaw.ProfessionalCode.HistoricalCriminologistInspection

variable (archived : VerifiedHistoricalApplicability)

example : ¬ committeeMemberEligible archived True True 4 := by
  simp [committeeMemberEligible]

example : inspectionNoticeComplies archived True True False False 0 := by
  simp [inspectionNoticeComplies]

example : ¬ inspectionNoticeComplies archived False False True True 9 := by
  simp [inspectionNoticeComplies]

example : ¬ generalInspectionReportComplies archived True True False 60 := by
  simp [generalInspectionReportComplies]

example : ¬ writtenObservationsTimely archived 14 14 := by
  simp [writtenObservationsTimely]

example : writtenObservationsTimely archived 15 15 := by
  simp [writtenObservationsTimely]

example : ¬ recordingCostsComply archived True True False True := by
  simp [recordingCostsComply]

example : ¬ temporaryCommitteeQualification archived True True 20220101 := by
  simp [temporaryCommitteeQualification]

end QuebecLaw.ProfessionalCode.HistoricalCriminologistInspection
