import QuebecLaw.AutomobileInsurance.FinalProvisions

namespace QuebecLaw.AutomobileInsurance.FinalProvisions

example : fineRecipientUnder193_2 true false = none := by decide
example : prosecutionWithinSection193_3 181 true true = true := by decide
example : prosecutionWithinSection193_3 182 true true = false := by decide
example : prosecutionWithinSection193_3 181 true false = false := by decide
example : openingDateConclusivelyProved true true = false := by decide
example : regulationWithinSocietePower true "18.1" = true := by decide
example : regulationWithinSocietePower true "22" = false := by decide
example : regulationWithinSocietePower true "13" = false := by decide
example : contributionRegulationSubject false true .reimbursement = true := rfl
example : governmentPowerUnder196 .automobileDefinition true true = false := by decide
example : governmentApprovalRequired (.section195 31) = false := by decide
example : governmentApprovalRequired (.section195 33) = true := by decide
example : predecessorInsuranceDeemedSufficient true true false = false := by decide
example : existingPolicyObligationsChange true true = true := by decide
example : advancePremiumRefundRequired true true true = false := by decide
example : formerSuspensionCancelled true true false = false := by decide
example : initialBoardSize = 13 := rfl
example : initialBoardTermYears = 1 := rfl
example : initialDirectorsMustCallElectionMeeting true true = true := by decide
example : contributionAlterationAuthorized true false = false := by decide
example : contributionAlterationApplies true true true = false := by decide
example : regulation202_2ExemptFromApproval true false = false := by decide
example : actAppliesToGovernment = true := rfl
example : responsibleMinister .sections193_1Through193_3 = .finance := rfl

end QuebecLaw.AutomobileInsurance.FinalProvisions
