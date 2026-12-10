import QuebecLaw.FinancialCooperatives.DesjardinsGroupGovernanceAndRecovery

namespace QuebecLaw.FinancialCooperatives.DesjardinsGroupGovernanceAndRecovery

example : holderResolutionApproved 2 3 := ⟨by decide, by decide, by decide⟩
example : ¬ holderResolutionApproved 0 0 := fun h => (by decide : ¬ 0 < 0) h.1
example : votingWeight none = 1 := rfl
example : creditUnionOversightRecipient none = .creditUnionBoard := rfl
example : creditUnionOversightRecipient (some .federation) = .federation := rfl
example : effectOfApprovedExchange true = .compelledTransferAtPar := rfl
example : recoveryOrderRequirementsMet True True False := ⟨trivial, Or.inl trivial⟩
example : recoveryEnds False True := Or.inr trivial
example : ¬ interventionAllowed .dissolveCreditUnion True False := And.right

end QuebecLaw.FinancialCooperatives.DesjardinsGroupGovernanceAndRecovery
