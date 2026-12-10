import QuebecLaw.PerinatalBereavement.AwarenessDay

namespace QuebecLaw.PerinatalBereavement.AwarenessDay

example : isAwarenessDay True 10 15 :=
  ⟨trivial, rfl, rfl⟩

example : ¬ isAwarenessDay True 10 14 :=
  fun h => (by decide : 14 ≠ 15) h.2.2

example : ¬ isAwarenessDay True 11 15 :=
  fun h => (by decide : 11 ≠ 10) h.2.1

example : ¬ isAwarenessDay False 10 15 :=
  fun h => h.1

end QuebecLaw.PerinatalBereavement.AwarenessDay
