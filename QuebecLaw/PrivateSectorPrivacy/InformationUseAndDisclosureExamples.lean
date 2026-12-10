import QuebecLaw.PrivateSectorPrivacy.InformationUseAndDisclosure

namespace QuebecLaw.PrivateSectorPrivacy.InformationUseAndDisclosure

example : ¬ enterpriseUseAllowed False True True False .other := by
  simp [enterpriseUseAllowed, consentAllowsSensitiveAction, AdditionalUse.allowedWithoutConsent]

example : ¬ enterpriseUseAllowed False False False False (.consistentPurpose True True) := by
  simp [enterpriseUseAllowed, consentAllowsSensitiveAction, AdditionalUse.allowedWithoutConsent]

example : ¬ automatedDecisionProcessCompliant True True True True False := by
  simp [automatedDecisionProcessCompliant]

example : ¬ ConsentGiver.authorized (some 13) .subject := by simp [ConsentGiver.authorized]

example : ¬ legacyAgeDisclosureAllowed 50 40 True := by simp [legacyAgeDisclosureAllowed]

example : ¬ section18DisclosureAllowed .repealed10 True := by
  simp [section18DisclosureAllowed, Section18Ground.available]

example : ¬ researchAgreementEffective True 29 ⟨True, True, True, True, True, True, True, True⟩ := by
  simp [researchAgreementEffective]

example : ¬ dispositionAfterPurposeCompliant True False False True False := by
  simp [dispositionAfterPurposeCompliant]

end QuebecLaw.PrivateSectorPrivacy.InformationUseAndDisclosure
