import QuebecLaw.ProfessionalCode.SpeechLanguageAudiologyRecords

namespace QuebecLaw.ProfessionalCode.SpeechLanguageAudiologyRecords

example : schoolAuthorization 14 True False := by simp [schoolAuthorization]

example : ¬ schoolAuthorization 13 True False := by simp [schoolAuthorization]

example : recordDestruction 5 True := by simp [recordDestruction]

example : ¬ recordDestruction 5 False := by simp [recordDestruction]

example : ¬ absenceNoticeRequired 5 := by simp [absenceNoticeRequired, longSuspensionNotice]

example : absenceNoticeRequired 6 := by simp [absenceNoticeRequired, longSuspensionNotice]

example : ¬ longSuspensionNotice 6 := by simp [absenceNoticeRequired, longSuspensionNotice]

example : longSuspensionNotice 7 := by simp [absenceNoticeRequired, longSuspensionNotice]

end QuebecLaw.ProfessionalCode.SpeechLanguageAudiologyRecords
