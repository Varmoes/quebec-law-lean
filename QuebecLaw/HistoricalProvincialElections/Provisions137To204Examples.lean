import QuebecLaw.HistoricalProvincialElections.Provisions137To204

namespace QuebecLaw.HistoricalProvincialElections.Provisions137To204

private def historical : Applicability := ⟨True⟩

example : runnerUpRecountFrenchThreshold historical True 1 1000 := by
  simp [runnerUpRecountFrenchThreshold, historical]

example : ¬ runnerUpRecountFrenchThreshold historical True 2 1000 := by
  simp [runnerUpRecountFrenchThreshold, historical]

example : contestMotionDeadline historical 90 false true := by
  simp [contestMotionDeadline, historical]

example : ¬ contestMotionDeadline historical 61 true false := by
  simp [contestMotionDeadline, historical]

example : ¬ corruptPracticeVoidsElection historical True False True True := by
  simp [corruptPracticeVoidsElection, historical]

example : corruptPracticeVoidsElection historical True True False True := by
  simp [corruptPracticeVoidsElection, historical]

example : provenOffenceVoteDeduction historical True 100 6 94 := by
  simp [provenOffenceVoteDeduction, historical]

example : ¬ contestJudgmentAppeal historical False True 14 := by
  simp [contestJudgmentAppeal, historical]

example : directorGeneralAppointment historical True True True 120 80 := by
  simp [directorGeneralAppointment, historical]

example : ¬ directorGeneralDismissal historical True 120 79 := by
  simp [directorGeneralDismissal, historical]

example : ¬ officerConvictionDisqualification historical True 5 := by
  simp [officerConvictionDisqualification, historical]

example : ¬ pollingPlaceInquiryProhibited ⟨False⟩ True True True := by
  simp [pollingPlaceInquiryProhibited]

end QuebecLaw.HistoricalProvincialElections.Provisions137To204
