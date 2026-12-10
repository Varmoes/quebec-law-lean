import QuebecLaw.Watercourses.Schedules

open QuebecLaw.Watercourses.Schedules

example : formTwoNoticeHasRequiredContents ⟨True, True, True, True, False, False, True⟩ := by
  simp [formTwoNoticeHasRequiredContents]
example : ¬ formTwoNoticeHasRequiredContents ⟨True, True, True, True, True, False, True⟩ := by
  simp [formTwoNoticeHasRequiredContents]
example : predecessorChapterRepealed True := by simp [predecessorChapterRepealed]
