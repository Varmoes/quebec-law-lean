import QuebecLaw.Expropriation.Provisions127To188

namespace QuebecLaw.Expropriation.Provisions127To188

example : expropriationCostsTaxationContestTimely 30 True :=
  ⟨by decide, True.intro⟩

example : ¬ expropriationCostsTaxationContestTimely 31 True :=
  fun h => (by decide : ¬ (31 ≤ 30)) h.1

example : reconveyanceMarketValueDate 48 = 48 := rfl

example : reserveEffectiveDate 42 = 42 := rfl

example : reserveDurationYears = 4 := rfl

example : ¬ reserveOpposableToCoveredOccupant False :=
  fun h => h

example : reserveExpiryDay (some 95) (some 87) 100 = 87 := rfl

example : undergroundVolumeOwnershipTransferApplies 15 True True :=
  ⟨by decide, True.intro, True.intro⟩

example : ¬ undergroundVolumeOwnershipTransferApplies 14 True True :=
  fun h => (by decide : ¬ (15 ≤ 14)) h.1

example : ¬ homologationDecisionAppealAvailable :=
  fun h => h

end QuebecLaw.Expropriation.Provisions127To188
