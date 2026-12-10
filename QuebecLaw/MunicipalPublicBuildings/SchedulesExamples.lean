import QuebecLaw.MunicipalPublicBuildings.Schedules

namespace QuebecLaw.MunicipalPublicBuildings.Schedules

example : predecessorChapterRepealed True True := by
  simp [predecessorChapterRepealed]

example : ¬ predecessorChapterRepealed True False := by
  simp [predecessorChapterRepealed]

end QuebecLaw.MunicipalPublicBuildings.Schedules
