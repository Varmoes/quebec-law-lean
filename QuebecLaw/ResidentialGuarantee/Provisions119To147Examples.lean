import QuebecLaw.ResidentialGuarantee.Provisions119To147

namespace QuebecLaw.ResidentialGuarantee.Provisions119To147

private def verified : Context := ⟨fun _ => True⟩
private def unverified : Context := ⟨fun _ => False⟩

example : mediationApplicationAvailable verified True True 30 := by
  simp [mediationApplicationAvailable, verified]

example : ¬ mediationApplicationAvailable verified True True 31 := by
  simp [mediationApplicationAvailable]

example : ¬ mediationSettlementBindsManager verified True True True True False := by
  simp [mediationSettlementBindsManager]

example : mediationCostsAllocated verified True False 90 30 30 30 := by
  unfold mediationCostsAllocated verified
  decide

example : ¬ arbitrationApplicantEligible verified .membership .beneficiary := by
  simp [arbitrationApplicantEligible]

example : hearingBeganOnTime verified .claim 30 := by
  simp [hearingBeganOnTime, disputeDeadline, verified]

example : ¬ hearingBeganOnTime verified .membership 16 := by
  simp [hearingBeganOnTime, disputeDeadline]

example : ¬ arbitrationAwardSentOnTime verified .membership True False 16 := by
  simp [arbitrationAwardSentOnTime, disputeDeadline]

example : arbitrationAwardSentOnTime verified .membership True True 16 := by
  simp [arbitrationAwardSentOnTime, disputeDeadline, verified]

example : arbitrationCostsAllocated verified .beneficiary True False 90 0 0 90 := by
  unfold arbitrationCostsAllocated verified
  decide

example : ¬ arbitrationAwardSubjectToForcedExecution unverified True := by
  simp [arbitrationAwardSubjectToForcedExecution, unverified]

end QuebecLaw.ResidentialGuarantee.Provisions119To147
