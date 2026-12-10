import QuebecLaw.PublicEducation.Schedules

namespace QuebecLaw.PublicEducation.Schedules

example : ¬ repealScheduleApplies .march1989 (.wholeSection 685) True True True := by
  simp [repealScheduleApplies, scheduleListsTarget]

example : repealScheduleApplies .march1990 (.paragraph 134 4) True True True :=
  ⟨trivial, trivial, trivial, by simp [scheduleListsTarget]⟩

example : ¬ repealScheduleApplies .march1990 (.paragraph 134 5) True True True := by
  simp [repealScheduleApplies, scheduleListsTarget]

example : repealScheduleApplies .april1998 (.wholeSection 523) True True True :=
  ⟨trivial, trivial, trivial, by simp [scheduleListsTarget]⟩

example : repealScheduleApplies .april1999 (.wholeSection 402) True True True :=
  ⟨trivial, trivial, trivial, by simp [scheduleListsTarget]⟩

example : ¬ repealScheduleApplies .april1999 (.wholeSection 402) True True False :=
  fun proof => proof.2.2.1

end QuebecLaw.PublicEducation.Schedules
