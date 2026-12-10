import QuebecLaw.CreeInuitNaskapiEducation.Provisions751To800

namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions751To800

example : electedCandidate True False True True := by
  simp [electedCandidate]

example : ¬ electedCandidate True False True False := by
  simp [electedCandidate]

example : electionContestationNotice True True True True 30 := by
  simp [electionContestationNotice]

example : ¬ electionContestationNotice True True True True 31 := by
  simp [electionContestationNotice]

example : electionContestationService True True True 45 := by
  simp [electionContestationService]

example : commissionerTermEnds True False False False False 3 := by
  simp [commissionerTermEnds]

example : schoolOrdinanceCommencement True False True 19 := by
  simp [schoolOrdinanceCommencement]

example : ¬ schoolOrdinanceCommencement True True False 40 := by
  simp [schoolOrdinanceCommencement]

example : ¬ shortSchoolCalendar True True False 179 := by
  simp [shortSchoolCalendar]

example : shortSchoolCalendar True True False 180 := by
  simp [shortSchoolCalendar]

end QuebecLaw.CreeInuitNaskapiEducation.Provisions751To800
