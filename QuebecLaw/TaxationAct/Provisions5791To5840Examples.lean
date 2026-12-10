import QuebecLaw.TaxationAct.Provisions5791To5840

namespace QuebecLaw.TaxationAct.Provisions5791To5840

private def verified : Context := ⟨fun _ => True⟩

example : qualifiedContractWages verified True True 365 70000 2000 1000 60000 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : rescaledEmployeeAllocation verified True 800 4000 400 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : biotechnologyCreditRateBasisPoints 2027 true = 1050 := rfl
example : biotechnologyCreditRateBasisPoints 2027 false = 2100 := rfl

example : biotechnologyWageCredit verified True True True 2028 true 10000 1000 :=
  ⟨trivial, trivial, trivial, trivial, by decide⟩

end QuebecLaw.TaxationAct.Provisions5791To5840
