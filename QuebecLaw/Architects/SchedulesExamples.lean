import QuebecLaw.Architects.Schedules

namespace QuebecLaw.Architects.Schedules

example : ¬ repealScheduleRepealsSection 29 True True True :=
  fun h => h.2.2.2 (Or.inl ⟨by decide, by decide⟩)

example : ¬ repealScheduleRepealsSection 31 True True True :=
  fun h => h.2.2.2 (Or.inr rfl)

example : repealScheduleRepealsSection 30 True True True := by
  refine ⟨True.intro, True.intro, True.intro, ?_⟩
  unfold predecessorSectionExcepted
  decide

example : ¬ repealScheduleRepealsSection 30 True False True :=
  fun h => h.2.2.1

end QuebecLaw.Architects.Schedules
