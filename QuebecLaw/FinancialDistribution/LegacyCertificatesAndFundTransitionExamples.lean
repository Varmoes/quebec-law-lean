import QuebecLaw.FinancialDistribution.LegacyCertificatesAndFundTransition

namespace QuebecLaw.FinancialDistribution.LegacyCertificatesAndFundTransition

example : certificateEffect .restrictedBrokerRepresentative = .correspondingWithPriorConditions :=
  rfl
example : legacySuspensionContinues True True := ⟨trivial, trivial⟩
example : ¬ legacyAgentReregistrationBar True False := And.right
example : bureauMayIssueEarly .restrictedCertificate 19990930 := by unfold bureauMayIssueEarly; decide
example : statutorySuccessor .damageAssociation = .damageInsuranceChamber := rfl
example : historicalClaimWindow 19990930 := ⟨by decide, Nat.le_refl _⟩
example : ¬ historicalClaimWindow 19991001 := fun h => (by decide : ¬ 19991001 ≤ 19990930) h.2
example : specialContributionRequired .damageBroker False True := trivial

end QuebecLaw.FinancialDistribution.LegacyCertificatesAndFundTransition
