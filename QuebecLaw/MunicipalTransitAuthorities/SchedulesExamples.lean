import QuebecLaw.MunicipalTransitAuthorities.Schedules

namespace QuebecLaw.MunicipalTransitAuthorities.Schedules

example : predecessorChapterRepealed True True := ⟨trivial, trivial⟩

example : ¬ predecessorChapterRepealed True False := fun h => h.2

example : ¬ predecessorChapterRepealed False True := fun h => h.1

end QuebecLaw.MunicipalTransitAuthorities.Schedules
