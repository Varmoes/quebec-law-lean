import QuebecLaw.ConstructionLabour.RepealSchedules

namespace QuebecLaw.ConstructionLabour.RepealSchedules

example : initialRepealApplies true true 60 = false := by decide
example : initialRepealApplies true true 62 = true := by decide
example : initialRepealApplies true false 62 = false := by decide
example : updatingRepealApplies true true ⟨"32d", ["1", "b1"]⟩ = true := by decide
example : updatingRepealApplies true true ⟨"2", ["4"]⟩ = false := by decide
example : updatingRepealApplies true false ⟨"2", ["3"]⟩ = false := by decide

end QuebecLaw.ConstructionLabour.RepealSchedules
