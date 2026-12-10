import QuebecLaw.EnvironmentMinistry.Provisions058To114

namespace QuebecLaw.EnvironmentMinistry.Provisions058To114

example : ¬ environmentFundMeasureEligible True True :=
  fun h => h.2 True.intro

example : ¬ environmentQualityRevenueCreditedToEnvironmentFund True False True :=
  fun h => h.2.2 True.intro

example : wetlandsCompensationAllocationComplies 85 True True True True :=
  fun _ => ⟨True.intro, fun _ => ⟨rfl, True.intro⟩⟩

example : ¬ wetlandsCompensationAllocationComplies 84 True True True True :=
  fun h => (by decide : (84 : Nat) ≠ 85) ((h True.intro).2 True.intro).1

example : ¬ blueFundDebitAuthorized True False True :=
  fun h => h.2.1

example : blueFundAnnualAuditComplies True True :=
  ⟨True.intro, True.intro⟩

end QuebecLaw.EnvironmentMinistry.Provisions058To114
