import QuebecLaw.Interpretation.HistoricalCitationsAndRepeal

namespace QuebecLaw.Interpretation

example : scheduleACalendarSessions.length = 107 := rfl
example : scheduleACalendarCitation 1 1 = some ⟨1867, some 1868, none⟩ := by decide
example : scheduleACalendarCitation 20 1 = some ⟨1936, none, some 2⟩ := by decide
example : scheduleACalendarCitation 28 3 = some ⟨1968, none, none⟩ := by decide
example : scheduleACalendarCitation 28 4 = none := by decide
example : section62ModernCitationSufficient 1969 1969 (.bill 12) true = true := by decide
example : section62ModernCitationSufficient 1968 1968 (.annualStatutesChapter 8) true = false :=
  by decide
example : section62HistoricalCitationSufficient 1890 7 1 ⟨1890, none, some 2⟩ true = true :=
  by decide
example : section62HistoricalCitationSufficient 1890 7 1 ⟨1890, none, none⟩ true = false :=
  by decide
example : section62HistoricalCitationSufficient 1968 28 3 ⟨1968, none, none⟩ false = false :=
  by decide
example : repealScheduleRepealsFormerInterpretationAct true true = true := rfl
example : repealScheduleRepealsFormerInterpretationAct true false = false := rfl

end QuebecLaw.Interpretation
