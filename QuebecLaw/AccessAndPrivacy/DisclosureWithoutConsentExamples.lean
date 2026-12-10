import QuebecLaw.AccessAndPrivacy.DisclosureWithoutConsent

namespace QuebecLaw.AccessAndPrivacy.DisclosureWithoutConsent

example : ¬ consentAuthorizesDisclosure True True False := by simp [consentAuthorizesDisclosure]

example : ¬ disclosureWithoutConsentAllowed (.statutoryEnforcement True True False) := by
  simp [disclosureWithoutConsentAllowed]

example : ¬ disclosureWithoutConsentAllowed (.incidentIdentity True True True True) := by
  simp [disclosureWithoutConsentAllowed]

example : section60RecordingRequired (.immediateEmergency True True True) True := by
  simp [section60RecordingRequired]

example : ¬ protectiveDisclosureAllowed True True True True True True False := by
  simp [protectiveDisclosureAllowed]

end QuebecLaw.AccessAndPrivacy.DisclosureWithoutConsent
