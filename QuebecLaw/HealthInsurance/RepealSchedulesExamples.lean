import QuebecLaw.HealthInsurance.RepealSchedules

namespace QuebecLaw.HealthInsurance

example : ¬ firstNoticeRepealsSection True True 79 := by
  unfold firstNoticeRepealsSection firstNoticeExceptions
  decide

example : firstNoticeRepealsSection True True 1 := by
  unfold firstNoticeRepealsSection firstNoticeExceptions
  decide

example : updatingRepealsProvision True "56(1)(o)" := by
  unfold updatingRepealsProvision provisionsNamedByNovember1980Update
  decide
example : ¬ updatingRepealsProvision False "10c" := by simp [updatingRepealsProvision]

end QuebecLaw.HealthInsurance
