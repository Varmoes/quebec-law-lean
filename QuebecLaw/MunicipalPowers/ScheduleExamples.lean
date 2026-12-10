import QuebecLaw.MunicipalPowers.Schedule

namespace QuebecLaw.MunicipalPowers.Schedule

example : predecessorChapterVersionDate = 20060301 := rfl
example : predecessorUpdateVersionDate = 20080801 := rfl
example : predecessorSectionRepealed 250 True := ⟨trivial, by decide⟩
example : ¬ predecessorSectionRepealed 251 True := fun h => h.2 rfl
example : predecessorUpdateSectionRepealed 237 True True := ⟨trivial, trivial, by decide⟩
example : ¬ predecessorUpdateSectionRepealed 237 True False := fun h => h.2.1
example : ¬ predecessorUpdateSectionRepealed 221 True True :=
  fun h => (by decide : ¬ 221 ∈ ([217, 218, 219, 220, 236, 237] : List Nat)) h.2.2

end QuebecLaw.MunicipalPowers.Schedule
