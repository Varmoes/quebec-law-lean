import QuebecLaw.AdministrativeJustice.RepealSchedule

namespace QuebecLaw.AdministrativeJustice.RepealSchedule

example : consolidationRepealApplies true true 200 = true := by decide
example : consolidationRepealApplies true true 201 = false := by decide
example : consolidationRepealApplies true false 200 = false := by decide
example : consolidationRepealApplies false true 200 = false := by decide

end QuebecLaw.AdministrativeJustice.RepealSchedule
