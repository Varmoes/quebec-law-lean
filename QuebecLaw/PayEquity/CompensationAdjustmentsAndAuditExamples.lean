import QuebecLaw.PayEquity.CompensationAdjustmentsAndAudit

namespace QuebecLaw.PayEquity

example : ¬ gapValuationMethodAllowed .other False True False True := by
  simp [gapValuationMethodAllowed]

example : individualComparator true true = .averageSameValue := rfl
example : individualComparator false false = .proportionalClosestValue := rfl

example : ¬ excludedCompensationDifference .seniority True False := by
  simp [excludedCompensationDifference]

example : ¬ ordinaryAdjustmentSpread 5 True True := by simp [ordinaryAdjustmentSpread]
example : initialAdjustmentDueDay 49 100 101 = 101 := rfl
example : initialAdjustmentDueDay 50 100 101 = 100 := rfl

example : equityFollowUpDeadline 20 = 110 := rfl
example : auditAnchor 60 (some 70) = 60 := rfl
example : synchronizedAuditDeadline 100 [80, 95] = 80 := rfl

example : auditParticipationRequired .employerAlone False True := by
  simp [auditParticipationRequired]

example : ¬ auditParticipationTimely 20 79 := by simp [auditParticipationTimely]
example : auditAcceleratedBalanceDueDay 100 = 115 := rfl
example : auditRetentionEnd 300 (some 365) = 365 := rfl
example : restructuringControllingHeadcount 20 [30, 10] = 30 := rfl

end QuebecLaw.PayEquity
