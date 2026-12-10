import QuebecLaw.HistoricalMiningAct.Provisions241To300

namespace QuebecLaw.HistoricalMiningAct.Provisions241To300

private def verified : Context := ⟨fun _ => True⟩
private def unverified : Context := ⟨fun _ => False⟩

example : royaltyCompensation verified True True true 100 3 := by
  unfold royaltyCompensation verified
  decide

example : royaltyCompensation verified True True false 100 5 := by
  unfold royaltyCompensation verified
  decide

example : royaltyLossCarryforwardEligible verified True True 4 := by
  simp [royaltyLossCarryforwardEligible, verified]

example : ¬ royaltyLossCarryforwardEligible verified True True 5 := by
  simp [royaltyLossCarryforwardEligible]

example : exclusiveLicenceEntitlement verified True True True 180 := by
  simp [exclusiveLicenceEntitlement, verified]

example : ¬ exclusiveLicenceEntitlement verified True True True 181 := by
  simp [exclusiveLicenceEntitlement]

example : ¬ thirdPartySurfaceOwnershipPreserved verified True True 19370324 False := by
  simp [thirdPartySurfaceOwnershipPreserved]

example : ¬ waterworksConsiderationAllowed verified True 29 := by
  simp [waterworksConsiderationAllowed]

example : waterworksConsiderationAllowed verified True 30 := by
  simp [waterworksConsiderationAllowed, verified]

example : ¬ privateLandWorkPermissionMet unverified True True True False := by
  simp [privateLandWorkPermissionMet, unverified]

example : operationsNoticeTimely verified False True True 10 := by
  simp [operationsNoticeTimely, verified]

end QuebecLaw.HistoricalMiningAct.Provisions241To300
