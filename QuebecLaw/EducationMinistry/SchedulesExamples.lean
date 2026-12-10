import QuebecLaw.EducationMinistry.Schedules

namespace QuebecLaw.EducationMinistry.Schedules

example : firstClauseRepealsPredecessorText True False True True :=
  ⟨True.intro, True.intro, True.intro, False.elim⟩

example : ¬ firstClauseRepealsPredecessorText True True True True :=
  fun h => h.2.2.2 True.intro

example : secondClauseRepealsPredecessorPreamble True True True :=
  ⟨True.intro, True.intro, True.intro⟩

example : ¬ secondClauseRepealsPredecessorPreamble True False True :=
  fun h => h.2.2

end QuebecLaw.EducationMinistry.Schedules
