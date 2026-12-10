import QuebecLaw.ForestryArchive.Schedules

namespace QuebecLaw.ForestryArchive

example : ¬ repealScheduleApplies .timberDriving 67 True True True False := by
  simp [repealScheduleApplies, RepealSchedule.repealsSection]

example : ¬ repealScheduleApplies .privateForestryCredit 72 True True True False := by
  simp [repealScheduleApplies, RepealSchedule.repealsSection]

example : repealScheduleApplies .forestryCredit 49 True True True False := by
  simp [repealScheduleApplies, RepealSchedule.repealsSection]

example : ¬ repealScheduleApplies .forestryCredit 49 True True True True := by
  simp [repealScheduleApplies, RepealSchedule.repealsSection]

example : ¬ repealScheduleApplies .forestryMerit 14 True True True False := by
  simp [repealScheduleApplies, RepealSchedule.repealsSection]

example : repealScheduleApplies .forestryCorporation 35 True True True False := by
  simp [repealScheduleApplies, RepealSchedule.repealsSection]

example : ¬ repealScheduleApplies .forestryCorporation 34 True True True False := by
  simp [repealScheduleApplies, RepealSchedule.repealsSection]

example : ¬ forestryCorporationSection11aRepealed True True False := by
  simp [forestryCorporationSection11aRepealed]

example : timberDrivingMemorandumCoreComplies True True True True 240 12 20 := by
  simp [timberDrivingMemorandumCoreComplies]

end QuebecLaw.ForestryArchive
