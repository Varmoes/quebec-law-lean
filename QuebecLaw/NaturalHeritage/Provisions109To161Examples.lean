import QuebecLaw.NaturalHeritage.Provisions109To161

namespace QuebecLaw.NaturalHeritage.Provisions109To161

example : ¬ naturalHeritageThreatOrderCore 31 True True True :=
  fun h => (by decide : ¬ (31 ≤ 30)) h.2.2.2

example : naturalHeritagePersonDirectedOrderPriorProcessComplies 0 False True False :=
  Or.inr (Or.inl True.intro)

example : ¬ naturalHeritageOrderCostClaimNotSuspended True True False := by
  rintro ⟨_, h | h⟩
  · exact h True.intro
  · exact h

example : ¬ naturalHeritageReportingPenaltyGround False False False True := by
  rintro (h | h | ⟨h, _⟩) <;> exact h

example : naturalHeritageAdministrativePenaltyDollars .protectedAreaOrOrder false = 10000 := rfl

example : naturalHeritageOrdinaryFineBounds .requiredAuthorizationOrInformation true =
    (5000, 500000) := rfl

end QuebecLaw.NaturalHeritage.Provisions109To161
