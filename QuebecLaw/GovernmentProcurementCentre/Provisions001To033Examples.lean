import QuebecLaw.GovernmentProcurementCentre.Provisions001To033

namespace QuebecLaw.GovernmentProcurementCentre.Provisions001To033

private def verified : Context := ⟨fun _ => True⟩
private def unverified : Context := ⟨fun _ => False⟩

example : ¬ alternateCentreNameFormalitiesMet verified True True False := by
  simp [alternateCentreNameFormalitiesMet]

example : ¬ bodyFallsWithinStatutoryDefinition verified True True False := by
  simp [bodyFallsWithinStatutoryDefinition]

example : ¬ exclusiveCentreUseRequired verified True True True True := by
  simp [exclusiveCentreUseRequired]

example : treasuryBoardChairOrderPrevails verified True := by
  simp [treasuryBoardChairOrderPrevails, verified]

example : ¬ centreLiabilityExonerationApplies verified True True False True := by
  simp [centreLiabilityExonerationApplies]

example : differentConditionsAuthorizationNotRequired verified True False True True := by
  simp [differentConditionsAuthorizationNotRequired, verified]

example : ¬ alternativeProcurementNoticeRequirementMet verified True True False := by
  simp [alternativeProcurementNoticeRequirementMet]

example : governanceCommitteeMeetingFrequencyMet verified True 3 := by
  simp [governanceCommitteeMeetingFrequencyMet, verified]

example : ¬ auditCommitteeCompositionComplies verified True True True True 2 := by
  simp [auditCommitteeCompositionComplies]

example : ¬ committeeInformationRequestWithinAuthority unverified True True True := by
  simp [committeeInformationRequestWithinAuthority, unverified]

end QuebecLaw.GovernmentProcurementCentre.Provisions001To033
