import QuebecLaw.CharterRights.CommissionComplaintsAndEqualAccess

namespace QuebecLaw.CharterRights

example : section70CommissionMayMakeBylaws true = true := rfl
example : section71NonAdversaryInvestigationAvailable true true
    .apparentDiscriminationUnder10To19Including86 = false := rfl
example : Section71Responsibility.informationAndEducation ∈ section71Responsibilities := by decide
example : section71MustReportToPublicCurator true true = true := rfl
example : section71MayInviteViews false = false := rfl
example : section71MustInvestigateAndReportToAttorneyGeneralAndDPCP true false = true := rfl
example : section72AssistanceRequired true false = false := rfl
example : section72DraftingAssistanceRequired .settlement = true := rfl
example : section73AnnualReportCompliant ⟨true, true, false, true⟩ = false := rfl
example : section73TablingCompliant false false true = true := rfl
example : section74ComplaintEligible true true (.group true false) = false := rfl
example : section74ComplaintEligible true true (.representativeOrganization true false true) =
    true := rfl
example : section75MustTransmit .regionalStudentOmbudsman true true = false := rfl
example : section75DeemedReceiptDate .publicProtector 8 true = some 8 := rfl
example : section76SuspensionInterval true .complaintFiledWithCommission 0
    [(.settlement, 10), (.noticeToVictimAndComplainantOfTribunalReferral, 7)] =
    some (0, some 7) := rfl
example : section77DecisionEffect .sameFactsPersonal49Or80Remedy = .mustRefuseOrCease := rfl
example : section77DecisionEffect .sameFactsOtherPersonalRemedy = .mayRefuseOrCease := rfl
example : section77DecisionNoticeCompliant false true true = false := rfl
example : section78MustSeekEvidence true = true := rfl
example : section78MayCease false true = true := rfl
example : section78CessationNoticeCompliant true true true false = false := rfl
example : section79SettlementFormCompliant true false = false := rfl
example : section79MustProposeArbitrationAgain true = true := rfl
example : section79MayProposeRedress true false true = false := rfl
example : section80CommissionMayApply false true (.redressForVictim true) = true := rfl
example : section81EmergencyApplicationAvailable true true false = false := rfl
example : section82ApplicationAgainstReprisalsAvailable true false = false := rfl
example : section82MaySeekReinstatement true true = true := rfl
example : section83WrittenConsentCondition true true false = true := rfl
example : section83WrittenConsentCondition true false false = false := rfl
example : section84DiscretionaryRefusalNoticeCompliant true false = false := rfl
example : section84SubstitutionAvailable true true 90 = true := rfl
example : section84SubstitutionAvailable true true 91 = false := rfl
example : section85VictimMayIntervene true = true := rfl
example : section85CommissionMayAppealAlone true false = false := rfl
example : section85VictimMayPersonallyProceed false true true = true := rfl
example : section85VictimMustReceiveFileAccess true = true := rfl
example : section86AffirmativeProgramPurpose .education true = true := rfl
example : section86DeemedNonDiscriminatory (.employmentProgramForPersonWithDisabilityUnderE_20_1 false) =
    false := rfl
example : section87ApprovalCondition false true = true := rfl
example : section87DesignAssistanceRequired true = true := rfl
example : section88CommissionMayProposeImplementation false true = false := rfl
example : section88TribunalOrderAvailable true true = true := rfl
example : section88TribunalMayModify true false = false := rfl
example : Section89Oversight.requireReports ∈ section89OversightMeasures true := by decide

end QuebecLaw.CharterRights
