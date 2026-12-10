import QuebecLaw.MunicipalRemuneration.Schedules

namespace QuebecLaw.MunicipalRemuneration.Schedules

example : predecessorSectionRepealed True True 39 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : ¬ predecessorSectionRepealed True True 40 :=
  fun h => h.2.2.1 rfl

example : ¬ predecessorSectionRepealed True True 68 :=
  fun h => h.2.2.2 rfl

example : ¬ predecessorSectionRepealed True False 39 := fun h => h.2.1

end QuebecLaw.MunicipalRemuneration.Schedules
