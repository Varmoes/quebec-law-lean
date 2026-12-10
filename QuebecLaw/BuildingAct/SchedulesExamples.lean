import QuebecLaw.BuildingAct.Schedules

namespace QuebecLaw.BuildingAct

example : repealScheduleLists .march1986 301 none = false := by decide
example : repealScheduleLists .march1987 228 (some 2) = true := by decide
example : repealScheduleLists .march1987 228 none = false := by decide
example : repealScheduleLists .march1989 273 none = true := by decide
example : repealScheduleLists .march1992 194 (some 3) = false := by decide
example : repealScheduleLists .april2001 194 (some 3) = true := by decide
example : repealScheduleLists .march1992 291 (some 1) = true := by decide
example : repealScheduleLists .april2003 291 (some 2) = true := by decide
example : repealScheduleLists .march2005 38 none = true := by decide

example : ¬ repealScheduleApplies True True False .march2005 38 none := by
  simp [repealScheduleApplies]

end QuebecLaw.BuildingAct
