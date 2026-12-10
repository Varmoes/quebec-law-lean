import QuebecLaw.WaterResourcesPreservation.Schedules

namespace QuebecLaw.WaterResourcesPreservation.Schedules

example : predecessorSectionRepealed True True 4 := ⟨trivial, trivial, by decide⟩
example : ¬ predecessorSectionRepealed True True 5 := fun h => h.2.2 rfl
example : ¬ predecessorSectionRepealed True False 4 := fun h => h.2.1

end QuebecLaw.WaterResourcesPreservation.Schedules
