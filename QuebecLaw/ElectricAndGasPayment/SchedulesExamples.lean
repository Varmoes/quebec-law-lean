import QuebecLaw.ElectricAndGasPayment.Schedules

namespace QuebecLaw.ElectricAndGasPayment.Schedules

example : provisionRepealedBySchedule ⟨True⟩ 2 True True := by
  simp [provisionRepealedBySchedule]

example : ¬ provisionRepealedBySchedule ⟨True⟩ 26 True True := by
  simp [provisionRepealedBySchedule]

end QuebecLaw.ElectricAndGasPayment.Schedules
