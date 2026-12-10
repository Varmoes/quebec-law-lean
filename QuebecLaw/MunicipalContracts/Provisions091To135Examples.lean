import QuebecLaw.MunicipalContracts.Provisions091To135

namespace QuebecLaw.MunicipalContracts.Provisions091To135

example : lowBidWrittenExplanationTimely True 5 := ⟨trivial, by decide⟩
example : singleTenderLowerPriceAgreementAvailable True True True True :=
  ⟨trivial, trivial, trivial, trivial⟩
example : ¬ promptPaymentExclusionClauseAbsolutelyNull False True False False := fun h => h.1
example : ¬ thirdPersonDecisionCanBeFiledForExecution False True True True False := fun h => h.1
example : baselineProcurementComplaintDeadlineGaps 10 4 := ⟨by decide, by decide⟩
example : ordinaryProcurementOffenceFineBounds false = (15000, 100000) := rfl
example : ¬ procurementProsecutionWithinTime 2 8 := fun h => (by decide : ¬ 8 ≤ 7) h.2

end QuebecLaw.MunicipalContracts.Provisions091To135
