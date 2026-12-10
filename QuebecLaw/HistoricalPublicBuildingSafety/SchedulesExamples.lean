import QuebecLaw.HistoricalPublicBuildingSafety.Schedules

namespace QuebecLaw.HistoricalPublicBuildingSafety.Schedules

example : predecessorRepealedAtConsolidatedChapterCommencement True True True := by
  simp [predecessorRepealedAtConsolidatedChapterCommencement]

example : ¬ predecessorRepealedAtConsolidatedChapterCommencement True False True := by
  simp [predecessorRepealedAtConsolidatedChapterCommencement]

example : ¬ predecessorRepealedAtConsolidatedChapterCommencement True True False := by
  simp [predecessorRepealedAtConsolidatedChapterCommencement]

end QuebecLaw.HistoricalPublicBuildingSafety.Schedules
