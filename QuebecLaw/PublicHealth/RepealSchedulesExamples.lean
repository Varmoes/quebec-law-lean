import QuebecLaw.PublicHealth.RepealSchedules

namespace QuebecLaw.PublicHealth

example : ¬ firstNoticeRepealsSection True True 165 := by
  unfold firstNoticeRepealsSection firstNoticeExceptions
  decide

example : firstNoticeRepealsSection True True 1 := by
  unfold firstNoticeRepealsSection firstNoticeExceptions
  decide

example : updatingRepealsSection True 97 := by simp [updatingRepealsSection, updatingRanges]
example : ¬ updatingRepealsSection True 96 := by simp [updatingRepealsSection, updatingRanges]

end QuebecLaw.PublicHealth
