import QuebecLaw.ProfessionalCode.FormerGuidancePsychoeducationRecords

namespace QuebecLaw.ProfessionalCode.FormerGuidancePsychoeducationRecords

example : digitalRecords ⟨True⟩ True True True := by trivial

example : ¬ digitalRecords ⟨False⟩ True True True := by simp [digitalRecords]

example : recordDestruction ⟨True⟩ 5 True := by simp [recordDestruction, absenceNoticeRequired, longSuspensionNotice]

example : ¬ recordDestruction ⟨True⟩ 4 True := by simp [recordDestruction, absenceNoticeRequired, longSuspensionNotice]

example : ¬ absenceNoticeRequired ⟨True⟩ 5 := by simp [recordDestruction, absenceNoticeRequired, longSuspensionNotice]

example : absenceNoticeRequired ⟨True⟩ 6 := by simp [recordDestruction, absenceNoticeRequired, longSuspensionNotice]

example : ¬ longSuspensionNotice ⟨True⟩ 6 := by simp [recordDestruction, absenceNoticeRequired, longSuspensionNotice]

example : longSuspensionNotice ⟨True⟩ 7 := by simp [recordDestruction, absenceNoticeRequired, longSuspensionNotice]

end QuebecLaw.ProfessionalCode.FormerGuidancePsychoeducationRecords
