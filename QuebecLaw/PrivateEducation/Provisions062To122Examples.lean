import QuebecLaw.PrivateEducation.Provisions062To122

namespace QuebecLaw.PrivateEducation.Provisions062To122

example : reporterIdentityDisclosure True False False True := by
  simp [reporterIdentityDisclosure]

example : ¬ reporterIdentityDisclosure True False False False := by
  simp [reporterIdentityDisclosure]

example : changedJudicialRecordNotice True True True True 10 := by
  simp [changedJudicialRecordNotice]

example : ¬ changedJudicialRecordNotice True True True True 11 := by
  simp [changedJudicialRecordNotice]

example : nonAccreditedPersonnelFaceRequirement True True False True False False := by
  simp [nonAccreditedPersonnelFaceRequirement]

example : ¬ teacherContinuingEducationHours True True 29 := by
  simp [teacherContinuingEducationHours]

example : ¬ clientCancellationEffective True True False := by
  simp [clientCancellationEffective]

example : preServiceCancellationCap True True 25 1000 40 15 := by
  unfold preServiceCancellationCap
  decide

example : ¬ preServiceCancellationCap True True 26 1000 40 15 := by
  unfold preServiceCancellationCap
  decide

example : postServiceCancellationComponents True True 80 100 25 1000 40 15 := by
  unfold postServiceCancellationComponents
  decide

example : ¬ preServiceCancellationCap False True 25 1000 40 15 := by
  unfold preServiceCancellationCap
  decide

end QuebecLaw.PrivateEducation.Provisions062To122
