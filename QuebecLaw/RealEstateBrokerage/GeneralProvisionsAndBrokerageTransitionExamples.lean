import QuebecLaw.RealEstateBrokerage.GeneralProvisionsAndBrokerageTransition

open QuebecLaw.RealEstateBrokerage.GeneralProvisionsAndBrokerageTransition

example : ¬ goodFaithProceedingsBar True True False := by
  simp [goodFaithProceedingsBar]

example : ¬ coveredEvidenceInadmissible True True True True := by
  simp [coveredEvidenceInadmissible]

example : organizationTransitionDate 20100501 := by
  simp [organizationTransitionDate]

example : ¬ legacyMortgageLicenceEntitlement True False True := by
  simp [legacyMortgageLicenceEntitlement]

example : organizationBecomesParty True := by
  simp [organizationBecomesParty]

example : ¬ subdelegationAllowed True True False := by
  simp [subdelegationAllowed]

example : ¬ legacyInvestigationUsesOpeningLaw .french 20100430 True := by
  simp [legacyInvestigationUsesOpeningLaw, withinAprilTransition]

example : legacyInvestigationUsesOpeningLaw .english 20100430 True := by
  simp [legacyInvestigationUsesOpeningLaw, withinAprilTransition]
