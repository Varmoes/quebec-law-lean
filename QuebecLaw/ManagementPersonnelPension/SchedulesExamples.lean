import QuebecLaw.ManagementPersonnelPension.Schedules

namespace QuebecLaw.ManagementPersonnelPension.Schedules

example : fundReturnRateOn .french 20030801 = some (-309) := by decide
example : fundReturnRateOn .french 20260601 = some 754 := by decide
example : fundReturnRateOn .english 20260601 = none := by decide
example : fundReturnRateOn .english 20260531 = some 154 := by decide
example : externalIndexRateOn 20020630 = none := by decide
example : externalIndexRateOn 20020701 = some 534 := by decide
example : ¬ consolidationRepeals True True True 430 := fun h => h.2.2.2 rfl

end QuebecLaw.ManagementPersonnelPension.Schedules
