import QuebecLaw.NationalStudentOmbudsman.Provisions079To103

namespace QuebecLaw.NationalStudentOmbudsman.Provisions079To103

example :
    transitionalExaminer true true .reconsiderationRequest = some .regionalOmbudsman := by
  rfl

example :
    transitionalExaminer true true .earlierComplaintExamination =
      some .serviceCentreComplaintsOfficer := by
  rfl

example :
    transitionalExaminer true true .localOmbudsmanExamination = some .incumbentLocalOmbudsman := by
  rfl

example : transitionalExaminer true false .localOmbudsmanExamination = none := by
  rfl

example : localOmbudsmanExaminationTimely 30 := by
  simp [localOmbudsmanExaminationTimely]

example : ¬ complaintsOfficerExaminationTimely 31 := by
  simp [complaintsOfficerExaminationTimely]

example : ¬ incumbentContinuesOnSameTerms True True True := by
  simp [incumbentContinuesOnSameTerms]

example : suspensionDeemedMinisterial True True True := by
  simp [suspensionDeemedMinisterial]

example : ¬ administratorDeemedMinisterial True True False True := by
  simp [administratorDeemedMinisterial]

example : implementationReportDeadline = 20280828 := rfl

end QuebecLaw.NationalStudentOmbudsman.Provisions079To103
