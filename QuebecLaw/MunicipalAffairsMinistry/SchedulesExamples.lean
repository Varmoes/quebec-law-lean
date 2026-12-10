import QuebecLaw.MunicipalAffairsMinistry.Schedules

namespace QuebecLaw.MunicipalAffairsMinistry.Schedules

example : scheduleAMunicipalBodies.length = 11 := rfl

example : isScheduleABody "Canton de Gore" := by
  unfold isScheduleABody
  decide

example : isScheduleABody "Communauté métropolitaine de Montréal" := by
  unfold isScheduleABody
  decide

example : ¬ isScheduleABody "Ville de Lavaltrie" := by
  unfold isScheduleABody
  decide

example : predecessorVersionDate = 19850301 := rfl

example : predecessorSectionRepealed 34 True := ⟨trivial, by decide⟩

example : ¬ predecessorSectionRepealed 35 True := fun h => h.2 rfl

example : ¬ predecessorSectionRepealed 34 False := fun h => h.1

end QuebecLaw.MunicipalAffairsMinistry.Schedules
