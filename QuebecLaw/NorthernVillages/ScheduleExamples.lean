import QuebecLaw.NorthernVillages.Schedule

namespace QuebecLaw.NorthernVillages.Schedule

example : predecessorChapterVersionDate = 19790601 := rfl

example : section251FourthParagraphVersionDate = 19811231 := rfl

example : predecessorChapterRepealApplies True False := ⟨trivial, id⟩

example : ¬ predecessorChapterRepealApplies True True := fun h => h.2 trivial

example : ¬ predecessorChapterRepealApplies False False := fun h => h.1

example : section251FourthParagraphRepealApplies True := trivial

example : ¬ section251FourthParagraphRepealApplies False := id

end QuebecLaw.NorthernVillages.Schedule
