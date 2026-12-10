import QuebecLaw.FinancialCooperatives.SecurityFundGovernance

namespace QuebecLaw.FinancialCooperatives.SecurityFundGovernance

example : ¬ mayReappointDirector 2 := by simp [mayReappointDirector]
example : boardHasQuorum 7 4 := by simp [boardHasQuorum]
example : ¬ boardDecisionHasMajority 4 2 := by simp [boardDecisionHasMajority]
example : changeResolutionEffectiveDate true false (some 20270101) = none := by decide
example : ¬ directorConflictDutiesCompliedWith True True True False := by
  simp [directorConflictDutiesCompliedWith]
example : ¬ fundPowerRequirementsMet .actAsProvisionalAdministrator True False True := by
  simp [fundPowerRequirementsMet]
example : fundPowerRequirementsMet .replaceFederationGuaranteeUnderSection187 True False True := by
  simp [fundPowerRequirementsMet]
example : ¬ fundInvestmentComplies True True False := by simp [fundInvestmentComplies]

end QuebecLaw.FinancialCooperatives.SecurityFundGovernance
