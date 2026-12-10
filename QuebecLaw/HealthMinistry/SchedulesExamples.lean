import QuebecLaw.HealthMinistry.Schedules

namespace QuebecLaw.HealthMinistry

example : scheduleRepealsPreviousChapter True True := by simp [scheduleRepealsPreviousChapter]

example : ¬ scheduleRepealsPreviousChapter False True := by simp [scheduleRepealsPreviousChapter]

end QuebecLaw.HealthMinistry
