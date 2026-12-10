import QuebecLaw.FinancialCooperatives.FederationEthicsAndCommittees

namespace QuebecLaw.FinancialCooperatives.FederationEthicsAndCommittees

example : specialCommitteeSizeSufficient342 2 = false := by decide
example : conflictRequestMatches345 .french true false = false := by decide
example : conflictRequestMatches345 .english true false = true := by decide
example : ruleApprovalAndTransmissionSufficient348 true false true 20 = false := by decide
example : ordinarySuspensionProcessSufficient355 true true true 2 = false := by decide
example : interimSuspensionAvailable355 true true 11 = false := by decide
example : suspensionDecisionNoticeSufficient355 true true false 5 = false := by decide
example : ethicsBoardSizeSufficient359 true 4 = false := by decide
example : disqualified361 ⟨false,true,true,false,false,false,false,false,false,1000⟩ = true := by decide
example : quorum363 6 3 = false := by decide
example : deemedPartyToServiceAgreement365 true 2 3 = true := by decide
example : deemedPartyToServiceAgreement365 false 3 3 = false := by decide

end QuebecLaw.FinancialCooperatives.FederationEthicsAndCommittees
