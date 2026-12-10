import QuebecLaw.FinancialDistribution.AuthorityBulletinsAndRulemaking

open QuebecLaw.FinancialDistribution.AuthorityBulletinsAndRulemaking

example : approvalBody .s203Paragraph2 = .government := rfl

example : approvalBody .other = .minister := rfl

example : ¬ substituteMakerAllowed .s278 .minister True := by
  simp [substituteMakerAllowed, approvalBody]

example : ¬ draftWaitingPeriodSatisfied 29 := by simp [draftWaitingPeriodSatisfied]

example : renewalOrReplacementCompliant 30 1 False True True :=
  ⟨by decide, Or.inr ⟨trivial, by decide, trivial⟩⟩

example : ¬ renewalOrReplacementCompliant 29 1 True True True := by
  simp [renewalOrReplacementCompliant]

example : ¬ representativeEntryRulemakingAllowed .financialPlannerDevelopment False True :=
  id
