import QuebecLaw.TaxationAct.Provisions4231To4380

namespace QuebecLaw.TaxationAct.Provisions4231To4380

example : congregationTrustCreationDate ⟨True⟩ 19710101 19761231 :=
  ⟨True.intro, rfl⟩

example : promptPrincipalRepaymentException ⟨True⟩ True False False 60 :=
  ⟨True.intro, True.intro, by decide, id, id⟩

example : ¬ promptPrincipalRepaymentException ⟨True⟩ True False False 61 := by
  intro h
  exact (by decide : ¬ 61 ≤ 60) h.2.2.1

example : contingentExpenseLimit ⟨True⟩ 100 20 80 :=
  ⟨True.intro, by decide⟩

example : employeeTrustEmployerDeductionLimit ⟨True⟩ 180 100 80 :=
  ⟨True.intro, by decide⟩

example : ¬ deferredProfitSharingTrustExemption ⟨False⟩ True 0 := by
  intro h
  exact h.1

end QuebecLaw.TaxationAct.Provisions4231To4380
