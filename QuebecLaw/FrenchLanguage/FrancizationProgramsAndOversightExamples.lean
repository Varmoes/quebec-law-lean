import QuebecLaw.FrenchLanguage.FrancizationProgramsAndOversight

namespace QuebecLaw.FrenchLanguage

example : section141ProgramMeasuresMet ⟨true, true, true, true, true, true, false, true, true, true, true⟩ =
    true := rfl
example : section141ProgramMeasuresMet ⟨true, true, true, true, true, false, false, true, true, true, true⟩ =
    false := rfl
example : section142FactorsConsidered ⟨true, true, true, false, true⟩ = false := rfl
example : section142CulturalProductionExcluded true false = false := rfl
example : section143OfficeMustIssueImplementationAttestation true = true := rfl
example : section143EnterpriseImplementationCompliant ⟨true, true, false, true, true⟩ = false := rfl
example : section144SpecialAgreementAvailable .researchCentre true 5 = true := rfl
example : section144SpecialAgreementAvailable .researchCentre true 6 = false := rfl
example : section144RenewalAvailable .headOffice true 5 = true := rfl
example : section144DeemedChapterCompliance true = true := rfl
example : section144_1ExtensionRequestAvailableAndTimely true false = false := rfl
example : section145OfficeMustIssueCertificate true true = true := rfl
example : section146CertificateHolderCompliant true true false true = false := rfl
example : section146_1OfficeMustOrderActionPlan true true = true := rfl
example : section146_1PriorNoticeCompliant true true 14 = false := rfl
example : section146_2PlanSubmissionCompliant true false = false := rfl
example : section146_2AdaptedProgramRulesApply true = true := rfl
example : section147OfficeDecisionAvailable .suspend .francizationCertificate true = true := rfl
example : section147MayReceiveInterestedPersonsViews true false = false := rfl
example : Section148ProcedureSubject.interestedPersonsObservationsUnder147 ∈
    section148GovernmentDeterminesProcedureByRegulation := by decide
example : section148InstrumentProcedureMayVaryByGovernmentClass true = true := rfl
example : section149EnterpriseFallsWithinSelectionPool true true false 5 = true := rfl
example : section149EnterpriseFallsWithinSelectionPool true true false 4 = false := rfl
example : section149OfferProcedureCompliant ⟨true, true, true, false⟩ = false := rfl
example : section150EnterpriseMustAllowAccessAndApplyAdapted137_1 true true = true := rfl
example : section151OfficeMayRequireAnalysisAndProgram true true 49 = true := rfl
example : section151OfficeMayRequireAnalysisAndProgram true true 50 = false := rfl
example : section151AssistanceAndAgreementAvailable true true = true := rfl
example : section151OfficeExemptionAvailable true false = false := rfl
example : section151AnnualReportCompliant true = true := rfl
example : section151_1ObligationCompliant true false = false := rfl
example : section152EnterpriseMustBeListed false true = true := rfl
example : section152ListCompliant true false = false := rfl
example : section152_1TransactionBarApplies .civilAdministrationSubsidy
    ⟨true, true, true, true, true, false, false, false, false⟩ = true := rfl
example : section152_1TransactionBarApplies .civilAdministrationContract
    ⟨false, false, false, false, false, true, true, true, false⟩ = false := rfl
example : section152_1TransactionBarApplies .francisationQuebecContractForFrenchLearningServices
    ⟨true, false, false, false, true, true, true, false, true⟩ = false := rfl
example : section153OfficeMayExempt .approvedProgramBeingImplemented true = true := rfl
example : section153OfficeMustNotifyMinister true = true := rfl
example : section154SubmissionFormCompliant true true false = true := rfl

end QuebecLaw.FrenchLanguage
