import QuebecLaw.QuebecPensionPlan.Provisions001To072

namespace QuebecLaw.QuebecPensionPlan.Provisions001To072

private def verified : Context := ⟨fun _ => True⟩

example : deemedQuebecEmployment verified True False False True :=
  ⟨trivial, trivial, Or.inr ⟨id, trivial⟩⟩

example : ¬ deemedQuebecEmployment verified False True True True := by
  intro h
  exact h.2.1

example : ¬ postAge72NoContribution verified 2026 2026 := by
  intro h
  exact (by decide : ¬ 2026 < 2026) h.2

example : postAge72NoContribution verified 2027 2026 :=
  ⟨trivial, by decide⟩

example : additionalMaximumPensionableEarnings verified 2024 68500 73200 :=
  ⟨trivial, by decide, by decide⟩

example : additionalMaximumPensionableEarnings verified 2025 71300 81200 :=
  ⟨trivial, by decide, by decide⟩

example : basicExemption verified 1966 5000 600 :=
  ⟨trivial, by decide, by decide⟩

example : basicExemption verified 1998 36900 3500 :=
  ⟨trivial, by decide, by decide⟩

example : ¬ basicExemption ⟨fun _ => False⟩ 1998 36900 3500 := by
  intro h
  exact h.1

end QuebecLaw.QuebecPensionPlan.Provisions001To072
