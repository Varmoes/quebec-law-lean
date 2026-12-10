import QuebecLaw.PharmacyAct.InsuranceFund

namespace QuebecLaw.PharmacyAct.InsuranceFund

example : fundSubscriptionRequired ⟨True, 20200331⟩ True := by
  simp [fundSubscriptionRequired, historicalRegulationApplies]

example : ¬ fundSubscriptionRequired ⟨True, 20200401⟩ True := by
  simp [fundSubscriptionRequired, historicalRegulationApplies]

example : ¬ fundSubscriptionRequired ⟨False, 20180101⟩ True := by
  simp [fundSubscriptionRequired, historicalRegulationApplies]

example : replacesEarlierInsuranceRegulation ⟨True, 20180101⟩ "1317-87" := by
  simp [replacesEarlierInsuranceRegulation, historicalRegulationApplies]

example : ¬ replacesEarlierInsuranceRegulation ⟨True, 20180101⟩ "2020-388" := by
  simp [replacesEarlierInsuranceRegulation, historicalRegulationApplies]

end QuebecLaw.PharmacyAct.InsuranceFund
