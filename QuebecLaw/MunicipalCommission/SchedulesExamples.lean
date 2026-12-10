import QuebecLaw.MunicipalCommission.Schedules

namespace QuebecLaw.MunicipalCommission.Schedules

example : predecessorParagraphRepealed True True 90 1 :=
  ⟨trivial, trivial, fun h => (by decide : ¬ 1 = 2) h.2⟩

example : predecessorParagraphRepealed True True 91 2 :=
  ⟨trivial, trivial, fun h => (by decide : ¬ 91 = 90) h.1⟩

example : ¬ predecessorParagraphRepealed True True 90 2 :=
  fun h => h.2.2 ⟨rfl, rfl⟩

example : ¬ predecessorParagraphRepealed True False 90 1 :=
  fun h => h.2.1

end QuebecLaw.MunicipalCommission.Schedules
