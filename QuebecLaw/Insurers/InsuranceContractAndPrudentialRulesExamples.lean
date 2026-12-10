import QuebecLaw.Insurers.InsuranceContractAndPrudentialRules

namespace QuebecLaw.Insurers.InsuranceContractAndPrudentialRules

example : divisionApplies61 false true = false := by decide
example : temporaryCancellationAvailable63 true true true = false := by decide
example : cancellationAvailable64 ⟨true,true,false,false,false⟩ 10 = true := by decide
example : cancellationAvailable64 ⟨true,true,false,false,true⟩ 2 = false := by decide
example : cancellationBarred64_1 true true = true := by decide
example : priorMinisterTransmissionSufficient71 true true 14 = false := by decide
example : unmatchedInformationHandlingSufficient72_2 true false false true true = false := by decide
example : complianceProgramOrderAvailable77 true true false true 10 = false := by decide
example : investmentsExceedLimit84 3000 3000 = false := by decide
example : coOwnershipProhibited84 3001 5000 = true := by decide
example : coOwnershipProhibited84 3001 5001 = false := by decide
example : investmentExceptionAvailable85 true false false false true false = false := by decide

end QuebecLaw.Insurers.InsuranceContractAndPrudentialRules
