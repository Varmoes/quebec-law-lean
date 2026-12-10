import QuebecLaw.InformationResourcesGovernance.Provisions001To034

namespace QuebecLaw.InformationResourcesGovernance.Provisions001To034

private def verified : Context := ⟨fun _ => True⟩

example : ¬ governmentEnterpriseSecurityMeasuresMayExtend verified True True False True := by
  simp [governmentEnterpriseSecurityMeasuresMayExtend]
example : ¬ interBodySecurityCommunicationPermitted verified True False True := by
  simp [interBodySecurityCommunicationPermitted]
example : ¬ bodyMustUseMinisterCybersecurityServices verified True False True True := by
  simp [bodyMustUseMinisterCybersecurityServices]
example : urgentRemovalOrderAuthorityAvailable verified True True True False False True True := by
  simp [urgentRemovalOrderAuthorityAvailable, verified]
example : ¬ urgentRemovalOrderAuthorityAvailable verified True True False True False True True := by
  simp [urgentRemovalOrderAuthorityAvailable]
example : ¬ urgentRemovalOrderAuthorityAvailable verified True True True False False True False := by
  simp [urgentRemovalOrderAuthorityAvailable]
example : priorityPortfolioProposalTimely verified True 60 := by
  simp [priorityPortfolioProposalTimely, verified]
example : ¬ priorityPortfolioProposalTimely verified True 61 := by
  simp [priorityPortfolioProposalTimely]
example : ¬ governmentDigitalDataDefinitionMet verified True False True := by
  simp [governmentDigitalDataDefinitionMet]
example : ¬ governmentDigitalDataValorization verified True True True True := by
  simp [governmentDigitalDataValorization]
example : ¬ priorityPortfolioDirectiveBinding ⟨fun _ => False⟩ True True True := by
  simp [priorityPortfolioDirectiveBinding]

end QuebecLaw.InformationResourcesGovernance.Provisions001To034
