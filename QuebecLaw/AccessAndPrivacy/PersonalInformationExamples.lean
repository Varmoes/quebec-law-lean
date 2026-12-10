import QuebecLaw.AccessAndPrivacy.PersonalInformation

namespace QuebecLaw.AccessAndPrivacy.PersonalInformation

example : ¬ consentingPersonAuthorized (some 13) .personConcerned := by
  simp [consentingPersonAuthorized]

example : consentingPersonAuthorized (some 14) .personConcerned := by
  simp [consentingPersonAuthorized]

example : ¬ consentEffective ⟨True, True, True, True, False, False, False, True⟩
    none .personConcerned := by
  simp [consentEffective]

example : ¬ section53ConfidentialityException False True True False := by
  simp [section53ConfidentialityException]

example : ¬ section57InformationPublic .serviceContractPartyOrTerms False True False := by
  simp [section57InformationPublic]

example : ¬ section57InformationPublic .publicBodyStaff False False True := by
  simp [section57InformationPublic]

example : ¬ informationPersonalDespiteSignature False True := by
  simp [informationPersonalDespiteSignature]

end QuebecLaw.AccessAndPrivacy.PersonalInformation
