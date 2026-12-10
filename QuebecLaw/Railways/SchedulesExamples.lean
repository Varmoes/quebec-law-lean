import QuebecLaw.Railways.Schedules

namespace QuebecLaw.Railways.Schedules

example : predecessorSectionRepealed True True 59 := ⟨trivial, trivial, by decide⟩
example : ¬ predecessorSectionRepealed True True 60 := fun h => h.2.2 rfl
example : ¬ predecessorSectionRepealed True False 59 := fun h => h.2.1

end QuebecLaw.Railways.Schedules
