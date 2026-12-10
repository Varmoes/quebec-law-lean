import QuebecLaw.MunicipalCode.Provisions1486To1530

namespace QuebecLaw.MunicipalCode.Provisions1486To1530

example : ¬ localSectorWorkingFundBylawGate True True True 11 :=
  fun h => (by decide : ¬ 11 ≤ 10) h.2.2.2
example : ¬ annualGeneralFundRepaymentRequired True True := fun h => h.2 trivial
example : ¬ regionalWorkingFundDecisionThreshold True 3 5 50 100 :=
  fun h => (by decide : ¬ 100 < 2 * 50) h.2.2.2.2
example : financialReserveApprovalRoute False False True := .inr ⟨id, trivial⟩
example : ¬ governmentTakingAuthorizationRequired True True := fun h => h.2 trivial
example : ¬ municipalPreemptionGate True True True False := fun h => h.2.1 trivial
example : ¬ municipalPreemptionGate True False False False := fun h => h.2.2.1
example : ¬ ownerAlienationNoticeRequired True True := fun h => h.2 trivial
example : preemptionPricePaymentTimely 60 := by
  unfold preemptionPricePaymentTimely
  decide
example : ¬ preemptionPricePaymentTimely 61 := by
  unfold preemptionPricePaymentTimely
  decide
example : ¬ municipalOwnershipApplicationBaseGate True True True False := fun h => h.2.2.2
example : ¬ realRightExtinguishedByMunicipalOwnershipJudgment True False True :=
  fun h => h.2 (.inr trivial)
example : extinguishedRightHolderEntitledToIndemnity True := trivial

end QuebecLaw.MunicipalCode.Provisions1486To1530
