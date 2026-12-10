import QuebecLaw.AccessAndPrivacy.AuthorizedCommunications

namespace QuebecLaw.AccessAndPrivacy.AuthorizedCommunications

example : actApplicationReleaseAuthorized True True := ⟨trivial, trivial⟩

example : ¬ entrustedReleaseAuthorized ⟨True, True, False, False, True, False, True, False⟩ := by
  unfold entrustedReleaseAuthorized
  decide

example : entrustedReleaseAuthorized ⟨True, True, True, False, False, True, False, True⟩ := by
  unfold entrustedReleaseAuthorized
  decide

example : ¬ researchPrivacyAssessmentSupportsRelease ⟨True, True, False, True, True⟩ := by
  unfold researchPrivacyAssessmentSupportsRelease
  decide

example : ¬ researchAgreementInForce True 29 := by
  unfold researchAgreementInForce
  decide

example : researchAgreementInForce True 30 := by
  unfold researchAgreementInForce
  decide

example : ¬ communicationMustBeRegistered .section67 True := by
  unfold communicationMustBeRegistered
  decide

example : ¬ secondaryUseEntryConforms True True True False := by
  unfold secondaryUseEntryConforms
  decide

example : ¬ registerAccessAvailable True True := by
  unfold registerAccessAvailable
  decide

end QuebecLaw.AccessAndPrivacy.AuthorizedCommunications
