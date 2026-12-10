import QuebecLaw.PensionStatutes.Schedules

namespace QuebecLaw.PensionStatutes.Schedules

example : ¬ consolidationRepeals True True True .historicalSupplemental 65 :=
  fun h => h.2.2.2 (by decide)

example : consolidationRepeals True True True .childcare 11 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : supplementalUpdateRepeals True True True .section244FirstParagraphSubparagraph7 :=
  ⟨trivial, trivial, trivial, trivial⟩

example : ¬ supplementalUpdateRepeals True True True (.wholeSection 244) :=
  fun h => (by decide : 244 ∉ [34, 35, 89, 107, 108, 109, 110]) h.2.2.2

example : teacherPremiumRate .beforeJuly1982 70 = some 37508 := rfl
example : teacherPremiumRate .fromJuly1982 80 = some 30561 := rfl
example : teacherPremiumRate .fromJuly1982 81 = none := rfl

end QuebecLaw.PensionStatutes.Schedules
