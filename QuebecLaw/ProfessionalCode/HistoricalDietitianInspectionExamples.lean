import QuebecLaw.ProfessionalCode.HistoricalDietitianInspection

namespace QuebecLaw.ProfessionalCode.HistoricalDietitianInspection

def archivedCase : HistoricalContext := ⟨20240101, True⟩
example : ¬ inspectionQuestionnaireTimely archivedCase 22 True True := by
  simp [inspectionQuestionnaireTimely, HistoricalContext.applies, archivedCase]
example : inspectionMeetingMayProceed archivedCase True False 0 := by
  simp [inspectionMeetingMayProceed, HistoricalContext.applies, archivedCase]
example : ¬ committeeComposition ⟨20261102, True⟩ 5 True True := by
  simp [committeeComposition, HistoricalContext.applies]

end QuebecLaw.ProfessionalCode.HistoricalDietitianInspection
