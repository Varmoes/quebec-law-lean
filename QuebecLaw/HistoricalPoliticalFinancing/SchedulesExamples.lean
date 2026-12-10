import QuebecLaw.HistoricalPoliticalFinancing.Schedules

namespace QuebecLaw.HistoricalPoliticalFinancing.Schedules

example : originalConsolidationRepeals True True True 130 :=
  ⟨trivial, trivial, trivial, by decide, by decide, by decide⟩

example : ¬ originalConsolidationRepeals True True True 134 :=
  fun h => h.2.2.2.2.1 ⟨by decide, by decide⟩

example : juneUpdateRepeals True True True 39 (some 'd') :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ juneUpdateRepeals True True True 39 none :=
  fun h => (by decide : ¬ (39 ∈ ([2, 3, 33, 41, 54] : List Nat) ∨
    (39 = 39 ∧ (none : Option Char) = some 'd') ∨
    (43 ≤ 39 ∧ 39 ≤ 45) ∨ (49 ≤ 39 ∧ 39 ≤ 51) ∨
    (62 ≤ 39 ∧ 39 ≤ 122) ∨ (124 ≤ 39 ∧ 39 ≤ 129) ∨ (131 ≤ 39 ∧ 39 ≤ 133))) h.2.2.2

example : ¬ successorReplacementApplies True False True := fun h => h.2.1

end QuebecLaw.HistoricalPoliticalFinancing.Schedules
