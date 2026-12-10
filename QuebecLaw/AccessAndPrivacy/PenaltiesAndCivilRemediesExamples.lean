import QuebecLaw.AccessAndPrivacy.PenaltiesAndCivilRemedies

namespace QuebecLaw.AccessAndPrivacy.PenaltiesAndCivilRemedies

example : applicableFineBounds (section159FineBounds false) true = (30000, 300000) := rfl

example : ¬ unauthorizedIdentificationConduct True True True False := by
  simp [unauthorizedIdentificationConduct]

example : unauthorizedIdentificationConduct True False True True := by
  simp [unauthorizedIdentificationConduct]

example : ¬ mustAnnulDecision True True True := by
  simp [mustAnnulDecision]

example : punitiveDamagesAwardRequired True True False True := by
  simp [punitiveDamagesAwardRequired]

example : ¬ prevailsOverSubsequentAct True True True := by
  simp [prevailsOverSubsequentAct]

end QuebecLaw.AccessAndPrivacy.PenaltiesAndCivilRemedies
