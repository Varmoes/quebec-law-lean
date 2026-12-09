import QuebecLaw.AdministrativeJustice.TribunalAdministrationAndPanels

namespace QuebecLaw.AdministrativeJustice

example : administrativeTribunalSecondReplacement True True True := by
  simp [administrativeTribunalSecondReplacement]

example : ¬ administrativeTribunalConductRemovalAllowed True True True False True := by
  simp [administrativeTribunalConductRemovalAllowed]

example : administrativeTribunalOathRecipient true = .courtOfQuebecJudge := rfl

example : ¬ administrativeTribunalConflictingInterestProhibited True True True True := by
  simp [administrativeTribunalConflictingInterestProhibited]

example : administrativeTribunalExclusivityPermitsActivity .teaching True False False True := by
  simp [administrativeTribunalExclusivityPermitsActivity]

example : ¬ administrativeTribunalInquiryPowerAvailable True True := by
  simp [administrativeTribunalInquiryPowerAvailable]

example : conciliatorEthicsCodeEffectiveDay 100 (some 110) = 115 := rfl
example : conciliatorEthicsCodeEffectiveDay 100 (some 125) = 125 := rfl

example : ¬ administrativeTribunalEnlargedPanelAllowed 3 6 True True := by
  simp [administrativeTribunalEnlargedPanelAllowed]

example : ¬ administrativeTribunalMeritsSingleMemberAllowed True True True False True := by
  simp [administrativeTribunalMeritsSingleMemberAllowed]

example : ¬ administrativeTribunalAuthorityEligible .designatedMember False := by
  simp [administrativeTribunalAuthorityEligible]

end QuebecLaw.AdministrativeJustice
