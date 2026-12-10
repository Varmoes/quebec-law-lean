import QuebecLaw.HeavyVehicles.Schedules

open QuebecLaw.HeavyVehicles.Schedules

example : ¬ april1999VersionRepealed True True 109 (.paragraph 1) := by
  simp [april1999VersionRepealed]
example : april1999VersionRepealed True True 109 (.paragraph 2) := by
  simp [april1999VersionRepealed]
example : ¬ april1999VersionRepealed True True 183 .otherSectionText := by
  simp [april1999VersionRepealed]
example : april2000VersionRepealed True True 144 (.paragraph 11) := by
  simp [april2000VersionRepealed, wholeSectionsApril2000]
example : ¬ april2000VersionRepealed True True 144 (.paragraph 12) := by
  simp [april2000VersionRepealed, wholeSectionsApril2000]
example : april2001VersionRepealed True True 113 := by simp [april2001VersionRepealed]
