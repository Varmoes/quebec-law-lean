import QuebecLaw.GovernmentEmployeesRetirement.Provisions211To315

namespace QuebecLaw.GovernmentEmployeesRetirement.Provisions211To315

example : regulationRetroactiveWindow ⟨True⟩ 12 := by
  exact ⟨True.intro, by decide⟩

example : ¬ regulationRetroactiveWindow ⟨True⟩ 13 := by
  intro h
  exact (by decide : ¬ 13 ≤ 12) h.2

example : ¬ regulationRetroactiveWindow ⟨False⟩ 12 := by
  intro h
  exact h.1

example : pensionAfterMembershipEnds ⟨True⟩ 55 180 True True True := by
  exact ⟨True.intro, True.intro, True.intro, by decide, True.intro, by decide⟩

example : annualServiceCredit ⟨True⟩ 50000 40000 720 := by
  exact ⟨True.intro, by decide⟩

example : lateCreditIncrease ⟨True⟩ 12 1000 1090 := by
  exact ⟨True.intro, by decide⟩

example : collegeContributionRepaymentInterest ⟨True⟩ 400 429 1 := by
  exact ⟨True.intro, by decide⟩

example : ¬ legalAidServiceCredit ⟨True⟩ True True True True := by
  intro h
  exact h.2.2.2.2 True.intro

example : extensionWritingDeadline ⟨True⟩ True True 7 := by
  exact ⟨True.intro, True.intro, True.intro, by decide⟩

example : ¬ extensionWritingDeadline ⟨True⟩ True True 6 := by
  intro h
  exact (by decide : ¬ (6 : Std.Internal.Rat) < 6) h.2.2.2

example : equalActuarialShares ⟨True⟩ 5 4 3 2 0 7 7 := by
  exact ⟨True.intro, by decide, by decide⟩

example : ¬ redemptionBalanceDeadline ⟨True⟩ True 31 := by
  intro h
  exact (by decide : ¬ 31 ≤ 30) h.2.2

example : policeRedemptionServiceOrder ⟨True⟩ True 100 100 := by
  exact ⟨True.intro, True.intro, rfl⟩

end QuebecLaw.GovernmentEmployeesRetirement.Provisions211To315
