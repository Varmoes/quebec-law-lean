namespace QuebecLaw.CreditAssessment.ComplaintHandlingAndSupervision

def policyAndSummarySufficient37 (policyDefinesRegistrableComplaint policyRequiresRecordAndRules
    summaryContainsBothElements summaryOnAgentWebsite summaryDisseminatedBySuitableMeans : Bool) :
    Bool :=
  policyDefinesRegistrableComplaint && policyRequiresRecordAndRules && summaryContainsBothElements &&
    summaryOnAgentWebsite && summaryDisseminatedBySuitableMeans

def policyPrescriptionAuthorized38 (authorityActsByRegulation prescribingSection35PolicyOrPart :
    Bool) : Bool :=
  authorityActsByRegulation && prescribingSection35PolicyOrPart

def complaintNoticeSufficient39 (daysAfterRegistration : Nat)
    (sentToComplainant givesRegistrationDate givesSection40ReviewRight : Bool) : Bool :=
  daysAfterRegistration <= 10 && sentToComplainant && givesRegistrationDate &&
    givesSection40ReviewRight

def examinationMayBeRequested40 (registeredComplaint dissatisfactionWithHandling
    dissatisfactionWithOutcome : Bool) : Bool :=
  registeredComplaint && (dissatisfactionWithHandling || dissatisfactionWithOutcome)

def transmissionRequired40 (eligibleComplainantRequestedExaminationFromAgent : Bool) : Bool :=
  eligibleComplainantRequestedExaminationFromAgent

def authorityExaminationRequired41 (complaintRecordSentToAuthority : Bool) : Bool :=
  complaintRecordSentToAuthority

def mediationOrConciliationAvailable41 (partiesConsent : Bool) : Bool :=
  partiesConsent

def thirdPartyMayBeInvited41 (conciliationOrMediation authorityConsidersParticipationHelpful :
    Bool) : Bool :=
  conciliationOrMediation && authorityConsidersParticipationHelpful

def disputeResolutionConditions42 (daysAfterFirstSession : Nat)
    (partiesConsentToExtension freeOfCharge : Bool) : Bool :=
  (daysAfterFirstSession <= 60 || partiesConsentToExtension) && freeOfCharge

def sessionMaterialInadmissible43 (courtOrAdjudicativeAdministrativeForum
    saidOrWrittenDuringSession otherwiseAgreedByParties : Bool) : Bool :=
  courtOrAdjudicativeAdministrativeForum && saidOrWrittenDuringSession &&
    !otherwiseAgreedByParties

def intermediaryProtectedAgainstCompulsion43 (courtOrAdjudicativeAdministrativeForum
    conciliatorOrMediator learnedInFunctionsOrDocumentPreparedOrObtainedInFunctions : Bool) :
    Bool :=
  courtOrAdjudicativeAdministrativeForum && conciliatorOrMediator &&
    learnedInFunctionsOrDocumentPreparedOrObtainedInFunctions

def accessRightExcluded43 (documentFromConciliationOrMediationRecord : Bool) : Bool :=
  documentFromConciliationOrMediationRecord

def disclosureBarred44 (authorityHoldsComplaintRecord originatingAgentAuthorized : Bool) : Bool :=
  authorityHoldsComplaintRecord && !originatingAgentAuthorized

def complaintReportSufficient45 (sentOnAuthorityDate coversAuthorityPeriod concernsSection35Policy
    includesNumberAndNatureOfRegisteredComplaints : Bool) : Bool :=
  sentOnAuthorityDate && coversAuthorityPeriod && concernsSection35Policy &&
    includesNumberAndNatureOfRegisteredComplaints

def onlineAccessSufficient46 (internetAccessToPersonalInformation freeOfCharge : Bool) : Bool :=
  internetAccessToPersonalInformation && freeOfCharge

def managementDutySatisfied47 (appropriateManagementPractices ensureStatutoryRights : Bool) :
    Bool :=
  appropriateManagementPractices && ensureStatutoryRights

def managementDemonstrabilitySatisfied48 (canDemonstrateAppropriatePracticesToAuthority : Bool) :
    Bool :=
  canDemonstrateAppropriatePracticesToAuthority

def annualStatementSufficient49 (preparedAnnually quebecAffairsAsAtAuthorityDate
    prescribedCertificationFormAndContent sentByAuthorityDate : Bool) : Bool :=
  preparedAnnually && quebecAffairsAsAtAuthorityDate && prescribedCertificationFormAndContent &&
    sentByAuthorityDate

def complianceDocumentSubmissionSufficient50 (documentsAuthorityConsidersUsefulSent
    prescribedFormAndContent prescribedTimeOrIntervals : Bool) : Bool :=
  documentsAuthorityConsidersUsefulSent && prescribedFormAndContent && prescribedTimeOrIntervals

def authorityRequestAvailable51 (authorityConsidersUsefulForAct : Bool) : Bool :=
  authorityConsidersUsefulForAct

def authorityRequestResponseSufficient51 (providedOrOtherwiseGaveAccess
    byAuthorityDeadline : Bool) : Bool :=
  providedOrOtherwiseGaveAccess && byAuthorityDeadline

def agentInstructionSufficient52 (written specificToAddressee priorNoticeOfIntention
    priorOpportunityToSubmitObservations : Bool) : Bool :=
  written && specificToAddressee && priorNoticeOfIntention && priorOpportunityToSubmitObservations

def guidelinePublicationSufficient53 (forAllAgents general impersonal
    copySentToMinisterBeforePublication publishedInAuthorityBulletin : Bool) : Bool :=
  forAllAgents && general && impersonal && copySentToMinisterBeforePublication &&
    publishedInAuthorityBulletin

inductive AuthorityCommunication54 where
  | instruction
  | guideline

inductive CommunicationSubject54 where
  | addresseeObligationsUnderChaptersIIIAndIV
  | measuresForMeetingAgentObligationsUnderChaptersIIIAndIV

def communicationSubject54 : AuthorityCommunication54 → CommunicationSubject54
  | .instruction => .addresseeObligationsUnderChaptersIIIAndIV
  | .guideline => .measuresForMeetingAgentObligationsUnderChaptersIIIAndIV

end QuebecLaw.CreditAssessment.ComplaintHandlingAndSupervision
