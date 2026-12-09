import QuebecLaw.LabourCode.AssociationProtectionAndCertification

namespace QuebecLaw.LabourCode

example : section6WorkplaceMeetingPermitted true false = false := rfl
example : section9MiningSiteAccessRequired true true false = false := rfl
example : section9OperatorFoodAndShelterComply true true false = false := rfl
example : section10EmployerAssociationRights true = true := rfl
example : section11ExclusiveMandatePermitted true true true = true := rfl
example : section11MandataryAloneOwesSection53And56Duties false = false := rfl
example : section12EmployerInterferenceProhibited true true = true := rfl
example : section12EmployeeAssociationInterferenceProhibited true true false = true := rfl
example : section13IntimidationProhibited true false = false := rfl
example : section13_1IntimidationProhibited true true true = true := rfl
example : section14ConductProhibited true true false = true := rfl
example : section14GoodReasonExceptionApplies true false = false := rfl
example : section14_0_1ComplaintTimely false true 30 = true := rfl
example : section14_0_1ComplaintTimely true false 31 = false := rfl
example : section14_0_1SyndicateDissolutionPublicationComplies true true false = false := rfl
example : section15AvailableRelief .discriminationReprisalOrOtherSanction true true =
    some .cancellationOrCessationAndIndemnity := rfl
example : section15AvailableRelief .dismissalSuspensionOrTransfer true true =
    some .reinstatementAndIndemnity := rfl
example : section15ReinstatementDaysAfterService = 8 := rfl
example : section15IndemnityEnd true = .employeeFailedToResumeAfterDueRecall := rfl
example : section15NetReinstatementIndemnity 1000 300 = 700 := rfl
example : section16ComplaintTimely 30 = true := rfl
example : section16ComplaintTimely 31 = false := rfl
example : section17RebuttablePresumptionAndEmployerBurden true = true := rfl
example : section19TribunalMayFixAmountAndOrderInterestFromComplaint true = true := rfl
example : section19AdditionalAnnualRate 9 5 = 4 := rfl
example : section20_0_1EmployerNoticeComplies true true false = false := rfl
example : section20_0_1TribunalApplicationAvailable true 31 = false := rfl
example : section20_0_1ImplementationTimingComplies true true true false false = false := rfl
example : section20_0_1ImplementationTimingComplies true true true false true = true := rfl
example : section20_0_1TribunalDecisionTimely 61 = false := rfl
example : section20_1ElectionComplies false true true = false := rfl
example : section20_1FallbackElectionIntervalComplies none 2 = false := rfl
example : section20_1_1PrincipalDuesChangeAuthorized true 10 20 = false := rfl
example : section20_2StrikeVoteAuthorized true 11 20 = true := rfl
example : section20_2NoticeComplies true 47 = false := rfl
example : section20_3SigningCollectiveAgreementAuthorized false 12 20 = false := rfl
example : section20_3_1MeetingNoticeComplies true true true false true = false := rfl
example : section20_3_2BallotPeriodComplies 12 = true := rfl
example : section20_3_3BylawContentsComply ⟨true, true, true, true, true, true, true, false⟩ =
    false := rfl
example : section20_3_4BylawApprovalComplies true false 0 0 = true := rfl
example : section20_3_4ReviewIntervalComplies 6 4 = false := rfl
example : section20_4ChapterIXExclusive true = true := rfl
example : section20_5StricterRequirementsPermitted true true = true := rfl
example : section21CertificationEntitlement true true
    (.absoluteMajorityBallotUnder28b32Or37 5 10) = false := rfl
example : section21CertificationEntitlement true true (.greatestNumberBallotUnder37_1 true) =
    true := rfl
example : section21UnitMayBeSingleEmployee = true := rfl
example : section22CertificationWindowOpen (.unrepresented false) false false false = true := rfl
example : section22CertificationWindowOpen (.afterCertification 12 true) true true true =
    false := rfl
example : section22CertificationWindowOpen (.afterSection28d_1Decision 12) true true false =
    true := rfl
example : section22CertificationWindowOpen (.afterAgreementOrSubstituteAwardExpiration 8)
    true true true = false := rfl
example : section22CertificationWindowOpen (.shortAgreementOrSubstituteAwardExpiry 90)
    false false false = true := rfl
example : section22CertificationWindowOpen (.longAgreementExpiry 149) false false false =
    false := rfl
example : section22CertificationWindowOpen (.longAgreementAnniversary 8 160 true true)
    false false false = true := rfl
example : section22CertificationWindowOpen (.longAgreementAnniversary 6 160 true false)
    false false false = false := rfl

end QuebecLaw.LabourCode
