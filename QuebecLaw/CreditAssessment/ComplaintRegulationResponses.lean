/-! Partial original-text model of A-8.2, r. 2, sections 20–38. -/
namespace QuebecLaw.CreditAssessment.ComplaintRegulationResponses

/-- Section 20. Registry information must be entered as soon as available. -/
def complaintRegisterCompliant (complaintReceived recordedWithoutDelay
    policyOrGuidelineInformationEnteredAsAvailable : Prop) : Prop :=
  complaintReceived → recordedWithoutDelay ∧ policyOrGuidelineInformationEnteredAsAvailable

/-- Section 21. The acknowledgement is the registration-date notice under
the applicable enabling Act, including A-8.2, section 39. -/
def acknowledgementServesAsRegistrationDateNotice
    (notifiesRegistrationDate sentUnderApplicableEnablingAct : Prop) : Prop :=
  notifiesRegistrationDate ∧ sentUnderApplicableEnablingAct

structure AcknowledgementDetails where
  referenceCode : Prop
  receiptDateDiffersFromRegistrationDate : Prop
  receiptDateGiven : Prop
  meansForObtainingProcessingInformation : Prop
  estimatedProcessingTimeAndFinalResponseDeadline : Prop
  linkOrCopyOfPolicySummary : Prop

def AcknowledgementDetails.complete (fields : AcknowledgementDetails) : Prop :=
  fields.referenceCode ∧
    (fields.receiptDateDiffersFromRegistrationDate → fields.receiptDateGiven) ∧
    fields.meansForObtainingProcessingInformation ∧
    fields.estimatedProcessingTimeAndFinalResponseDeadline ∧ fields.linkOrCopyOfPolicySummary

/-- Section 22, first paragraph. Section IV cases have a separate process. -/
def acknowledgementCompliant (sectionIVApplies writtenToComplainant
    rightToRequestAuthorityOrFederationReviewIncluded : Prop)
    (fields : AcknowledgementDetails) : Prop :=
  ¬ sectionIVApplies →
    writtenToComplainant ∧ rightToRequestAuthorityOrFederationReviewIncluded ∧ fields.complete

/-- Section 23. Days run from receipt of the complaint. -/
def extensionNoticeCompliant (asSoonAsPossible writtenToComplainant
    circumstancesJustifyingExtension finalResponseDueDate reviewRightAndMethod : Prop)
    (daysFromReceipt : Nat) : Prop :=
  asSoonAsPossible ∧ writtenToComplainant ∧ circumstancesJustifyingExtension ∧
    finalResponseDueDate ∧ reviewRightAndMethod ∧ daysFromReceipt ≤ 60

structure FinalResponse where
  identifiedAsFinal : Prop
  complaintSummarized : Prop
  reasonedConclusionAndOutcome : Prop
  authorityOrFederationReviewRightAndMethod : Prop
  settlementOfferMade : Prop
  acceptanceDeadlineIncluded : Prop
  contactDetailsAndSignatureOfHandler : Prop

/-- Section 24. -/
def finalResponseCompliant (response : FinalResponse) : Prop :=
  response.identifiedAsFinal ∧ response.complaintSummarized ∧ response.reasonedConclusionAndOutcome ∧
    response.authorityOrFederationReviewRightAndMethod ∧
    (response.settlementOfferMade → response.acceptanceDeadlineIncluded) ∧
    response.contactDetailsAndSignatureOfHandler

inductive SettlementOutcome where
  | offer (accepted : Prop)
  | noOffer (complainantAgreesWithOutcome : Prop)

def SettlementOutcome.complainantSatisfied : SettlementOutcome → Prop
  | .offer accepted | .noOffer accepted => accepted

/-- Section 25. The simplified route requires both timing and satisfaction. -/
def simplifiedProcessingApplies (informationCanBeCommunicatedByDay20 : Prop)
    (result : SettlementOutcome) : Prop :=
  informationCanBeCommunicatedByDay20 ∧ result.complainantSatisfied

/-- Section 26. This alternate assignment power concerns institutions and agents. -/
def alternateStaffAssignmentAllowed (financialInstitutionOrCreditAssessmentAgent
    sectionIVComplaint notAssignedToFunctionallySupervisedStaff alternateStaffQualified : Prop) :
    Prop :=
  financialInstitutionOrCreditAssessmentAgent ∧ sectionIVComplaint ∧
    notAssignedToFunctionallySupervisedStaff ∧ alternateStaffQualified

inductive ResponseMedium where
  | verbal | written

/-- Section 27. Either statutory medium is permissible. -/
def simplifiedResponseCompliant (_ : ResponseMedium)
    (afterAnalysis reasonedConclusionAndOutcome settlementOfferMade acceptanceDeadlineGiven : Prop) :
    Prop :=
  afterAnalysis ∧ reasonedConclusionAndOutcome ∧ (settlementOfferMade → acceptanceDeadlineGiven)

/-- Section 28 imports the five numbered fields of section 22(1). -/
def unsuccessfulSimplifiedNoticeCompliant (writtenToComplainant : Prop)
    (daysFromReceipt : Nat) (fields : AcknowledgementDetails) : Prop :=
  writtenToComplainant ∧ daysFromReceipt ≤ 20 ∧ fields.complete

/-- Section 29 provides a summary option. Section 34(9) is recorded separately. -/
def summaryMayBeAddedToFile (sectionIVApplies
    summarizesApplicableStatutoryDateNoticeAndSection27Information : Prop) : Prop :=
  sectionIVApplies ∧ summarizesApplicableStatutoryDateNoticeAndSection27Information

structure PolicySummary where
  submissionProcedureAndAvailableAssistance : Prop
  processingStages : Prop
  authorityFormAcceptedAndReferenced : Prop
  howToObtainProcessingInformation : Prop
  ordinaryProcessingDeadline : Prop
  applicableExtendedDeadlineAndUsualCircumstances : Prop
  authorityOrFederationReviewRightAndMethod : Prop

/-- Section 30. -/
def policySummaryCompliant (summary : PolicySummary) : Prop :=
  summary.submissionProcedureAndAvailableAssistance ∧ summary.processingStages ∧
    summary.authorityFormAcceptedAndReferenced ∧ summary.howToObtainProcessingInformation ∧
    summary.ordinaryProcessingDeadline ∧ summary.applicableExtendedDeadlineAndUsualCircumstances ∧
    summary.authorityOrFederationReviewRightAndMethod

/-- Section 31. The audience is clientele or, for an agent, subjects of held files. -/
def summaryWebsitePlacementCompliant (publishedOnWebsite readilyIdentifiableToApplicableAudience :
    Prop) : Prop :=
  publishedOnWebsite → readilyIdentifiableToApplicableAudience

/-- Section 32, first paragraph. File composition remains an input because
the original text cites section 16 here and section 18 in the associated penalty. -/
def authorityFileTransferCompliant (fileAsRequired transmittedUnderWebsiteTerms : Prop)
    (daysFromComplainantRequest : Nat) : Prop :=
  fileAsRequired ∧ transmittedUnderWebsiteTerms ∧ daysFromComplainantRequest ≤ 15

def officialContactDetailsCompliant (nameAndBusinessDetailsGiven : Prop)
    (daysFromAuthorityRequest : Nat) : Prop :=
  nameAndBusinessDetailsGiven ∧ daysFromAuthorityRequest ≤ 10

inductive SettlementCondition where
  | preventsAuthorityOrFederationReview | requiresWithdrawalOfAnotherComplaint
  | preventsContactWithNamedRegulatoryBody | other

/-- Section 33(1). -/
def settlementConditionProhibited : SettlementCondition → Prop
  | .other => False
  | _ => True

/-- Section 33(2). -/
def publicDesignationProhibited (publicCommunication usesOmbudsmanOrSimilarDesignation
    suggestsHandlersNotActingForRegulatedPerson : Prop) : Prop :=
  publicCommunication ∧ usesOmbudsmanOrSimilarDesignation ∧
    suggestsHandlersNotActingForRegulatedPerson

inductive AdministrativeViolation where
  | incompleteFile | staleFile | missingOrIncompleteAcknowledgement
  | missingOrIncompleteExtensionNotice | lateExtensionNotice | incompleteFinalResponse
  | missingOrIncompleteUnsuccessfulNotice | lateUnsuccessfulNotice | missingSection29Summary
  | incompletePolicySummary | lateOrMissingOfficialContact
  | lateOrMissingSettlementPerformance | improperRetention | improperAuthorityFileTransfer
  | restrictedReviewCondition | requiredComplaintWithdrawal | blockedRegulatorContact
  | misleadingPublicDesignation | missingRequiredFinalResponse

/-- Sections 34–36. Amounts are in dollars and imposition is discretionary. -/
def AdministrativeViolation.amountDollars : AdministrativeViolation → Nat
  | .incompleteFile | .staleFile | .missingOrIncompleteAcknowledgement
  | .missingOrIncompleteExtensionNotice | .lateExtensionNotice | .incompleteFinalResponse
  | .missingOrIncompleteUnsuccessfulNotice | .lateUnsuccessfulNotice | .missingSection29Summary
  | .incompletePolicySummary | .lateOrMissingOfficialContact => 1000
  | .lateOrMissingSettlementPerformance | .improperRetention | .improperAuthorityFileTransfer => 2500
  | .restrictedReviewCondition | .requiredComplaintWithdrawal | .blockedRegulatorContact
  | .misleadingPublicDesignation | .missingRequiredFinalResponse => 5000

def administrativePenaltyMayBeImposed
    (financialInstitutionOrCreditAssessmentAgent statutoryContraventionEstablished : Prop)
    (violation : AdministrativeViolation) (amountDollars : Nat) : Prop :=
  financialInstitutionOrCreditAssessmentAgent ∧ statutoryContraventionEstablished ∧
    amountDollars = violation.amountDollars

/-- Section 37. Exemption concerns dealer activities in Québec. -/
def dealerExempt (investmentOrMutualFundDealerMemberOfCIRO quebecDealerActivity
    equivalentCIRORulesApply authorityApprovedUnderE61Section74 : Prop) : Prop :=
  investmentOrMutualFundDealerMemberOfCIRO ∧ quebecDealerActivity ∧
    equivalentCIRORulesApply ∧ authorityApprovedUnderE61Section74

/-- Section 38. Date uses YYYYMMDD and reflects the originally published text. -/
def commencedUnderOriginalText (date : Nat) : Prop := 20250701 ≤ date

end QuebecLaw.CreditAssessment.ComplaintRegulationResponses
