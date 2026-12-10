import QuebecLaw.ResidentialGuarantee.Provisions031To060

namespace QuebecLaw.ResidentialGuarantee.Provisions031To060

example : ¬ normalMaterialsOrForceMajeureExclusionApplies True True True := by
  simp [normalMaterialsOrForceMajeureExclusionApplies]

example : ¬ initiallyUnallocatedPrivatePortionCoverage True True 25 := by
  simp [initiallyUnallocatedPrivatePortionCoverage]

example : ¬ section27EscalationStageCompliant True True True 14 100 := by
  simp [section27EscalationStageCompliant]

example : guaranteeArbitrationReferralTimely True False True False 30 := by
  simp [guaranteeArbitrationReferralTimely]

example : ¬ guaranteeArbitrationReferralTimely True True True False 30 := by
  simp [guaranteeArbitrationReferralTimely]

example : beneficiaryLatenessCannotBeOpposed True False True True True := by
  simp [beneficiaryLatenessCannotBeOpposed]

example : ¬ beneficiaryLatenessCannotBeOpposed True True False True False := by
  simp [beneficiaryLatenessCannotBeOpposed]

example : ¬ planManagerBoardAppointmentCounts False 6 7 := by
  simp [planManagerBoardAppointmentCounts]

example : startupContributionMatches True true 7500000 := by
  simp [startupContributionMatches]

example : certificateAmountsAllocationsMatch True 100000 60000 30000 := by
  simp [certificateAmountsAllocationsMatch]

end QuebecLaw.ResidentialGuarantee.Provisions031To060
