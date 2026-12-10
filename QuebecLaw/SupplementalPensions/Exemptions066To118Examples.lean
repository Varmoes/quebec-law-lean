import QuebecLaw.SupplementalPensions.Exemptions066To118

namespace QuebecLaw.SupplementalPensions.Exemptions066To118

example : valuationDeemedMembershipEnd ⟨True⟩ True 10 10 :=
  ⟨True.intro, True.intro, rfl⟩

example : memberFundedIndexationBounds ⟨True⟩ (6/100) (4/100) :=
  ⟨True.intro, by decide⟩

example : unrepresentedConsentThreshold ⟨True⟩ 100 29 :=
  ⟨True.intro, by decide, by decide, by decide⟩

example : ¬ unrepresentedConsentThreshold ⟨True⟩ 100 30 := by
  intro h
  exact (by decide : ¬ 100 * 30 < 30 * 100) h.2.2.2

example : requiredActiveMemberContribution ⟨True⟩ 125 100 25 :=
  ⟨True.intro, by decide⟩

example : ¬ initialRegistrationFinancialTests ⟨False⟩ True True := by
  intro h
  exact h.1

end QuebecLaw.SupplementalPensions.Exemptions066To118
