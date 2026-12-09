import QuebecLaw.DisclosureOfWrongdoings.ProcessingAndOversight

namespace QuebecLaw.DisclosureOfWrongdoings

example : disclosureReceiptAndCompletionNoticesRequired true = true := rfl
example : disclosureInitialOngoingNoticeThresholdDays = 60 := rfl
example : disclosureSubsequentOngoingNoticeIntervalDays = 90 := rfl
example : protectorVerificationRequired false true = true := rfl
example : protectorMayDelegatePowersToOutsideMandatary true false = false := rfl
example : disclosureInvestigatorHasInquiryCommissionerPowers true false true = false := rfl
example : investigationCommunicationProhibitedUnderOrder true true true = false := rfl
example : disclosureProcessingMustEndUnderSection12 false true false = true := rfl
example : disclosureTerminationReasonedNoticeRequired true false = false := rfl
example : protectorMunicipalDisclosureRoute true true false = .agreeTerms := rfl
example : protectorMunicipalDisclosureRoute true true true = .publicProtector := rfl
example : protectorMayInformResponsibleMinisterOfInvestigation true true false = false := rfl
example : protectorMaySuspendDisclosure true true false = false := rfl
example : suspendedDisclosureFollowUp false = .resumeProcessing := rfl
example : disclosureReferralRecipient .protectorInvolvement = .ethicsCommissioner := rfl
example : protectorMayContinueAfterReferral true true = false := rfl
example : section14ReferralUsesAgreementTerms = true := rfl
example : principalDisclosureFindingsRecipient true true = .ministerOfFamilies := rfl
example : protectorWrittenMinisterNoticeRequired true true = true := rfl
example : protectorMayRaiseWrongdoingReforms false true = false := rfl
example : deputyProtectorReportSituation false false true true = true := rfl
example : specialDisclosureReportTablingDays = 3 := rfl
example : annualDisclosureReportDisaggregatesMetric true false false = false := rfl
example : protectorMayCommentPublicly false true true false = false := rfl
example : municipalCommissionMustNotifyMunicipalMinister true false = false := rfl
example : municipalCommissionMustReferToProtector false true = true := rfl
example : ethicsCommissionerProcessesDisclosure true = true := rfl
example : publicBodyPreventionAndDesignationRequired true = false := rfl
example : ethicsAndIntegrityOfficerFunctions.length = 3 := rfl

end QuebecLaw.DisclosureOfWrongdoings
