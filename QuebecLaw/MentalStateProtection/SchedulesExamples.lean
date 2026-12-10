import QuebecLaw.MentalStateProtection.Schedules

namespace QuebecLaw.MentalStateProtection

example : ¬ scheduleRepealsSection True True 28 := by
  simp [scheduleRepealsSection, exceptedSections]

example : scheduleRepealsSection True True 1 := by
  simp [scheduleRepealsSection, exceptedSections]

example : ¬ contactMayBeRestricted (some .advocate) True True True := by
  simp [contactMayBeRestricted]

example : ¬ reportTimingSatisfied True False := by simp [reportTimingSatisfied]

end QuebecLaw.MentalStateProtection
