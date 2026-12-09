import QuebecLaw.ProfessionalCode.SpeechAndAudiologyProfessionalEthics

namespace QuebecLaw.ProfessionalCode.SpeechAndAudiologyProfessionalEthics

example : ¬ identificationDuty True False := by simp [identificationDuty]
example : ¬ priorConsentGate False True True False := by simp [priorConsentGate]
example : priorConsentGate True False False False := by simp [priorConsentGate]
example : ¬ consultationOrReferralDuty True True False := by simp [consultationOrReferralDuty]
example : ¬ incidentNoticeAndDocumentation True True False True := by simp [incidentNoticeAndDocumentation]
example : ¬ authorizedDisclosureMinimum True True False True := by simp [authorizedDisclosureMinimum]
example : ¬ conflictAvoidance True True False := by simp [conflictAvoidance]

end QuebecLaw.ProfessionalCode.SpeechAndAudiologyProfessionalEthics
