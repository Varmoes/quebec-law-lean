import QuebecLaw.MunicipalWorks.Schedules

namespace QuebecLaw.MunicipalWorks

example : repealScheduleApplies True True := by simp [repealScheduleApplies]
example : ¬ repealScheduleApplies True False := by simp [repealScheduleApplies]
example : ¬ repealScheduleApplies False True := by simp [repealScheduleApplies]

end QuebecLaw.MunicipalWorks
