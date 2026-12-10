import QuebecLaw.DepositProtection.AuthorizationAndPrudentialDuties

namespace QuebecLaw.DepositProtection.AuthorizationAndPrudentialDuties

example : reducedDocumentList27_4 true false = some [3] := by decide
example : authorizationRequired28 ⟨true, true, true, false, true⟩ = false := by decide
example : priorNoticeRequired28_3 false true true = false := by decide
example : priorNoticeRequired28_3 true false false = true := by decide
example : priorNoticeSufficient28_3 true 9 = false := by decide
example : chaptersVThroughIXDisapplied28_5 true true = false := by decide
example : controlledGroupProhibitionApplies28_7 true true true true = false := by decide
example : outsourcingProhibitionAvailable28_10 true true true 14 = false := by decide
example : complaintNoticeSufficient28_14 11 true true true = false := by decide
example : mediationConditions28_16 61 true false = false := by decide
example : bankClientException28_20 true true true = false := by decide
example : complianceProgramOrderAvailable28_24 true true false true 10 = false := by decide
example : complianceProgramOrderAvailable28_24 true true true true 10 = true := by decide

end QuebecLaw.DepositProtection.AuthorizationAndPrudentialDuties
