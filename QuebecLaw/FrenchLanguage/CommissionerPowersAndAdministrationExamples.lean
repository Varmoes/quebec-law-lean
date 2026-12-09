import QuebecLaw.FrenchLanguage.CommissionerPowersAndAdministration

namespace QuebecLaw.FrenchLanguage

example : section204ActionPermitted true .conductOrCommissionAnalysis = true := rfl
example : section204ActionPermitted true (.conductOrCommissionStudyOrResearch false) = false := rfl
example : section204_1InquiryIncidentApplies .speciallyAuthorizedByCommissioner true
    .immunityOfInquiryCommissioner = true := rfl
example : section204_1InquiryIncidentApplies .commissioner true .imprisonmentOrder = false := rfl
example : section204_2CompulsionBarApplies .expertMandatedUnder201 .documentContainingInformation
    true = true := rfl
example : section204_3ProceedingsBarApplies .expertMandatedUnder201 true true = false := rfl
example : section204_3ProceedingsBarApplies .employee true false = false := rfl
example : section204_4CivilActionBarApplies (.extractOrSummaryOfSuchReport false) = false := rfl
example : section204_4CivilActionBarApplies .commissionersReportUnderThisOrOtherAct = true := rfl
example : section204_5MeasureBarApplies .expertMandatedUnder201 .injunction true true = false := rfl
example : section204_5AppealJudgeMaySummarilyAnnul true true = true := rfl
example : section204_6CommissionerMayInterveneWithoutNoticeOnOwnInitiative true = true := rfl
example : section204_7AppointmentCompliant true true .other = false := rfl
example : section204_7DeputyQualified .chambreDesNotairesDuQuebec = true := rfl
example : section204_8SalaryCompliant true true = false := rfl
example : section204_8TermPermitted false = false := rfl
example : section204_8ContinuesAfterTerm true false = true := rfl
example : section204_8EarlyDismissalPermitted true true false = false := rfl
example : section204_9DeputyDutiesAndPowersCompliant true = true := rfl
example : section204_10DeputyActsAsInterim false false true = true := rfl
example : section204_10InterimSalaryCompliant true false = false := rfl
example : section204_11StaffAppointmentCompliant false = false := rfl
example : section204_12PersonnelPolicyCompliant true = true := rfl
example : section204_12StaffingCompliant true false = false := rfl
example : section204_13AnnualBudgetProcedureCompliant true false = false := rfl
example : section204_13SupplementaryBudgetProcedureCompliant true false true = false := rfl
example : section204_13FinancialAdministrationProvisionApplies true 31 = false := rfl
example : section204_14PublicAdministrationProvisionExcluded
    { sectionNumber := 9, paragraph := some 1, subparagraph := some 6 } = true := rfl
example : section204_14PublicAdministrationProvisionExcluded
    { sectionNumber := 9, paragraph := some 1, subparagraph := some 5 } = false := rfl
example : section204_14PublicAdministrationProvisionExcluded { sectionNumber := 23 } = true := rfl
example : section204_14PublicAdministrationProvisionExcluded { sectionNumber := 77, decimal := some 3 } =
    true := rfl
example : section204_14PublicAdministrationProvisionExcluded { sectionNumber := 74, decimal := some 2 } =
    true := rfl
example : section204_14PublicAdministrationProvisionExcluded { sectionNumber := 48, decimal := some 1 } =
    false := rfl
example : section204_14AnnualReportCompliant true = true := rfl
example : section204_14StrategicPlanTablingCompliant true false = false := rfl
example : section204_15CommissionerMayRegulate true = true := rfl
example : section204_15RegulationEffectiveDate (some 60) = some 60 := rfl
example : section204_15PublicationCompliant false = false := rfl

end QuebecLaw.FrenchLanguage
