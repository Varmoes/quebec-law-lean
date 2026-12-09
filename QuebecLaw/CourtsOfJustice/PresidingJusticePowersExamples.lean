import QuebecLaw.CourtsOfJustice.PresidingJusticePowers

namespace QuebecLaw.CourtsOfJustice.PresidingJusticePowers

example : ¬ federalJusticePowerAvailable True False True False := by
  simp [federalJusticePowerAvailable]

example : ¬ federalJusticePowerAvailable True False False True := by
  simp [federalJusticePowerAvailable]

example : consentCommittalAvailable True True True True := by
  simp [consentCommittalAvailable]

example : ¬ consentCommittalAvailable True False True True := by
  simp [consentCommittalAvailable]

example : ¬ indictablePleaOnlyPowerAvailable True True True := by
  simp [indictablePleaOnlyPowerAvailable]

example : ¬ incidentalPowerAvailable True True := by
  simp [incidentalPowerAvailable]

example : suppletoryPowerAvailable True := by
  simp [suppletoryPowerAvailable]

end QuebecLaw.CourtsOfJustice.PresidingJusticePowers
