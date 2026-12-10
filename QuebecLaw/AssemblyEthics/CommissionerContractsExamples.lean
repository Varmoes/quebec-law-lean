import QuebecLaw.AssemblyEthics.CommissionerContracts

namespace QuebecLaw.AssemblyEthics.CommissionerContracts

private def approvalDay : Applicability := ⟨True, 20251009⟩

private theorem approvalApplies : approvalDay.verified := ⟨trivial, by decide⟩

example : publicTenderRequiredByThreshold approvalDay True true 5000000 :=
  ⟨approvalApplies, trivial, by decide⟩

example : ¬ publicTenderRequiredByThreshold approvalDay True false 5000000 :=
  fun h => (by decide : ¬ publicTenderThresholdCents false ≤ 5000000) h.2.2

example : aboveThresholdDirectAward approvalDay True true 5000000
    .tenderContraryToPublicInterest True True 15 :=
  ⟨approvalApplies, trivial, by decide, trivial, fun _ => ⟨trivial, by decide⟩⟩

example : ¬ aboveThresholdDirectAward approvalDay True true 5000000
    .tenderContraryToPublicInterest True True 14 :=
  fun h => (by decide : ¬ 15 ≤ 14) (h.2.2.2.2 rfl).2

example : aboveThresholdDirectAward approvalDay True false 10000000
    .exclusiveSupplier True False 0 :=
  ⟨approvalApplies, trivial, by decide, trivial, fun h => nomatch h⟩

example : lawyerOrNotaryHourlyRateAllowed approvalDay True True False
    .sixThroughTenYears 30000 :=
  ⟨approvalApplies, trivial, trivial, Or.inl (by decide)⟩

example : ¬ lawyerOrNotaryHourlyRateAllowed approvalDay True True False
    .belowSixYears 30000 :=
  fun h => h.2.2.2.elim (by decide) id

example : closedContractDisclosureRequired approvalDay True 2500000 False :=
  ⟨approvalApplies, trivial, by decide, id⟩

example : ¬ closedContractDisclosureException approvalDay True False False :=
  fun h => h.2.2.elim id id

example : priorCommissionerContractsRegulationReplaced approvalDay True :=
  ⟨approvalApplies, trivial⟩

example : ¬ priorCommissionerContractsRegulationReplaced ⟨True, 20251008⟩ True :=
  fun h => (by decide : ¬ 20251009 ≤ 20251008) h.1.2

end QuebecLaw.AssemblyEthics.CommissionerContracts
