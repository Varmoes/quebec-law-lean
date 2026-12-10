import QuebecLaw.FinancialDistribution.DistributorProtectionAndOffences

open QuebecLaw.FinancialDistribution.DistributorProtectionAndOffences

example : ¬ distributorRescissionNoticeRequired True True := fun h => h.2 trivial

example : rescindSimultaneousInsurance 10 True True False :=
  ⟨trivial, trivial, by decide, id⟩

example : ¬ adhesionConfirmationCompliant True True True 31 := by
  simp [adhesionConfirmationCompliant]

example : ¬ unregisteredDirectOfferingOffence True True False True :=
  fun h => h.2.2 (Or.inr trivial)

example : ¬ refusalOfAlternativeInsuranceCompliant True False := fun h => h trivial

example : oversightOrFraudOffence False False False False True True :=
  Or.inr (Or.inr (Or.inr (Or.inr ⟨trivial, trivial⟩)))
