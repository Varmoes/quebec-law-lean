import QuebecLaw.MentalStateProtection.Schedules

namespace QuebecLaw.MentalStateProtection

example : ¬ scheduleRepealsSection True True 28 := by
  simp [scheduleRepealsSection, exceptedSections]

example : scheduleRepealsSection True True 1 := by
  simp [scheduleRepealsSection, exceptedSections]

example : ¬ contactMayBeRestricted (some .advocate) True True True := by
  simp [contactMayBeRestricted]

example : ¬ reportTimingSatisfied True False := by simp [reportTimingSatisfied]

example : ¬ refusalMustBeRespected True False True False False := by
  simp [refusalMustBeRespected]

example : ¬ tribunalFilingMayBeHeard False True False := by
  simp [tribunalFilingMayBeHeard]

example : releaseRequired False True False False False := by simp [releaseRequired]

end QuebecLaw.MentalStateProtection
