import QuebecLaw.Interpretation.OrdersInCouncil

namespace QuebecLaw.Interpretation

example : section22ClerkMustSupplyCopy true true = true := by decide
example : section22ClerkMustSupplyCopy true false = false := by decide
example : section22ClerkMustSupplyCopy false true = false := by decide

end QuebecLaw.Interpretation
