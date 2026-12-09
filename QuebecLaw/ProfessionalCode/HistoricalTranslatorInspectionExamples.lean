import QuebecLaw.ProfessionalCode.HistoricalTranslatorInspection

namespace QuebecLaw.ProfessionalCode.HistoricalTranslatorInspection

example : ¬historicalRegulationApplies True 20190328 := by simp [historicalRegulationApplies]
example : ¬routineInspectionNoticeCompliant True True 10 24 := by
  simp [routineInspectionNoticeCompliant]
example : inspectionAttendanceCompliant False True True := by simp [inspectionAttendanceCompliant]
example : specialInquiryNoticeCompliant True False 0 := by simp [specialInquiryNoticeCompliant]
example : ¬specialInquiryNoticeCompliant False True 4 := by simp [specialInquiryNoticeCompliant]
example : ¬reviewedReportResponseCompliant True True False := by
  simp [reviewedReportResponseCompliant]
example : recommendationsCompliant True True True 3 5 10 70 := by
  simp [recommendationsCompliant]
example : InquiryOrigin.boardRequest ≠ .committeeInitiative := by decide

end QuebecLaw.ProfessionalCode.HistoricalTranslatorInspection
