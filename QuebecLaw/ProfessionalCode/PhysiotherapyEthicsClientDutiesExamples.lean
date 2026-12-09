import QuebecLaw.ProfessionalCode.PhysiotherapyEthicsClientDuties

namespace QuebecLaw.ProfessionalCode.PhysiotherapyEthicsClientDuties

example : ¬ priorConsent True True True True True True False := by
  simp [priorConsent]

example : priorConsent True True True True True False False := by
  simp [priorConsent]

example : ¬ cessationSafeguards True True False := by
  simp [cessationSafeguards]

example : ¬ relatedPersonTreatmentRestriction True True False := by
  simp [relatedPersonTreatmentRestriction]

example : secrecyRelease False False True := by simp [secrecyRelease]

example : ¬ secrecyRelease False False False := by simp [secrecyRelease]

end QuebecLaw.ProfessionalCode.PhysiotherapyEthicsClientDuties
