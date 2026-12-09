import QuebecLaw.Police.OathsAndRepealSchedule

namespace QuebecLaw.Police.OathsAndRepealSchedule

example : officeOathPerformanceComplies true true true true false = false := by decide
example : officeOathBenefitPermitted true false = false := by decide
example : discretionOathDisclosurePermitted true false = false := by decide
example : discretionOathDisclosurePermitted true true = true := by decide
example : scheduleDOathPerformanceComplies true false true = false := by decide
example : initialRepealApplies true true 358 = false := by decide
example : initialRepealApplies true true 357 = true := by decide

end QuebecLaw.Police.OathsAndRepealSchedule
