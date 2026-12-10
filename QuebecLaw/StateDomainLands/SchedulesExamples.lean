import QuebecLaw.StateDomainLands.Schedules

namespace QuebecLaw.StateDomainLands.Schedules

example : (⟨"Campbell", "Sud-Est", 40⟩ : SurveyLot) ∈ scheduleIExamplesOfWholeLots := by decide

example : (⟨"De Calonne", "I", 33⟩ : SurveyLot) ∈ scheduleIIExamplesOfWholeLots := by decide

example : ¬ (⟨"De Calonne", "I", 34⟩ : SurveyLot) ∈ scheduleIIExamplesOfWholeLots := by decide

example : scheduleIReserveInitiallyRetained True True := ⟨trivial, trivial⟩

example : scheduleIIRightOfWayApplies False True True False := ⟨.inr trivial, trivial, id⟩

example : ¬ scheduleIIRightOfWayApplies True False True True := fun h => h.2.2 trivial

example : scheduleIIRiparianStripDepthMetres = 10 := rfl

example : sourceChapterVersionDate = 19870901 := rfl

example : predecessorSectionRepealed 75 True := ⟨trivial, by decide, by decide⟩

example : ¬ predecessorSectionRepealed 76 True := fun h => h.2.1 rfl

example : ¬ predecessorSectionRepealed 99 True := fun h => h.2.2 rfl

end QuebecLaw.StateDomainLands.Schedules
