import QuebecLaw.PrivateEducation.Schedules

namespace QuebecLaw.PrivateEducation.Schedules

example : ¬ originalConsolidationRepeals True True True 178 :=
  fun proof => proof.2.2.2 rfl

example : consolidationUpdateRepeals True True True (.wholeSection 153) :=
  ⟨trivial, trivial, trivial, by simp [updateListsTarget]⟩

example : consolidationUpdateRepeals True True True (.paragraph 171 1) :=
  ⟨trivial, trivial, trivial, by simp [updateListsTarget]⟩

example : ¬ consolidationUpdateRepeals True True True (.wholeSection 171) := by
  simp [consolidationUpdateRepeals, updateListsTarget]

example : ¬ consolidationUpdateRepeals True True True (.paragraph 177 2) := by
  simp [consolidationUpdateRepeals, updateListsTarget]

end QuebecLaw.PrivateEducation.Schedules
