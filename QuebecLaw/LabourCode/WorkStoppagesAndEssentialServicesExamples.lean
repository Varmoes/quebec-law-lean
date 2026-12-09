import QuebecLaw.LabourCode.WorkStoppagesAndEssentialServices

namespace QuebecLaw.LabourCode

example : section109LockoutProhibitionApplies false = true := rfl
example : section109_1UseProhibited true
    (.affectedUnitEmployeeAtAffectedEstablishment (.agreement true true false)) = true := rfl
example : section109_1UseProhibited true
    (.affectedUnitEmployeeAtAffectedEstablishment (.tribunalDecisionUnderChapterV_1OrV_1_1 true)) =
    false := rfl
example : section109_2ExemptionApplies true false = false := rfl
example : section109_3ConservationExceptionApplies true true true = false := rfl
example : section109_4MinisterMaySendInvestigator true = true := rfl
example : section109_4WorkplaceVisitPermitted false = false := rfl
example : section109_4CompanionPermitted (.other false) = false := rfl
example : section109_4IdentificationCompliant true false = false := rfl
example : section109_4ReportCompliant true true = true := rfl
example : section109_4InquiryAuthorityApplies true true = false := rfl
example : section110EmployeeStatusPreserved true = true := rfl
example : section110OtherInterruptionNotPrevented true = true := rfl
example : section110_1EmployeeHasRecallPriority true true true = false := rfl
example : section110_1NonRecallArbitrationRequiredAndTimely true true false = false := rfl
example : section110_1ReferencedRepresentationAndGrievanceRulesApply true = true := rfl
example : section111_0_15GeneralCodeProvisionApplies true true = false := rfl
example : section111_0_16IsPublicService (.stateMandatary true false) = false := rfl
example : section111_0_16IsPublicService (.healthInstitutionUnderG_1_021OrS_4_2 true) = false := rfl
example : section111_0_16IsPublicService .municipalityOrIntermunicipalAgency = true := rfl
example : section111_0_17TribunalMayOrder true true (.otherPerson false) = false := rfl
example : section111_0_17ComparableServiceDeemedPublic true true = true := rfl
example : section111_0_17StrikeExerciseSuspended true false = true := rfl
example : section111_0_17_1OrderAppliesAtNegotiationStage true = true := rfl
example : section111_0_17_1MayRevoke true = true := rfl
example : section111_0_17_2OpportunityToMakeRepresentationsCompliant true false = false := rfl
example : section111_0_18NegotiationAndFilingCompliant true false false true = true := rfl
example : section111_0_18TribunalMayDesignateAssistance true = true := rfl
example : section111_0_18FiledListMayBeAmended false = false := rfl
example : section111_0_18SubsequentAgreementPrevails true = true := rfl
example : section111_0_19TribunalMustAssessSufficiency true = true := rfl
example : section111_0_19PartiesMustAttend true = true := rfl
example : section111_0_19MayRecommendAndOrderPostponement true = true := rfl
example : section111_0_19OrderedPostponementContinues true true = false := rfl
example : section111_0_22DerogationProhibited true = true := rfl
example : section111_0_22ListAbsolutelyNull 11 10 = true := rfl
example : section111_0_23NoticeCompliant true true true true false 7 = false := rfl
example : section111_0_23NoticeMayBeRenewed false = false := rfl
example : section111_0_23EssentialServicesFilingTimely .listToTribunalAndEmployer 7 = true := rfl
example : section111_0_23EssentialWorkerConditionChangeBar true false = true := rfl
example : section111_0_23_1NoticeCompliant true true false false false = false := rfl
example : section111_0_23_1NoImmediateWorkDuty true 239 none = true := rfl
example : section111_0_23_1NoImmediateWorkDuty true 240 none = false := rfl
example : section111_0_23_1NoImmediateWorkDuty true 15 (some 10) = false := rfl
example : section111_0_23_1EssentialServicesContinue true false = true := rfl
example : section111_0_24TribunalMaySuspend true true true = true := rfl
example : section111_0_24SuspensionActive true true = false := rfl
example : section111_0_26LockoutProhibited true = true := rfl
example : section111_1GeneralCodeProvisionApplies true true false = false := rfl
example : section111_2IsPublicOrParapublicEmployer
    (.educationHigherEducationOrHealthAndSocialServicesEmployer true) = true := rfl
example : section111_2IsInstitution false = false := rfl

end QuebecLaw.LabourCode
