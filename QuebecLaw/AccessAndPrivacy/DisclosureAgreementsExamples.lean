import QuebecLaw.AccessAndPrivacy.DisclosureAgreements

namespace QuebecLaw.AccessAndPrivacy.DisclosureAgreements

example : qualifyingGround ⟨True, False, True, False, False⟩ :=
  Or.inl ⟨trivial, Or.inr trivial⟩

example : ¬ qualifyingGround ⟨False, False, True, False, False⟩ := by
  simp [qualifyingGround]

example : ¬ assessmentSupportsRelease ⟨True, True, True, False⟩ := by
  simp [assessmentSupportsRelease]

example : agreementInForce 50 80 := by unfold agreementInForce; decide

example : ¬ agreementInForce 50 79 := by unfold agreementInForce; decide

end QuebecLaw.AccessAndPrivacy.DisclosureAgreements
