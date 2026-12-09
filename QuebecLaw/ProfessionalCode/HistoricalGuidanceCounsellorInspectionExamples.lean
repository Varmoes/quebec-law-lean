import QuebecLaw.ProfessionalCode.HistoricalGuidanceCounsellorInspection

namespace QuebecLaw.ProfessionalCode.HistoricalGuidanceCounsellorInspection

def archivedCase : HistoricalContext := ⟨20240101, True⟩

example : ¬ inspectionNoticeCompliant archivedCase 9 True False := by
  simp [inspectionNoticeCompliant]

example : inspectionNoticeCompliant archivedCase 0 False True := by
  simp [inspectionNoticeCompliant, HistoricalContext.applies, archivedCase]

example : ¬ ownFileAccessAllowed archivedCase True True := by simp [ownFileAccessAllowed]

example : ¬ attendanceRequestTimely archivedCase 11 True := by simp [attendanceRequestTimely]

example : recordingCostAllocation true = .committeePays := by decide

example : ¬ inspectionReportTimely ⟨20261102, True⟩ 30 True := by
  simp [inspectionReportTimely, HistoricalContext.applies]

end QuebecLaw.ProfessionalCode.HistoricalGuidanceCounsellorInspection
