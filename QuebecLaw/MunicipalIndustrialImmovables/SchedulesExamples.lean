import QuebecLaw.MunicipalIndustrialImmovables.Schedules

namespace QuebecLaw.MunicipalIndustrialImmovables.Schedules

example : predecessorSectionRepealed True True 20 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ predecessorSectionRepealed True True 21 :=
  fun h => h.2.2 rfl

example : ¬ predecessorSectionRepealed True False 20 := fun h => h.2.1

end QuebecLaw.MunicipalIndustrialImmovables.Schedules
