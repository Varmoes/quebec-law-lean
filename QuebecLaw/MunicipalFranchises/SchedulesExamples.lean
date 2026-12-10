import QuebecLaw.MunicipalFranchises.Schedules

namespace QuebecLaw.MunicipalFranchises.Schedules

example : predecessorChapterRepealed True True := ⟨trivial, trivial⟩

example : ¬ predecessorChapterRepealed True False := fun h => h.2

end QuebecLaw.MunicipalFranchises.Schedules
