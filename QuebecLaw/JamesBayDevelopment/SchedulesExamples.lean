import QuebecLaw.JamesBayDevelopment.Schedules

namespace QuebecLaw.JamesBayDevelopment.Schedules

example : withinStatedLatitudeBounds (49 * 60) := by
  unfold withinStatedLatitudeBounds southernBoundaryArcMinutesNorth northernBoundaryArcMinutesNorth
  decide

example : ¬ withinStatedLatitudeBounds (56 * 60) := by
  unfold withinStatedLatitudeBounds southernBoundaryArcMinutesNorth northernBoundaryArcMinutesNorth
  decide

example : ¬ withinScheduleTerritory (52 * 60) True False := fun h => h.2.2

example : formerChapterD8VersionDate = 20020401 := rfl

example : formerChapterD8RepealTriggered True := trivial

example : ¬ formerChapterD8RepealTriggered False := id

end QuebecLaw.JamesBayDevelopment.Schedules
