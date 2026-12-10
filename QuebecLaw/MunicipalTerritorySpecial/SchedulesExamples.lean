import QuebecLaw.MunicipalTerritorySpecial.Schedules

namespace QuebecLaw.MunicipalTerritorySpecial.Schedules

example : predecessorRepealTriggered 1971 54 19771231 19 True false := by
  simp [predecessorRepealTriggered]

example : ¬ predecessorRepealTriggered 1971 54 19771231 22 True false := by
  simp [predecessorRepealTriggered]

example : ¬ predecessorRepealTriggered 1971 54 19771231 20 True true := by
  simp [predecessorRepealTriggered]

example : predecessorRepealTriggered 1971 54 19771231 20 True false := by
  simp [predecessorRepealTriggered]

end QuebecLaw.MunicipalTerritorySpecial.Schedules
