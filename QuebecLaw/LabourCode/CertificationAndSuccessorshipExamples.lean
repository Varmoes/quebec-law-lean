import QuebecLaw.LabourCode.CertificationAndSuccessorship

namespace QuebecLaw.LabourCode

example : section37SecretBallotRequired 35 100 false = true := rfl
example : section37SecretBallotRequired 50 100 false = true := rfl
example : section37SecretBallotRequired 50 100 true = false := rfl
example : section37MayCompete true false 10 100 = true := rfl
example : section37_1NewBallotRequired 3 51 100 true = true := rfl
example : section37_1ExcludedFromNewBallot true true = true := rfl
example : section37_1TwoAssociationWinnerCertified 27 24 100 = true := rfl
example : section37_2TribunalMustSetRules true = true := rfl
example : section37_2TribunalMayGiveMeasuresOrInstructions false = false := rfl
example : section38EmployerMustFacilitate true = true := rfl
example : section38EmployeeMustVote true true = false := rfl
example : section39TribunalMayDecide .employeeStatus false true = true := rfl
example : section39_1DecisionTimely 60 = true := rfl
example : section39_1LabourRelationsOfficerProcedureCompliant true false = false := rfl
example : section39_1AdministrativeLabourTribunalAct35Applies true = false := rfl
example : section40RenewalPermitted false (.withdrawn false false false true) = true := rfl
example : section41CancellationAvailable false true = false := rfl
example : section41EmployerMayRequestExamination true = true := rfl
example : section41OfficerReportCompliant true = true := rfl
example : section41ReportContestTimely true true 11 = false := rfl
example : section42InterimOrderAvailable .section45Application .preventCollectiveAgreementRenewal = true := rfl
example : section42AgreementConditionsAndSection60Continue true true = false := rfl
example : section43PriorCertificationAnnulled true false = false := rfl
example : section44AgreementRenewalBarredAndAssociationLosesBenefits true = true := rfl
example : section45ExistingCertificationAgreementAndProceedingsPreserved
    (.partialOperationTransfer false) = true := rfl
example : section45NewEmployerSucceeds (.partialOperationTransfer false) = false := rfl
example : section45_2AgreementDeemedExpiredAtTransfer true true true = false := rfl
example : section45_2NewEmployerReleased true true = true := rfl
example : section45_2WaiverLeavesCertificationWithTransferor true = true := rfl
example : section45_3FederalInstrumentsDeemedQuebecAndPendingProceedingsContinue true = true := rfl
example : section45_3BoundEmployer true = .newSubstitutedInRelatedProceedings := rfl
example : section45_3PartialTransferRulesApply true = true := rfl
example : section46TribunalMustDisposeOfApplicationQuestion true true = true := rfl
example : section46MaySettleDifficultyOrImplementAgreement true true = true := rfl
example : section46MultiAssociationMeasureAvailable .mergeUnitsAndSelectOrAdaptCollectiveAgreement true =
    true := rfl
example : section46SeniorityListsMerge true false = false := rfl
example : section46SuccessiveBindingAvailable true = true := rfl
example : section46AntiAvoidanceRemedyAvailable .setAside45_2EarlyExpiryAndKeepAgreementToScheduledDate
    true true true 30 = true := rfl
example : section46_1ApplicabilityDecisionTimely 91 = false := rfl

end QuebecLaw.LabourCode
