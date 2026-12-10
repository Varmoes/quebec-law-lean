import QuebecLaw.MunicipalAidProhibition.Schedules

namespace QuebecLaw.MunicipalAidProhibition.Schedules

example : predecessorRepealed 1964 176 19771231 True := by
  simp [predecessorRepealed, predecessorVersionDate]

example : ¬ predecessorRepealed 1964 176 19771231 False := by
  simp [predecessorRepealed, predecessorVersionDate]

example : ¬ predecessorRepealed 1964 176 19990401 True := by
  simp [predecessorRepealed, predecessorVersionDate]

end QuebecLaw.MunicipalAidProhibition.Schedules
