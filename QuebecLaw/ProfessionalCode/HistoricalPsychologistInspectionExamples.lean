import QuebecLaw.ProfessionalCode.HistoricalPsychologistInspection

namespace QuebecLaw.ProfessionalCode.HistoricalPsychologistInspection

def archivedCase : HistoricalContext := ⟨20250101, True⟩

example : ¬ inspectionNoticeCompliant archivedCase 9 True False := by
  simp [inspectionNoticeCompliant]

example : ownFileInformationAccessible archivedCase True True True := by
  simp [ownFileInformationAccessible, HistoricalContext.applies, archivedCase]

example : ¬ ownFileInformationAccessible archivedCase True True False := by
  simp [ownFileInformationAccessible]

example : ¬ publicHearingPermitted archivedCase False True := by
  simp [publicHearingPermitted]

example : ¬ inspectionMemberParticipationCompliant archivedCase True True := by
  simp [inspectionMemberParticipationCompliant]

example : ¬ inspectionReportTimely ⟨20261102, True⟩ 30 True := by
  simp [inspectionReportTimely, HistoricalContext.applies]

end QuebecLaw.ProfessionalCode.HistoricalPsychologistInspection
