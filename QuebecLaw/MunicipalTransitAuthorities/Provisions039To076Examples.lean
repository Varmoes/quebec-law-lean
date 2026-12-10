import QuebecLaw.MunicipalTransitAuthorities.Provisions039To076

namespace QuebecLaw.MunicipalTransitAuthorities.Provisions039To076

example : ¬ historicalTransitPublicTenderRequired 20011231 True True True 25000 := by
  simp [historicalTransitPublicTenderRequired, historicallyApplicable]
example : historicalTransitPublicTenderRequired 20011230 True True True 25000 := by
  simp [historicalTransitPublicTenderRequired, historicallyApplicable]
example : ¬ historicalInvitedTenderSatisfied 20011230 True True 5000 2 := by
  simp [historicalInvitedTenderSatisfied, historicallyApplicable]
example : historicalInvitedTenderSatisfied 20011230 True True 5001 2 := by
  simp [historicalInvitedTenderSatisfied, historicallyApplicable]
example : transitPlansApprovalSatisfied 20011230 True True True 6 9 := by
  simp [transitPlansApprovalSatisfied, historicallyApplicable]
example : ¬ transitPlansApprovalSatisfied 20011230 True True True 5 9 := by
  simp [transitPlansApprovalSatisfied, historicallyApplicable]

end QuebecLaw.MunicipalTransitAuthorities.Provisions039To076
