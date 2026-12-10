import Std

namespace QuebecLaw.Insurers.AuditsAndAuthorizationReview

/-- Section 118, events ending an actuary's or auditor's term. -/
inductive TermEndingEvent where
  | successorAppointed | death | resignation | dismissal | bankruptcy
  | adultTutorshipInstituted | protectionMandateHomologated | lostRequiredQualifications

/-- Section 119. -/
def departureNoticeTimely (daysAfterTermEnded : Nat) (authorityNotified : Prop) : Prop :=
  daysAfterTermEnded ≤ 10 ∧ authorityNotified

/-- Section 120. -/
def authorityMayAppointAndSetRemuneration (insurerMissedAuthorityAssignmentDeadline : Prop) :
    Prop :=
  insurerMissedAuthorityAssignmentDeadline

/-- Section 121. -/
def dismissalNoticeComplies (priorNoticeDays : Nat)
    (writtenNoticeWithReasons copySentToAuthority authorityAuthorizedEarlierDismissal : Prop) :
    Prop :=
  writtenNoticeWithReasons ∧ copySentToAuthority ∧
    (10 ≤ priorNoticeDays ∨ authorityAuthorizedEarlierDismissal)

/-- Sections 122 and 123. -/
inductive DeclarationContact where
  | secretary | reciprocalUnionRepresentative
  deriving DecidableEq

def declarationContact (isAuthorizedReciprocalUnion : Bool) : DeclarationContact :=
  if isAuthorizedReciprocalUnion then .reciprocalUnionRepresentative else .secretary

def departureDeclarationRequired (resigned believesDismissalConnectedToFunctionsOrBusiness : Prop) :
    Prop :=
  resigned ∨ believesDismissalConnectedToFunctionsOrBusiness

def declarationDeliveryComplies (daysAfterLetterOrLearningOfDismissal : Nat)
    (writtenReasonsSentToAuthority copySentToApplicableContact : Prop) : Prop :=
  daysAfterLetterOrLearningOfDismissal ≤ 10 ∧ writtenReasonsSentToAuthority ∧
    copySentToApplicableContact

def incomingProfessionalInquiryComplies (askedApplicableContactBeforeAccepting predecessorDeclared
    copyProvided : Prop) : Prop :=
  askedApplicableContactBeforeAccepting ∧ (predecessorDeclared → copyProvided)

/-- Section 124. -/
def recordsRequestCovered (requestedInCourseOfFunctions concernsInsurer concernsControlledGroup
    concernsFinanciallyConsolidatedGroup : Prop) : Prop :=
  requestedInCourseOfFunctions ∧
    (concernsInsurer ∨ concernsControlledGroup ∨ concernsFinanciallyConsolidatedGroup)

/-- Section 125. -/
inductive ProfessionalRole where
  | actuary | auditor

def financialSituationReportRequired (role : ProfessionalRole)
    (findsMaterialAdverseEffectsOrRisk findsLikelyAppreciableLimitOnObligations
      believesDisclosureFailureHindersDuties : Prop) : Prop :=
  believesDisclosureFailureHindersDuties ∨
    match role with
    | .actuary => findsMaterialAdverseEffectsOrRisk
    | .auditor => findsLikelyAppreciableLimitOnObligations

def reportRoutingComplies (sentToBoard sentToOtherProfessional applicableAttorneyReceivedCopy :
    Prop) : Prop :=
  sentToBoard ∧ sentToOtherProfessional ∧ applicableAttorneyReceivedCopy

/-- Section 126. -/
def mustEscalateUncorrectedReport (section125ReportExists authorFindsSituationUncorrected : Prop) :
    Prop :=
  section125ReportExists ∧ authorFindsSituationUncorrected

def escalationIncludesRequiredMaterial (copyOfReport relevantEventsSinceReport
    otherInformationAuthorDeemsRelevant : Prop) : Prop :=
  copyOfReport ∧ relevantEventsSinceReport ∧ otherInformationAuthorDeemsRelevant

/-- Section 127. -/
def civilLiabilityProtectionApplies (goodFaith qualifyingProfessionalDeclarationOrReport
    providedInformationOrRecordsUnderSection124 : Prop) : Prop :=
  goodFaith ∧ (qualifyingProfessionalDeclarationOrReport ∨ providedInformationOrRecordsUnderSection124)

/-- Section 128. -/
def actuarialReportingComplies (completedOnAuthorityDates financialStudyWithForecastAndRepercussions
    reserveReportWithAuthorityRequiredInformation reserveCertificate
    studyAndReportSentToBoardAndAuditor presentedToBoardOrCommitteeAsDirected : Prop) : Prop :=
  completedOnAuthorityDates ∧ financialStudyWithForecastAndRepercussions ∧
    reserveReportWithAuthorityRequiredInformation ∧ reserveCertificate ∧
    studyAndReportSentToBoardAndAuditor ∧ presentedToBoardOrCommitteeAsDirected

/-- Section 129. -/
def actuarialStandardsCompliedWith (generallyAcceptedActuarialStandards appliedAuthorityStandard :
    Prop) : Prop :=
  generallyAcceptedActuarialStandards ∨ appliedAuthorityStandard

/-- Section 130, audit scope for an insurer outside the specified Canadian categories. -/
inductive ForeignInsurerAuditScope where
  | quebecActivities | canadaWideActivities
  deriving DecidableEq

def foreignInsurerAuditScope (insurerChoosesCanadaWide : Bool) : ForeignInsurerAuditScope :=
  if insurerChoosesCanadaWide then .canadaWideActivities else .quebecActivities

/-- Section 131. -/
inductive SupervisoryAuditOrStudy where
  | actuarialStudy | continuedAnnualAudit | expandedAnnualAudit | specialAudit

def mayOrderSupervisoryAuditOrStudy (_kind : SupervisoryAuditOrStudy)
    (authorityConsidersNecessary : Prop) : Prop :=
  authorityConsidersNecessary

def insurerMustPayApprovedStudyOrAuditExpenses (incurredUnderSupervisoryOrder
    authorityApprovedExpenses : Prop) : Prop :=
  incurredUnderSupervisoryOrder ∧ authorityApprovedExpenses

/-- Section 132. -/
def annualStatementComplies (certifyingDirectors : Nat)
    (asAtSpecifiedDate includesSection130AuditedStatements sentInPrescribedFormContentAndTime : Prop) :
    Prop :=
  2 ≤ certifyingDirectors ∧ asAtSpecifiedDate ∧ includesSection130AuditedStatements ∧
    sentInPrescribedFormContentAndTime

/-- Section 133. -/
def annualAdditionalFilingsComply (filedOnAuthorityDates constitutingActStatements auditorReports
    actuarialStudyReportAndCertificate applicableResumesFiledOrPreviouslySent : Prop) : Prop :=
  filedOnAuthorityDates ∧ constitutingActStatements ∧ auditorReports ∧
    actuarialStudyReportAndCertificate ∧ applicableResumesFiledOrPreviouslySent

/-- Section 134. -/
def mayRequireAssetAppraisal (authorityConsidersReportedAssetOvervalued : Prop) : Prop :=
  authorityConsidersReportedAssetOvervalued

inductive AppraisalTarget where
  | asset | propertyGuaranteeingLoan
  deriving DecidableEq

def requiredAppraisalTarget (assetIsLoanGuaranteedByProperty : Bool) : AppraisalTarget :=
  if assetIsLoanGuaranteedByProperty then .propertyGuaranteeingLoan else .asset

/-- Section 135. -/
def preAppraisalOpportunityComplies (observationDaysAllowedBeforeExercise : Nat) : Prop :=
  10 ≤ observationDaysAllowedBeforeExercise

/-- Section 136. -/
def insurerBearsAppraisalCosts (authorityDecidedAppraisalUnderSection134
    authorityDecidedOtherwiseOnCosts : Prop) : Prop :=
  authorityDecidedAppraisalUnderSection134 ∧ ¬ authorityDecidedOtherwiseOnCosts

/-- Section 136.1. Acquisitions of control under s. 9(1) are included only
when the operation has no significant effect. -/
def groupControlSubjectToSemiannualNotice (inApplicableSixMonthWindow
    becameHolderUnderSection9_1 hasSignificantEffect becameHolderUnderSection9_2To6 : Prop) :
    Prop :=
  inApplicableSixMonthWindow ∧
    ((becameHolderUnderSection9_1 ∧ ¬ hasSignificantEffect) ∨ becameHolderUnderSection9_2To6)

/-- Section 137. -/
def complianceDocumentsComply (transmittedToAuthority contentMatches formMatches timingMatches :
    Prop) : Prop :=
  transmittedToAuthority ∧ contentMatches ∧ formMatches ∧ timingMatches

def specialMembershipListsComply (isLloyds quebecUnderwritersListSentAndCurrent
    authorizedReciprocalUnion membersListSentAndCurrent : Prop) : Prop :=
  (isLloyds → quebecUnderwritersListSentAndCurrent) ∧
    (authorizedReciprocalUnion → membersListSentAndCurrent)

/-- Section 138. -/
inductive AuthorityRequestRecipient where
  | insurer | controlHolder | financialGroupMember | actuary | auditor
  | reciprocalUnionAttorney | reciprocalUnionRepresentative | reciprocalUnionMember

def authorityRequestResponseTimely (_recipient : AuthorityRequestRecipient)
    (replyDate authorityDeadline : Nat) : Prop :=
  replyDate ≤ authorityDeadline

/-- Section 139. Supply the date of the applicable statutory trigger. -/
def controlOrInterestNoticeTimely (daysAfterTrigger : Nat) (authorityNotified : Prop) : Prop :=
  daysAfterTrigger ≤ 10 ∧ authorityNotified

/-- Section 140. -/
def authorizationReviewTriggered (authorityInitiated qualifyingDivisionIIIApplication
    notifiedOfCoveredDivisionIVOperation : Prop) : Prop :=
  authorityInitiated ∨ qualifyingDivisionIIIApplication ∨ notifiedOfCoveredDivisionIVOperation

/-- Section 141. -/
inductive ReviewOutcome where
  | maintain | attachConditionsOrRestrictions | removeConditionsOrRestrictions | revoke | suspend

/-- Section 142. -/
def ownInitiativeReviewOutcomeComplies (outcome : ReviewOutcome)
    (authorityConsidersNecessaryForCompliance followsChapterX : Prop) : Prop :=
  authorityConsidersNecessaryForCompliance ∧
    match outcome with
    | .maintain => True
    | .removeConditionsOrRestrictions => False
    | .attachConditionsOrRestrictions | .revoke | .suspend => followsChapterX

/-- Section 143. -/
def removalApplicationRequiresReview (insurerAppliedToWithdrawAttachedConditionOrRestriction :
    Prop) : Prop :=
  insurerAppliedToWithdrawAttachedConditionOrRestriction

/-- Section 144. -/
def reviewApplicationComplete (identifiesTerm givesReasons prescribedInformationIncluded
    prescribedCostsAndFeesIncluded : Prop) : Prop :=
  identifiesTerm ∧ givesReasons ∧ prescribedInformationIncluded ∧ prescribedCostsAndFeesIncluded

/-- Section 145. -/
def mustReviewCompleteApplication (applicationAndRequiredInformationCostsAndFeesReceived : Prop) :
    Prop :=
  applicationAndRequiredInformationCostsAndFeesReceived

def reviewDecisionReasonsDelivered (documentJustifiesDecision sentToInsurer : Prop) : Prop :=
  documentJustifiesDecision ∧ sentToInsurer

/-- Section 146. Cessation of control is a deemed transfer of all group
assets and remains subject to the significance requirement. -/
inductive ReviewOperation where
  | amalgamation | homeRegulatorChanges | juridicalFormChangesOrPatrimonyDivided | nameChanges
  | acquisitionOfAssets | transferOfAssets | becomesControlHolderUnderSection9_1 | ceasesControl
  | mutualCompanyWithdrawsFromFederation

def operationNoticeRequiresReview (operation : ReviewOperation)
    (notified authorizedQuebecInsurer significantEffect mutualFederationMember : Prop) : Prop :=
  notified ∧
    match operation with
    | .amalgamation | .homeRegulatorChanges | .juridicalFormChangesOrPatrimonyDivided
    | .nameChanges => True
    | .acquisitionOfAssets | .transferOfAssets | .becomesControlHolderUnderSection9_1
    | .ceasesControl => authorizedQuebecInsurer ∧ significantEffect
    | .mutualCompanyWithdrawsFromFederation => mutualFederationMember

end QuebecLaw.Insurers.AuditsAndAuthorizationReview
