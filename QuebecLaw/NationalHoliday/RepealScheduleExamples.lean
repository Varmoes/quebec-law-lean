import QuebecLaw.NationalHoliday.RepealSchedule

namespace QuebecLaw.NationalHoliday.RepealSchedule

example : initialRepealApplies true true 9 = true := by decide
example : initialRepealApplies true true 10 = false := by decide
example : initialRepealApplies true false 9 = false := by decide
example : initialRepealApplies false true 9 = false := by decide

end QuebecLaw.NationalHoliday.RepealSchedule
