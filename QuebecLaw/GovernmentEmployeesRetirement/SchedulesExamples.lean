import QuebecLaw.GovernmentEmployeesRetirement.Schedules

namespace QuebecLaw.GovernmentEmployeesRetirement.Schedules

example : annualExemptionPercent 2014 = some 29 := rfl
example : annualExemptionPercent 2026 = some 25 := rfl
example : annualWithholding (1 / 10) 1000 (1 / 4) 800 1 0 = 80 := by decide
example : fundReturnRateOn .french 20190531 = some 835 := by decide
example : fundReturnRateOn .english 20190531 = some 838 := by decide
example : fundReturnRateOn .english 20190601 = fundReturnRateOn .french 20190601 := by decide
example : externalIndexRateOn 20260601 = some 277 := by decide
example : externalIndexRateOn 20270601 = none := by decide

example : ¬ consolidationRepeals True True True 209 := fun h => h.2.2.2 (by decide)

end QuebecLaw.GovernmentEmployeesRetirement.Schedules
