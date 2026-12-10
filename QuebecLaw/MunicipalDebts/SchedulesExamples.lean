import QuebecLaw.MunicipalDebts.Schedules

namespace QuebecLaw.MunicipalDebts.Schedules

example : predecessorChapterRepealed True True := ⟨trivial, trivial⟩

example : ¬ predecessorChapterRepealed True False := fun h => h.2

end QuebecLaw.MunicipalDebts.Schedules
