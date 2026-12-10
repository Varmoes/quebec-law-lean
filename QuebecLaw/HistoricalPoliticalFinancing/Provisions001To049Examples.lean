import QuebecLaw.HistoricalPoliticalFinancing.Provisions001To049

namespace QuebecLaw.HistoricalPoliticalFinancing.Provisions001To049

private def historical : Applicability := ⟨True, True⟩
private def unverified : Applicability := ⟨False, True⟩

example : smallPaymentExclusion historical 2500 True False False := by
  simp [smallPaymentExclusion, Applicability.verified, historical]
example : ¬ smallPaymentExclusion historical 2501 True False False := by
  simp [smallPaymentExclusion, Applicability.verified, historical]
example : ¬ smallPaymentExclusion unverified 2500 True False False := by
  simp [smallPaymentExclusion, Applicability.verified, unverified]
example : representativeAndDelegateLimits historical 1 1 True True := by
  simp [representativeAndDelegateLimits, Applicability.verified, historical]
example : ¬ representativeAndDelegateLimits historical 1 1 True False := by
  simp [representativeAndDelegateLimits, Applicability.verified, historical]
example : newPartyAuthorizationRoute historical 10 10 True True := by
  simp [newPartyAuthorizationRoute, Applicability.verified, historical]
example : ¬ newPartyAuthorizationRoute historical 10 9 True True := by
  simp [newPartyAuthorizationRoute, Applicability.verified, historical]
example : partyNameRefusal historical False True := by
  simp [partyNameRefusal, Applicability.verified, historical]

end QuebecLaw.HistoricalPoliticalFinancing.Provisions001To049
