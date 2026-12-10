import QuebecLaw.MetropolitanTransportAgency.Provisions125To185

namespace QuebecLaw.MetropolitanTransportAgency.Provisions125To185

example : agencySucceedsToTrainContract ⟨True⟩ True 19960101 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ suburbanAssetTitleTransfers ⟨True⟩ True False := fun h => h.2.2

example : revenueAllocationBasisApplies ⟨True⟩ 1997 .residenceAndUtilization :=
  ⟨trivial, rfl⟩

example : strategicPlanDeadlineMet ⟨True⟩ .communityTransmission 20021115 :=
  ⟨trivial, by decide⟩

example : surplusAllotmentWithinCap ⟨True⟩ 2000 1500000 :=
  ⟨trivial, 1500000, rfl, by decide⟩

example : municipalCompensationAmountMatches ⟨True⟩ 1999 350000 :=
  ⟨trivial, rfl⟩

example : ¬ scheduleBFaresApply ⟨True⟩ True 19960303 := fun h => h.2.2 trivial

example : ¬ ministerMayAcquirePropertyForState ⟨False⟩ True True := fun h => h.1

end QuebecLaw.MetropolitanTransportAgency.Provisions125To185
