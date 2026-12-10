import QuebecLaw.LandUsePlanning.Provisions316To360

open QuebecLaw.LandUsePlanning.Provisions316To360

example : ¬ planningMeetingNoticeTimingComplies 14 True := by
  simp [planningMeetingNoticeTimingComplies]

example : ¬ effectiveByLawSummaryComplies 91 True True False := by
  simp [effectiveByLawSummaryComplies]

example : ¬ planningConcordanceDeadlineMet 91 false := by
  simp [planningConcordanceDeadlineMet]

example : planningConcordanceDeadlineMet 180 true := by
  simp [planningConcordanceDeadlineMet]

example : interimResolutionLapseDate 90 120 101 true = 101 := rfl

example : interimByLawLapseDate 20 30 = 30 := rfl
