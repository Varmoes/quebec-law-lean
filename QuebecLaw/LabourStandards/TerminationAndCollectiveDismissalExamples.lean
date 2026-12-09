import QuebecLaw.LabourStandards.TerminationAndCollectiveDismissal

namespace QuebecLaw.LabourStandards

example : section82EventRequiresNotice (.layoff true) = true := rfl
example : section82NoticeWeeks 12 = 2 := rfl
example : section82NoticeWeeks 60 = 4 := rfl
example : section82NoticeWeeks 120 = 8 := rfl
example : section82NoticeAbsolutelyNull true true = false := rfl
example : section82NoticeComplies 2 2 true true true = false := rfl
example : section82_1NoticeRuleExcluded 2 false false false = true := rfl
example : section82_1NoticeRuleExcluded 3 false false false = false := rfl
example : section83UnservedNoticeWeeks 8 3 = 5 := rfl
example : section83Indemnity 500 5 = 2500 := rfl
example : section83CommissionWeeklyWageRatio 4600 12 = some (4600, 12) := rfl
example : section83IndemnityPaymentTime .indeterminateLayoffReachesSixMonths =
    some .atSixMonthsAfterLayoff := rfl
example : section83_1PaymentDate 14 12 = 12 := rfl
example : section83_1IndemnityExcluded true false 2 4 = false := rfl
example : section83_1IndemnityExcluded true false 4 4 = true := rfl
example : section83_2AlternativeRegulatoryStandardsPermitted true true true = false := rfl
example : section84CertificateRequired true true = true := rfl
example : section84CertificateComplies true true true true = false := rfl
example : section84_0_1CollectiveDismissal 9 = false := rfl
example : section84_0_1CollectiveDismissal 10 = true := rfl
example : section84_0_2EmployeeExcluded 5 false true false false = true := rfl
example : section84_0_3DivisionExcluded false false true = true := rfl
example : section84_0_4MinisterNoticeWeeks true 99 = some 8 := rfl
example : section84_0_4MinisterNoticeWeeks true 100 = some 12 := rfl
example : section84_0_4MinisterNoticeWeeks true 300 = some 16 := rfl
example : section84_0_5NoticeAsSoonAsAbleRequired false true = true := rfl
example : section84_0_6NoticeDistributionComplies true false false true = false := rfl
example : section84_0_6NoticeDistributionComplies true true false true = true := rfl
example : section84_0_7MinisterNoticeComplies false true = false := rfl
example : section84_0_7MinisterMustCopyCommission true = true := rfl
example : section84_0_8ChangeProhibited true true false = true := rfl
example : section84_0_9CommitteeParticipationAndCollaborationRequired true = true := rfl
example : section84_0_9CommitteeCompositionComplies true true 2 = false := rfl
example : section84_0_10CommitteeMissionComplies true true false true = false := rfl
example : section84_0_11EmployerContribution none 15 70 = 1050 := rfl
example : section84_0_11MinisterMayClaimContributionInCourt true = true := rfl
example : section84_0_12ExemptionPermitted true false true true = false := rfl
example : section84_0_13Indemnity false 500 12 8 = 2000 := rfl
example : section84_0_13Indemnity true 500 12 8 = 0 := rfl
example : section84_0_14IndemnityPayable 3500 2000 = 3500 := rfl
example : section84_0_15CommitteeProvisionsExcluded 49 = true := rfl
example : section84_0_15CommitteeProvisionsExcluded 50 = false := rfl

end QuebecLaw.LabourStandards
