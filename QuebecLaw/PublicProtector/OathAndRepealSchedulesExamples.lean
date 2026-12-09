import QuebecLaw.PublicProtector.OathAndRepealSchedules

namespace QuebecLaw.PublicProtector.OathAndRepealSchedules

example : performanceMatchesOath true false true = false := by decide
example : benefitConsistentWithOath true false = false := by decide
example : disclosureConsistentWithOath true true = true := by decide
example : initialRepealApplies true true 37 = false := by decide
example : initialRepealApplies true true 42 = false := by decide
example : initialRepealApplies true true 43 = true := by decide

end QuebecLaw.PublicProtector.OathAndRepealSchedules
