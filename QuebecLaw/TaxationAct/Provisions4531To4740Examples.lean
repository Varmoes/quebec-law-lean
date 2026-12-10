import QuebecLaw.TaxationAct.Provisions4531To4740

namespace QuebecLaw.TaxationAct.Provisions4531To4740

example : singleAnnualDesignatedAmount ⟨True⟩ 1 True 800 500 500 :=
  ⟨True.intro, rfl, True.intro, by decide⟩

example : rrifOrdinaryMinimumFormula ⟨True⟩ false 100000 (4/100) 250 4250 :=
  ⟨True.intro, by decide⟩

example : rrif2020ReducedMinimum ⟨True⟩ 1000 750 :=
  ⟨True.intro, by decide⟩

example : ¬ pensionTransferBranch0011 ⟨True⟩ True True True True := by
  intro h
  exact h.2.2.1 True.intro

example : pooledDeathDistributionWithoutSuccessor ⟨True⟩ True False 1000 250 750 :=
  ⟨True.intro, True.intro, id, by decide⟩

example : ¬ qualifiedPensionTransferTaxNeutrality ⟨False⟩ True False False := by
  intro h
  exact h.1

end QuebecLaw.TaxationAct.Provisions4531To4740
