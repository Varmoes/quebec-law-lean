import QuebecLaw.SustainableForestDevelopment.Provisions070To138

namespace QuebecLaw.SustainableForestDevelopment.Provisions070To138

example : ¬ inspectionIdentityCompliant True True False := by simp [inspectionIdentityCompliant]
example : ¬ forestActivityOrderEffective True True False := by simp [forestActivityOrderEffective]
example : sugarBushPermitExpiry 2020 = (2025, 12, 31) := by rfl
example : ¬ sugarBushAreaIncreaseAvailable True True 89 2 := by simp [sugarBushAreaIncreaseAvailable]
example : sugarBushAreaIncreaseAvailable True True 90 2 := by simp [sugarBushAreaIncreaseAvailable]
example : ¬ ordinaryHarvestPermitApplicantEligible True False True := by
  simp [ordinaryHarvestPermitApplicantEligible]
example : ¬ annualOutboundTransferCompliant True True True 11 10 := by
  simp [annualOutboundTransferCompliant]
example : guaranteeOverdueInterestAccrues 30 True := by simp [guaranteeOverdueInterestAccrues]
example : ¬ holderResponsibleForHarvest True True := by simp [holderResponsibleForHarvest]
example : cancellationBlockedAfterTimelyPlan True 29 := by simp [cancellationBlockedAfterTimelyPlan]
example : ¬ cancellationBlockedAfterTimelyPlan True 30 := by simp [cancellationBlockedAfterTimelyPlan]

end QuebecLaw.SustainableForestDevelopment.Provisions070To138
