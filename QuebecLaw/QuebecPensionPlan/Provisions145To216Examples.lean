import QuebecLaw.QuebecPensionPlan.Provisions145To216

namespace QuebecLaw.QuebecPensionPlan.Provisions145To216

example : ordinaryRegulationCommencement ⟨True⟩ 3 5 5 := ⟨True.intro, rfl⟩

example : baseEarningsMinimum ⟨True⟩ 100 80 95 80 := ⟨True.intro, by decide⟩

example : formalPartitionEqualShares ⟨True⟩ 80 100 90 := ⟨True.intro, by decide⟩

example : judgmentApplicationDeemedDate ⟨True⟩ 20 10 20 := ⟨True.intro, rfl⟩

example : ¬ jointDeFactoWithdrawal ⟨True⟩ True 91 := by
  intro h
  exact (by decide : ¬ 91 ≤ 90) h.2.2

example : ¬ qualifiedContributorPensionBranches ⟨False⟩ True True True True := by
  intro h
  exact h.1

end QuebecLaw.QuebecPensionPlan.Provisions145To216
