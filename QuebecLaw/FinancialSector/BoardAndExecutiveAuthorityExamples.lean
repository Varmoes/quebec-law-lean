import QuebecLaw.FinancialSector.BoardAndExecutiveAuthority

namespace QuebecLaw.FinancialSector.BoardAndExecutiveAuthority

example : disqualified19_24 ⟨true, true, false, false, false, false, false, false⟩ =
    false := by decide
example : disqualified19_24 ⟨true, true, false, false, true, false, false, false⟩ =
    true := by decide
example : quorum19_28 8 4 true = false := by decide
example : quorum19_28 8 5 false = false := by decide
example : remoteVotePermitted19_29 true true true false = false := by decide
example : disclosureProhibited19_31 .chiefExecutive true = false := by decide
example : substituteDesignationEffective22 true true true = true := by decide
example : superintendentRecommendationCount23 6 = false := by decide
example : delegationPermitted24 true true .generalInstructionOrPolicyStatement = false := by decide
example : subdelegationPermitted24 true true false = false := by decide
example : staffSigningAuthorizationEffective24_1 true false = false := by decide
example : attestationProvesContentsUntilContrary25_0_1 true true true = false := by decide
example : coveredBorrowingProhibited30 true false = true := by decide

end QuebecLaw.FinancialSector.BoardAndExecutiveAuthority
