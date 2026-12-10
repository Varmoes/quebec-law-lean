import QuebecLaw.FinancialSector.TribunalAdministrationAndFund

namespace QuebecLaw.FinancialSector.TribunalAdministrationAndFund

example : ¬ complaintInquiryCommitteeComplies True False True := by
  simp [complaintInquiryCommitteeComplies]

example : ¬ administrativeOfficeDurationComplies True 6 := by
  simp [administrativeOfficeDurationComplies]

example : qualifiesAsDisciplinaryAssessor True True 10 := by
  simp [qualifiesAsDisciplinaryAssessor]

example : ¬ tribunalDocumentAuthentic True True True False := by
  simp [tribunalDocumentAuthentic]

example : tribunalReportTablingComplies false 60 30 True := by
  simp [tribunalReportTablingComplies]

example : ¬ tribunalReportTablingComplies false 60 30 False := by
  simp [tribunalReportTablingComplies]

end QuebecLaw.FinancialSector.TribunalAdministrationAndFund
