import QuebecLaw.MunicipalOfficerDismissal.Schedules

namespace QuebecLaw.MunicipalOfficerDismissal.Schedules

example : predecessorRepealTriggered 1964 196 19771231 True := by
  simp [predecessorRepealTriggered]

example : ¬ predecessorRepealTriggered 1964 196 19771231 False := by
  simp [predecessorRepealTriggered]

example : ¬ predecessorRepealTriggered 1964 196 19780101 True := by
  simp [predecessorRepealTriggered]

end QuebecLaw.MunicipalOfficerDismissal.Schedules
