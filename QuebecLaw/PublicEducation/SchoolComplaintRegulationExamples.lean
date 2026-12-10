import QuebecLaw.PublicEducation.SchoolComplaintRegulation

namespace QuebecLaw.PublicEducation.SchoolComplaintRegulation

private def historical : Applicability := ⟨True⟩

example : ¬ publicationComplies historical True True False := by
  simp [publicationComplies, historical]

example : assistanceRequired historical True := by
  simp [assistanceRequired, historical]

example : ¬ appointmentComplies historical 2 True True := by
  simp [appointmentComplies, historical]

example : revocationVoteQualifies historical 9 6 := by
  simp [revocationVoteQualifies, historical]

example : ¬ revocationVoteQualifies historical 9 5 := by
  simp [revocationVoteQualifies, historical]

example : ¬ centreDefenceRequired historical True True True := by
  simp [centreDefenceRequired, historical]

example : ombudsmanMayIntervene historical False True := by
  simp [ombudsmanMayIntervene, historical]

example : ¬ outsideExpertPermitted historical False := by
  simp [outsideExpertPermitted, historical]

example : summaryDismissalPermitted historical True False False True := by
  simp [summaryDismissalPermitted, historical]

example : examinationRefusalOrCessationPermitted historical False True := by
  simp [examinationRefusalOrCessationPermitted, historical]

example : ¬ ombudsmanMayIntervene ⟨False⟩ True True := by
  simp [ombudsmanMayIntervene]

end QuebecLaw.PublicEducation.SchoolComplaintRegulation
