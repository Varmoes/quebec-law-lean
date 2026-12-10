import QuebecLaw.AccessAndPrivacy.ThirdPartyAndEnforcementRecords

namespace QuebecLaw.AccessAndPrivacy.ThirdPartyAndEnforcementRecords

example : thirdPartySecretRefusalRequired True False False False False := by
  simp [thirdPartySecretRefusalRequired]

example : ¬ thirdPartyHarmRefusalRequired True True False False False True := by
  simp [thirdPartyHarmRefusalRequired]

example : ¬ enforcementRefusalRequired False False True (fun _ => False) := by
  simp [enforcementRefusalRequired]

example : ¬ adjudicativeDecisionInformationPublic True True := by
  simp [adjudicativeDecisionInformationPublic]

end QuebecLaw.AccessAndPrivacy.ThirdPartyAndEnforcementRecords
