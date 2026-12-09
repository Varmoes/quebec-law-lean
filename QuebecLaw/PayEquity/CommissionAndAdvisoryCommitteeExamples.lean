import QuebecLaw.PayEquity.CommissionAndAdvisoryCommittee

namespace QuebecLaw.PayEquity

example : commissionHasEnumeratedPayEquityFunction .monitorPlansAdjustmentsAndAudits = true := rfl
example : commissionMayAuthorizeSeparateRegionalPlan false = false := rfl
example : smallEnterprisePayEquityCharterInvestigationWithinSection93 9 true true = true := by decide
example : smallEnterprisePayEquityCharterInvestigationWithinSection93 10 true true = false := by decide
example : payEquityAuditInvestigationMayCoverRequestedAudit true false false = false := rfl
example : payEquityAuditInvestigationMayCoverRequestedAudit false true true = true := rfl
example : informationFromPayEquityAssistanceBarredFromInvestigativeUse true true = true := rfl
example : commissionMayExerciseEnumeratedPayEquityPower .requireRelevantInformation = true := rfl
example : employerPayEquityReportMeetsSection95 true true false = false := rfl
example : payEquityAdvisoryCommitteeCompositionComplies 4 4 2 2 = true := by decide
example : payEquityAdvisoryCommitteeCompositionComplies 4 4 3 1 = false := by decide
example : payEquityAdvisoryCommitteeEstablishmentMeetsSection95_1 true false = false := rfl
example : payEquityAdvisoryCommitteeMeetingAndSecretariatComply true true false = false := rfl
example : payEquityAdvisoryCommitteeMemberEntitledToExpenses true false = false := rfl
example : commissionMustSeekPayEquityAdvisoryOpinion .proposedRegulationUnderAct = true := rfl
example : payEquityAdvisoryOpinionBindsCommission = false := rfl

end QuebecLaw.PayEquity
