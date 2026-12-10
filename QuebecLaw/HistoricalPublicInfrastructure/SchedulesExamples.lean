import QuebecLaw.HistoricalPublicInfrastructure.Schedules

namespace QuebecLaw.HistoricalPublicInfrastructure.Schedules

example : predecessorProvisionRepealed 2007 38 20080801 8 True := by
  simp [predecessorProvisionRepealed]

example : ¬ predecessorProvisionRepealed 2007 38 20080801 9 True := by
  simp [predecessorProvisionRepealed]

example : ¬ predecessorProvisionRepealed 2007 38 20080801 8 False := by
  simp [predecessorProvisionRepealed]

end QuebecLaw.HistoricalPublicInfrastructure.Schedules
