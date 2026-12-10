namespace QuebecLaw.DepositProtection.AuthorizationAndPrudentialDuties

def reducedDocumentList27_4 (eligibleSection24Institution documents5And6Applicable : Bool) :
    Option (List Nat) :=
  if eligibleSection24Institution then some (if documents5And6Applicable then [3, 5, 6] else [3])
  else none

structure AuthorizationFacts28 where
  requiredInformationAndDocumentsProvided : Bool
  payableFeesAndChargesPaid : Bool
  demonstratedAbilityToComplyInAuthorityOpinion : Bool
  noSeriousGroundForInterferenceBySignificantInterestHolderInAuthorityOpinion : Bool
  nonMisleadingNameInAuthorityOpinion : Bool

def authorizationRequired28 (f : AuthorizationFacts28) : Bool :=
  f.requiredInformationAndDocumentsProvided && f.payableFeesAndChargesPaid &&
    f.demonstratedAbilityToComplyInAuthorityOpinion &&
    f.noSeriousGroundForInterferenceBySignificantInterestHolderInAuthorityOpinion &&
    f.nonMisleadingNameInAuthorityOpinion

def authorizationTermPermitted28_1 (uponGrant authorityConsidersNecessaryForCompliance : Bool) :
    Bool :=
  uponGrant && authorityConsidersNecessaryForCompliance

def existenceMustBeMaintained28_2 (authorizationGranted finalRevocation : Bool) : Bool :=
  authorizationGranted && !finalRevocation

def priorNoticeRequired28_3 (refusesGrant attachesConditionsOrRestrictions
    allAttachedTermsRequestedByApplicant : Bool) : Bool :=
  refusesGrant || (attachesConditionsOrRestrictions && !allAttachedTermsRequestedByApplicant)

def priorNoticeSufficient28_3 (writtenSection5Notice : Bool) (daysToSubmitObservations : Nat) :
    Bool :=
  writtenSection5Notice && daysToSubmitObservations >= 10

def mayReceiveWithoutIntervention28_4 (authorizedInstitution moneyDeposit
    minorOrAdultLackingContractualCapacity : Bool) : Bool :=
  authorizedInstitution && moneyDeposit && minorOrAdultLackingContractualCapacity

def chaptersVThroughIXDisapplied28_5 (authorizedInsurerCooperativeOrAuthorizedTrustCompany
    provisionIsThirdParagraph28_21 : Bool) : Bool :=
  authorizedInsurerCooperativeOrAuthorizedTrustCompany && !provisionIsThirdParagraph28_21

def obligationContinuesDespiteOutsourcing28_6 (obligationAppliesToInstitution : Bool) : Bool :=
  obligationAppliesToInstitution

def controlledGroupProhibitionApplies28_7 (controlledGroup actsOrOmissionsWouldBreachIfDoneByOne
    financialInstitution activityPermittedByItsGoverningAct : Bool) : Bool :=
  controlledGroup && actsOrOmissionsWouldBreachIfDoneByOne &&
    !(financialInstitution && activityPermittedByItsGoverningAct)

def failureAttributed28_8 (failureUnderAct byControlledGroup
    byItsControllerPerformingDelegatingInstitutionsObligation : Bool) : Bool :=
  failureUnderAct && (byControlledGroup || byItsControllerPerformingDelegatingInstitutionsObligation)

def affiliatedInspectionAvailable28_9 (originalInspectionAuthority affiliatedGroup
    inspectorConsidersNecessaryToCompleteVerification : Bool) : Bool :=
  originalInspectionAuthority && affiliatedGroup && inspectorConsidersNecessaryToCompleteVerification

def outsourcingProhibitionAvailable28_10 (thirdPartyPerformsInstitutionsStatutoryObligation
    authorityConsidersApplicationDifficultOrIneffective writtenSection5Notice : Bool)
    (daysToSubmitObservations : Nat) : Bool :=
  thirdPartyPerformsInstitutionsStatutoryObligation && authorityConsidersApplicationDifficultOrIneffective &&
    writtenSection5Notice && daysToSubmitObservations >= 15

def clienteleFairTreatmentMeasures28_11 (adequateInformation adoptedComplaintAndDisputePolicy
    complaintsRegisterKept : Bool) : Bool :=
  adequateInformation && adoptedComplaintAndDisputePolicy && complaintsRegisterKept

def commercialPracticesDemonstrable28_12 (ableToDemonstrateToAuthority : Bool) : Bool :=
  ableToDemonstrateToAuthority

def complaintPolicySummarySufficient28_13 (definesRegistrableComplaint definesRecordOpeningAndKeeping
    summaryIncludesBoth postedOnWebsite disseminatedBySuitableMeans : Bool) : Bool :=
  definesRegistrableComplaint && definesRecordOpeningAndKeeping && summaryIncludesBoth &&
    postedOnWebsite && disseminatedBySuitableMeans

def complaintNoticeSufficient28_14 (daysSinceRegistration : Nat)
    (sentToComplainant statesRegistrationDate statesExaminationRight : Bool) : Bool :=
  daysSinceRegistration <= 10 && sentToComplainant && statesRegistrationDate &&
    statesExaminationRight

def examinationRequestAvailable28_15 (complaintRegistered dissatisfiedWithProcessing
    dissatisfiedWithOutcome : Bool) : Bool :=
  complaintRegistered && (dissatisfiedWithProcessing || dissatisfiedWithOutcome)

def referralRequired28_15 (eligibleRequestMadeToInstitution : Bool) : Bool :=
  eligibleRequestMadeToInstitution

def examinationRequired28_16 (recordSentToAuthority : Bool) : Bool :=
  recordSentToAuthority

def conciliationOrMediationAvailable28_16 (partiesConsent : Bool) : Bool :=
  partiesConsent

def mediationConditions28_16 (daysSinceFirstSession : Nat) (partiesConsentToExtension free :
    Bool) : Bool :=
  (daysSinceFirstSession <= 60 || partiesConsentToExtension) && free

def statementsInadmissible28_17 (judicialOrAdjudicativeForum saidOrWrittenInSession
    partiesAgreeOtherwise : Bool) : Bool :=
  judicialOrAdjudicativeForum && saidOrWrittenInSession && !partiesAgreeOtherwise

def intermediaryProtected28_17 (judicialOrAdjudicativeForum mediatorOrConciliator
    informationLearnedOrDocumentPreparedOrObtainedInFunctions : Bool) : Bool :=
  judicialOrAdjudicativeForum && mediatorOrConciliator &&
    informationLearnedOrDocumentPreparedOrObtainedInFunctions

def accessRightExcluded28_17 (documentInConciliationOrMediationRecord : Bool) : Bool :=
  documentInConciliationOrMediationRecord

def complaintRecordDisclosureBar28_18 (authorityHasComplaintRecord
    originatingInstitutionAuthorized : Bool) : Bool :=
  authorityHasComplaintRecord && !originatingInstitutionAuthorized

def complaintReportSufficient28_19 (sentOnAuthorityDate coversAuthorityPeriod
    concernsComplaintsPolicy givesNumberAndNatureRegistered : Bool) : Bool :=
  sentOnAuthorityDate && coversAuthorityPeriod && concernsComplaintsPolicy &&
    givesNumberAndNatureRegistered

def bankClientException28_20 (clientBankOrOtherFinancialInstitution chapterVIProvision
    firstParagraph28_11 : Bool) : Bool :=
  clientBankOrOtherFinancialInstitution && chapterVIProvision && !firstParagraph28_11

def financialManagementSufficient28_21 (governanceAndLegalCompliance adequateAssetsForLiabilitiesAsDue
    adequateCapitalForSustainability usualDemandDepositTimingAndExtentAccountedFor : Bool) : Bool :=
  governanceAndLegalCompliance && adequateAssetsForLiabilitiesAsDue && adequateCapitalForSustainability &&
    usualDemandDepositTimingAndExtentAccountedFor

def managementPracticesDemonstrable28_22 (ableToDemonstrateToAuthority : Bool) : Bool :=
  ableToDemonstrateToAuthority

def fidelityInsuranceSufficient28_23 (holdsFidelityInsurance
    amountAuthorityConsidersSufficient : Bool) : Bool :=
  holdsFidelityInsurance && amountAuthorityConsidersSufficient

def complianceProgramOrderAvailable28_24 (authorityConsidersCapitalInadequate priorNoticeOfIntention
    quebecAuthorizedInstitution mayHinderHomeRegulator : Bool) (daysToSubmitObservations : Nat) :
    Bool :=
  authorityConsidersCapitalInadequate && priorNoticeOfIntention && daysToSubmitObservations >= 10 &&
    (quebecAuthorizedInstitution || !mayHinderHomeRegulator)

def programContentsSufficient28_25 (requiredMeasuresDescribed deadlinesSpecified : Bool) : Bool :=
  requiredMeasuresDescribed && deadlinesSpecified

def programSubmissionRequired28_26 (programAdopted : Bool) : Bool :=
  programAdopted

def programImplementationRequired28_27 (approvedByAuthority : Bool) : Bool :=
  approvedByAuthority

def programReportingRequired28_28 (mustImplementProgram authorityRequiresReport : Bool) : Bool :=
  mustImplementProgram && authorityRequiresReport

end QuebecLaw.DepositProtection.AuthorizationAndPrudentialDuties
