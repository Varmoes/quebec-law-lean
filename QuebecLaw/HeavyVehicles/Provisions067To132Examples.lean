import QuebecLaw.HeavyVehicles.Provisions067To132

namespace QuebecLaw.HeavyVehicles.Provisions067To132

example : highwaySafety295Reference false = 413 := by decide
example : highwaySafety295Reference true = 51913 := by decide
example : ¬ highwaySafetySectionRepealedBy97 413 False := by
  simp [highwaySafetySectionRepealedBy97]
example : highwaySafetySectionRepealedBy97 414 True := by
  simp [highwaySafetySectionRepealedBy97]
example : highwaySafety510Section413ReferencePresent true false = true := by decide
example : highwaySafety510Section413ReferencePresent true true = false := by decide

end QuebecLaw.HeavyVehicles.Provisions067To132
