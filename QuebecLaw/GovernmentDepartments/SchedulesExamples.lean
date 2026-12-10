import QuebecLaw.GovernmentDepartments.Schedules

namespace QuebecLaw.GovernmentDepartments.Schedules

example : repealsPredecessorChapter True True True :=
  ⟨True.intro, True.intro, True.intro⟩

example : ¬ repealsPredecessorChapter False True True :=
  fun h => h.2.1

example : ¬ repealsPredecessorChapter True False True :=
  fun h => h.2.2

example : ¬ repealsPredecessorChapter True True False :=
  fun h => h.1

end QuebecLaw.GovernmentDepartments.Schedules
