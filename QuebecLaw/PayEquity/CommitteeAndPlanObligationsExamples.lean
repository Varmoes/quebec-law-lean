import QuebecLaw.PayEquity.CommitteeAndPlanObligations

namespace QuebecLaw.PayEquity

example : employeeCommitteeDesignationRoute 12 false .other = .ordinarySection20 := by decide
example : employeeCommitteeDesignationRoute 13 true .other = .agreementForTwelve := by decide
example : employeeCommitteeDesignationRoute 13 false .unrepresentedEmployee =
    .commissionMayDetermineForTwelve := by decide
example : Section21_1CommitteeComposition.compliant ⟨2, 2, 2, 2, 1, 1, 1, 5⟩ true true =
    true := by decide
example : Section21_1CommitteeComposition.compliant ⟨2, 2, 2, 2, 1, 1, 1, 5⟩ true false =
    false := by decide
example : mayApplyForSection20RepresentationCountReview .employer = false := by decide
example : employeeAndEmployerCommitteeGroupVotes = (1, 1) := by decide
example : commissionMayAuthorizeDifferentPayEquityCommittee .employer true true true =
    false := by decide
example : midSizeEnterprisePayEquityPlanRequired 50 = true := by decide
example : midSizeEnterprisePayEquityPlanRequired 100 = false := by decide
example : midSizeEmployerMayApplyForSeparateEstablishmentPlan 75 true true = false := by decide
example : agreedSeparateEstablishmentPayEquityPlanAllowed true true = false := by decide
example : smallEnterpriseCompensationAdjustmentDutiesMet 49 true false = false := by decide
example : smallEnterprisePlanElectionObligationsMet true true true false = false := by decide
example : payEquityCompletionDeadline true 8 (some 10) = some 10 := by decide
example : payEquityCompletionDeadline true 10 (some 8) = some 10 := by decide
example : payEquityCompletionDeadline false 8 (some 10) = some 8 := by decide

example : payEquityCompletionDeadline true 8 none = none := by decide

end QuebecLaw.PayEquity
