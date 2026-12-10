import QuebecLaw.QuebecPensionPlan.Contributions013To024

namespace QuebecLaw.QuebecPensionPlan.Contributions013To024

example : meanMonthlyWages ⟨True⟩ [800, 900, 1000] 900 :=
  ⟨True.intro, by decide, by decide⟩

example : ¬ meanMonthlyWages ⟨True⟩ [] 0 := by
  intro h
  exact (by decide : ¬ ([] : List Std.Internal.Rat).length > 0) h.2.1

example : roundedMoneyAmount ⟨True⟩ 10 11 (1/2) :=
  ⟨True.intro, by decide, by decide, by decide⟩

example : roundedRatioThousandths ⟨True⟩ 999 5 1000 :=
  ⟨True.intro, by decide, by decide⟩

example : ¬ roundedRatioThousandths ⟨False⟩ 999 5 1000 := by
  intro h
  exact h.1

end QuebecLaw.QuebecPensionPlan.Contributions013To024
