import QuebecLaw.Police.SchoolGovernanceAndTraining

namespace QuebecLaw.Police

example : policeSchoolBoardMayProceed 7 true false = false := by decide
example : policeSchoolBoardMayProceed 7 true true = true := by decide
example : policeSchoolAssistantExecutiveDirectorTermComplies 6 = false := by decide
example : policeSchoolExecutiveContinuesAfterTerm false = true := rfl
example : policeSchoolStaffBylawPayTermsComply true false = false := rfl
example : policeSchoolStaffMustPromptlyRenounceOrDispose true true = true := rfl
example : policeSchoolAuthorizedSigner false false true = true := rfl
example : policeSchoolFacsimileValid true false = false := rfl
example : policeSchoolDocumentAuthentic true true = true := rfl
example : policeSchoolEnumeratedInternalBylawTopics.length = 3 := rfl
example : policeSchoolTrainingAndResearchCommissionEstablished = true := rfl
example : policeTrainingCommissionBoardAdviceRequired true = true := rfl
example : policeTrainingCommissionMustInformBoardOfResearchDevelopments true = true := rfl
example : policeTrainingCommissionMinisterAdviceRequired false = false := rfl
example : policeTrainingCommissionRequiredReports.length = 2 := rfl
example : policeTrainingCommissionCompositionComplies true true 2 6 5 = true := by decide
example : policeTrainingCommissionCompositionComplies true true 2 5 6 = false := by decide
example : policeTrainingCommissionLeadershipTermYears = 3 := rfl
example : policeTrainingCommissionExpenseReimbursementAvailable true false = false := rfl
example : policeSchoolProvidesTrainingCommissionSecretariat = true := rfl
example : policeSchoolMustAdoptTrainingCommissionInternalBylaw = true := rfl
example : policeSchoolGovernmentTransactionAuthorizationRequired false false true = true := rfl
example : policeSchoolGuaranteeOrAdvancePaidFromConsolidatedRevenueFund true = true := rfl
example : policeSchoolTransferDutiesActInapplicable true false = false := rfl

end QuebecLaw.Police
