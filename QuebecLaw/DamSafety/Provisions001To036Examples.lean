import QuebecLaw.DamSafety.Provisions001To036

namespace QuebecLaw.DamSafety.Provisions001To036

example : damCapacityClassificationPredecisionComplies 15 True :=
  ⟨True.intro, by decide⟩

example : ¬ damCapacityClassificationContestTimely 31 True True :=
  fun h => (by decide : ¬ (31 ≤ 30)) h.2.2

example : highCapacityDamAuthorizationRequired True False False True :=
  ⟨True.intro, Or.inr (Or.inr True.intro)⟩

example : damTransferDeemedComplete 30 True True True :=
  ⟨True.intro, True.intro, by decide, True.intro⟩

example : ¬ highCapacityDamSafetyNotificationComplies True True True False :=
  fun h => (h True.intro).2 True.intro

example : ¬ highCapacityDamSafetyProgramEligibleForApproval 61 True True True :=
  fun h => (by decide : ¬ (61 ≤ 60)) h.2.2.2

end QuebecLaw.DamSafety.Provisions001To036
