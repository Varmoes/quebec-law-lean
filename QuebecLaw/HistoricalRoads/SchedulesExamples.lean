import QuebecLaw.HistoricalRoads.Schedules

namespace QuebecLaw.HistoricalRoads.Schedules

example : predecessorChapterRepealed True True := ⟨trivial, trivial⟩

example : ¬ predecessorChapterRepealed True False := fun h => h.2

example : ¬ predecessorChapterRepealed False True := fun h => h.1

end QuebecLaw.HistoricalRoads.Schedules
