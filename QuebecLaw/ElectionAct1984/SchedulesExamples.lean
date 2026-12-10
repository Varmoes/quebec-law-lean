import QuebecLaw.ElectionAct1984.Schedules

namespace QuebecLaw.ElectionAct1984.Schedules

example : calendarWithoutEnumeration True 36 28 27 24 :=
  ⟨trivial, by decide, by decide, rfl, rfl, rfl⟩

example : ¬ calendarWithoutEnumeration True 43 28 27 24 :=
  fun h => (by decide : ¬ 43 ≤ 42) h.2.2.1

example : calendarWithEnumeration True 53 40 35 30 :=
  ⟨trivial, by decide, by decide, rfl, rfl, rfl⟩

example : ¬ calendarWithEnumeration True 46 40 35 30 :=
  fun h => (by decide : ¬ 47 ≤ 46) h.2.1

example : ¬ pollStatement True True True False True := fun h => h.2.2.2.1

example : consolidationRepeals True True True 560 :=
  ⟨trivial, trivial, trivial, by decide, by decide⟩

example : ¬ consolidationRepeals True True True 561 := fun h => h.2.2.2.1 rfl

example : ¬ consolidationRepeals True True True 563 := fun h => h.2.2.2.2 rfl

end QuebecLaw.ElectionAct1984.Schedules
