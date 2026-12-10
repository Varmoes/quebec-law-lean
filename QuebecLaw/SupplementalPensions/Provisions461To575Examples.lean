import QuebecLaw.SupplementalPensions.Provisions461To575

namespace QuebecLaw.SupplementalPensions.Provisions461To575

example : agencyInsurerGuaranteeDeadline True True 2020 2030 := by
  unfold agencyInsurerGuaranteeDeadline
  decide

example : ¬ agencyInsurerGuaranteeDeadline True True 2020 2031 := by
  unfold agencyInsurerGuaranteeDeadline
  decide

example : ¬ agencyInsurerGuaranteeDeadline False True 2020 2030 := by
  unfold agencyInsurerGuaranteeDeadline
  decide

example : prorateInsufficientSurplus True 30 20 40 10 20 := by
  unfold prorateInsufficientSurplus
  decide

example : ¬ prorateInsufficientSurplus True 30 20 40 20 10 := by
  unfold prorateInsufficientSurplus
  decide

example : ordinaryAgencyContestDeadline True True True True 30 := by
  unfold ordinaryAgencyContestDeadline
  decide

example : ¬ ordinaryAgencyContestDeadline True True True True 31 := by
  unfold ordinaryAgencyContestDeadline
  decide

example : ¬ ordinaryFineRangeForSection257 True 499 := by
  unfold ordinaryFineRangeForSection257
  decide

example : ordinaryFineRangeForSection257 True 25000 := by
  unfold ordinaryFineRangeForSection257
  decide

example : corporateFineMultiplier True 500 1500 := by
  unfold corporateFineMultiplier
  decide

end QuebecLaw.SupplementalPensions.Provisions461To575
