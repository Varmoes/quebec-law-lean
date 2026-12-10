import Std

namespace QuebecLaw.DepositProtection.AuditsAndAuthorizationReview

/-- Section 28.59. -/
def booksAndAccountsAuditAssignmentComplies (auditorAssigned : Prop) : Prop := auditorAssigned

/-- Section 28.60, including the exception for institutions active across Canada. -/
def auditorQualified (quebecOrderMember publicAccountancyPermit quebecAuthorizedInstitution
    activeInQuebecAndElsewhereInCanada equivalentAuthorizationElsewhereInCanada : Prop) : Prop :=
  (quebecOrderMember ∧ publicAccountancyPermit) ∨
    (¬ quebecAuthorizedInstitution ∧ activeInQuebecAndElsewhereInCanada ∧
      equivalentAuthorizationElsewhereInCanada)

/-- Section 28.61. -/
def auditorSelectionComplies (constitutingActAuditorQualified constitutingActAuditorAssigned
    alternativeQualifiedAuditorAssigned : Prop) : Prop :=
  (constitutingActAuditorQualified ∧ constitutingActAuditorAssigned) ∨
    (¬ constitutingActAuditorQualified ∧ alternativeQualifiedAuditorAssigned)

/-- Section 28.62, events terminating an auditor's term. -/
inductive AuditorTermEndingEvent where
  | successorAppointed | death | resignation | dismissal | bankruptcy
  | adultTutorshipInstituted | protectionMandateHomologated | lostRequiredQualifications

/-- Section 28.63. -/
def auditorDepartureNoticeTimely (daysAfterTermEnded : Nat) (authorityNotified : Prop) : Prop :=
  daysAfterTermEnded ≤ 10 ∧ authorityNotified

/-- Section 28.64. -/
def authorityMayAppointAuditorAndFixPay (institutionMissedAuthorityAssignmentDeadline : Prop) :
    Prop :=
  institutionMissedAuthorityAssignmentDeadline

/-- Section 28.65. Authority permission changes the notice interval. -/
def auditorDismissalNoticeComplies (priorNoticeDays : Nat)
    (writtenNoticeWithReasons sentCopyToAuthority authorityAuthorizedEarlierDismissal : Prop) :
    Prop :=
  writtenNoticeWithReasons ∧ sentCopyToAuthority ∧
    (10 ≤ priorNoticeDays ∨ authorityAuthorizedEarlierDismissal)

/-- Section 28.66. -/
def departureDeclarationRequired (resigned believesDismissedForFunctionOrBusinessReasons :
    Prop) : Prop :=
  resigned ∨ believesDismissedForFunctionOrBusinessReasons

def departureDeclarationComplies (daysAfterResignationLetterOrLearningOfDismissal : Nat)
    (writtenReasonsSentToAuthority copySentToSecretary : Prop) : Prop :=
  daysAfterResignationLetterOrLearningOfDismissal ≤ 10 ∧ writtenReasonsSentToAuthority ∧
    copySentToSecretary

/-- Section 28.67. -/
def incomingAuditorInquiryComplies (askedBeforeAccepting formerAuditorDeclared
    secretaryGaveCopy : Prop) : Prop :=
  askedBeforeAccepting ∧ (formerAuditorDeclared → secretaryGaveCopy)

/-- Section 28.68. -/
def auditorInformationRequestCovered (requestedInCourseOfFunctions concernsInstitution
    concernsControlledGroup concernsFinanciallyConsolidatedGroup : Prop) : Prop :=
  requestedInCourseOfFunctions ∧
    (concernsInstitution ∨ concernsControlledGroup ∨ concernsFinanciallyConsolidatedGroup)

/-- Section 28.69. -/
def needsOrdinaryAuditReport (awareOfLikelyAppreciableLimitOnFulfillingObligations
    believesRefusalOrOmissionHindersFunctions : Prop) : Prop :=
  awareOfLikelyAppreciableLimitOnFulfillingObligations ∨ believesRefusalOrOmissionHindersFunctions

def ordinaryAuditReportFollowupComplies (reportSentToBoard applicableAttorneyReceivedCopy
    boardSawToCorrection : Prop) : Prop :=
  reportSentToBoard ∧ applicableAttorneyReceivedCopy ∧ boardSawToCorrection

/-- Section 28.70. -/
def needsFinancialMisstatementReport (awareOfErrorOrMisstatementInAuditedStatements
    auditorConsidersMaterial : Prop) : Prop :=
  awareOfErrorOrMisstatementInAuditedStatements ∧ auditorConsidersMaterial

def boardSharedMisstatementReportTimely (daysAfterReceipt : Nat)
    (copySentToShareholdersOrOtherMembers : Prop) : Prop :=
  daysAfterReceipt ≤ 15 ∧ copySentToShareholdersOrOtherMembers

/-- Section 28.71. -/
def mustEscalateUncorrectedAuditReport (section28_69ReportExists auditorFindsSituationUncorrected :
    Prop) : Prop :=
  section28_69ReportExists ∧ auditorFindsSituationUncorrected

def escalationContentComplies (reportCopy relevantLaterEvents otherInformationAuditorDeemsRelevant :
    Prop) : Prop :=
  reportCopy ∧ relevantLaterEvents ∧ otherInformationAuditorDeemsRelevant

/-- Section 28.72. -/
def civilLiabilityProtectionApplies (goodFaith coveredAuditorReportOrDeclaration
    providedRequestedInformationOrDocumentsUnderSection28_68 : Prop) : Prop :=
  goodFaith ∧ (coveredAuditorReportOrDeclaration ∨
    providedRequestedInformationOrDocumentsUnderSection28_68)

/-- Section 28.73. -/
inductive AuditOrder where
  | continueAnnual | broadenAnnual | specialAudit

def mayOrderAdditionalAudit (_order : AuditOrder) (authorityConsidersNecessary : Prop) : Prop :=
  authorityConsidersNecessary

def institutionMustPayAdditionalAuditExpenses (incurredUnderAdditionalAuditOrder approvedByAuthority :
    Prop) : Prop :=
  incurredUnderAdditionalAuditOrder ∧ approvedByAuthority

/-- Section 28.74. -/
inductive AppraisalSubject where
  | reportedAsset | propertyGuaranteeingLoan
  deriving DecidableEq

def appraisalSubject (assetIsLoanGuaranteedByProperty : Bool) : AppraisalSubject :=
  if assetIsLoanGuaranteedByProperty then .propertyGuaranteeingLoan else .reportedAsset

def mayRequireAccountsCorrection (appraisalResultsJustifyModification : Prop) : Prop :=
  appraisalResultsJustifyModification

/-- Section 28.75. -/
def appraisalObservationsAllowedEnoughTime (daysAllowedBeforeExerciseOfPower : Nat) : Prop :=
  10 ≤ daysAllowedBeforeExerciseOfPower

/-- Section 28.76. -/
def appraisalCostsBorneByInstitution (authorityDecidedAppraisalUnderSection28_74
    authorityDecidedOtherwiseOnCosts : Prop) : Prop :=
  authorityDecidedAppraisalUnderSection28_74 ∧ ¬ authorityDecidedOtherwiseOnCosts

/-- Section 28.77. -/
def semiannualInvestmentAndLoanStatementComplies (certifyingDirectors : Nat)
    (reportsPrecedingHalfYearChanges sentToAuthorityOnRequiredDate usesAuthorityForm : Prop) : Prop :=
  2 ≤ certifyingDirectors ∧ reportsPrecedingHalfYearChanges ∧ sentToAuthorityOnRequiredDate ∧
    usesAuthorityForm

/-- Section 28.78. -/
def complianceDocumentDeliverySatisfiesDirections (sentToAuthority prescribedContent
    prescribedForm prescribedTimeOrIntervals : Prop) : Prop :=
  sentToAuthority ∧ prescribedContent ∧ prescribedForm ∧ prescribedTimeOrIntervals

/-- Section 28.79. -/
inductive InformationRequestRecipient where
  | institution | institutionControlHolder | financialGroupMember | auditor

def section28_79ResponseTimely (_recipient : InformationRequestRecipient)
    (replyDate authorityDeadline : Nat) : Prop :=
  replyDate ≤ authorityDeadline

/-- Section 28.80. The name and address condition applies to becoming or
intending to become a holder. The caller supplies the applicable trigger date. -/
inductive HoldingNoticeEvent where
  | becomesOrIntendsControl | ceasesControl | becomesOrIntendsSignificantInterest
  | ceasesSignificantInterest

def holdingNoticeRequired (event : HoldingNoticeEvent) (institutionIsBusinessCorporation : Prop) :
    Prop :=
  match event with
  | .becomesOrIntendsControl | .ceasesControl => True
  | .becomesOrIntendsSignificantInterest | .ceasesSignificantInterest =>
    institutionIsBusinessCorporation

def holdingNoticeWithinLimit (daysAfterTrigger : Nat) : Prop := daysAfterTrigger ≤ 10

/-- Section 28.81. -/
def authorizationReviewTriggered (initiatedByAuthority validDivisionIIIApplication
    notifiedOfCoveredDivisionIVOperation : Prop) : Prop :=
  initiatedByAuthority ∨ validDivisionIIIApplication ∨ notifiedOfCoveredDivisionIVOperation

/-- Section 28.82. -/
inductive AuthorizationReviewOutcome where
  | maintain | attachConditionsOrRestrictions | removeConditionsOrRestrictions | revoke | suspend

/-- Section 28.83. On own-initiative review, changed outcomes follow Chapter XI. -/
def ownInitiativeReviewOutcomeComplies (outcome : AuthorizationReviewOutcome)
    (authorityConsidersNecessaryForCompliance followsChapterXI : Prop) : Prop :=
  authorityConsidersNecessaryForCompliance ∧
    match outcome with
    | .maintain => True
    | .removeConditionsOrRestrictions => False
    | .attachConditionsOrRestrictions | .revoke | .suspend => followsChapterXI

/-- Section 28.84. -/
def removalReviewRequired (institutionAppliedToRemoveExistingConditionOrRestriction : Prop) : Prop :=
  institutionAppliedToRemoveExistingConditionOrRestriction

/-- Section 28.85. -/
def reviewApplicationComplete (identifiesExistingConditionOrRestriction explainsReasons
    includesPrescribedInformation includesPrescribedCostsAndFees : Prop) : Prop :=
  identifiesExistingConditionOrRestriction ∧ explainsReasons ∧
    includesPrescribedInformation ∧ includesPrescribedCostsAndFees

/-- Section 28.86. -/
def mustReviewOnReceipt (applicationAndRequiredInformationCostsAndFeesReceived : Prop) : Prop :=
  applicationAndRequiredInformationCostsAndFeesReceived

def reviewDecisionJustificationSent (documentExplainsDecision sentToInstitution : Prop) : Prop :=
  documentExplainsDecision ∧ sentToInstitution

/-- Section 29. Treat cessation of control as a transfer of all group assets
for an authorized Québec institution. -/
inductive OperationNotice where
  | amalgamation | homeRegulatorChanges | juridicalFormChangesOrPatrimonyDivided | nameChanges
  | acquisitionOfAssets | transferOfAssets | becomesControlHolder | ceasesControl

def operationNoticeTriggersReview (operation : OperationNotice)
    (notified authorizedQuebecInstitution significantEffect : Prop) : Prop :=
  notified ∧
    match operation with
    | .amalgamation | .homeRegulatorChanges | .juridicalFormChangesOrPatrimonyDivided
    | .nameChanges => True
    | .acquisitionOfAssets | .transferOfAssets | .becomesControlHolder | .ceasesControl =>
      authorizedQuebecInstitution ∧ significantEffect

/-- Section 30. With a positive prior fiscal-year-end baseline, a change of
at most 5% is deemed without significant effect. Supply the absolute change
attributable to the operation and amounts in a common monetary unit. -/
def variationDeemedNotSignificant (assetVariation priorYearEndAssetValue : Nat) : Prop :=
  0 < priorYearEndAssetValue ∧ 20 * assetVariation ≤ priorYearEndAssetValue

end QuebecLaw.DepositProtection.AuditsAndAuthorizationReview
