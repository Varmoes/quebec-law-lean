import QuebecLaw.HistoricalProvincialElections.Schedules

namespace QuebecLaw.HistoricalProvincialElections.Schedules

example : consolidationRepealsPredecessor True True True .otherUnit :=
  ⟨trivial, trivial, trivial, rfl⟩

example : ¬ consolidationRepealsPredecessor True True True .section256SecondParagraph :=
  fun h => (by decide : PredecessorUnit.section256SecondParagraph ≠ .otherUnit) h.2.2.2

example : ¬ consolidationRepealsPredecessor True True True .section311 :=
  fun h => (by decide : PredecessorUnit.section311 ≠ .otherUnit) h.2.2.2

example : ¬ consolidationRepealsPredecessor True True True .section314 :=
  fun h => (by decide : PredecessorUnit.section314 ≠ .otherUnit) h.2.2.2

example : ¬ consolidationRepealsPredecessor True True False .otherUnit :=
  fun h => h.2.2.1

example : successorReplacementApplies True True True :=
  ⟨trivial, trivial, trivial⟩

example : ¬ successorReplacementApplies True False True :=
  fun h => h.2.1

end QuebecLaw.HistoricalProvincialElections.Schedules
