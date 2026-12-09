import QuebecLaw.ProfessionalCode.SocialWorkerRecordsAndOffices

namespace QuebecLaw.ProfessionalCode.SocialWorkerRecordsAndOffices

example : ¬ destructionPermitted 4 True := by
  simp [destructionPermitted, retainedForRequiredPeriod]
example : ¬ institutionalRecordConforms .earlierPlaceholder .healthSystemGovernance True True := by
  simp [institutionalRecordConforms, listsInstitutionLaw]
example : institutionalRecordConforms .laterFrench .healthSystemGovernance True True := by
  simp [institutionalRecordConforms, listsInstitutionLaw]
example : absenceNoticeConforms 5 False := by simp [absenceNoticeConforms]
example : ¬ absenceNoticeConforms 6 False := by simp [absenceNoticeConforms]

end QuebecLaw.ProfessionalCode.SocialWorkerRecordsAndOffices
