import Std

namespace QuebecLaw.FinancialCooperatives.FederationStandardsAndComplaintReview

/-- Section 366. The mandatary is either the federation or a legal person
or partnership it selected. -/
def mayActAsCreditUnionMandatary (membersBenefitFromSection365Service
    federationOrItsSelectedLegalPersonOrPartnership : Prop) : Prop :=
  membersBenefitFromSection365Service ∧ federationOrItsSelectedLegalPersonOrPartnership

def federationMayExerciseCreditUnionPower (federationActsAsMandatary
    powerExercisableByCreditUnion : Prop) : Prop :=
  federationActsAsMandatary ∧ powerExercisableByCreditUnion

/-- Section 366.1. -/
def federationFinancialReportProcedureComplies (preparesCreditUnionReports
    determinesPreparationProcedure submitsProcedureToAuthorityForApproval : Prop) : Prop :=
  preparesCreditUnionReports ∧ determinesPreparationProcedure ∧
    submitsProcedureToAuthorityForApproval

/-- Section 367. -/
def federationContractBindsCreditUnion (federationContractedWithThirdParty
    creditUnionUsesStipulatedBenefit membersUseStipulatedBenefit : Prop) : Prop :=
  federationContractedWithThirdParty ∧
    (creditUnionUsesStipulatedBenefit ∨ membersUseStipulatedBenefit)

/-- Section 368. -/
def ancillaryServiceSupplyPermitted (ancillaryToMainActivities federationAlreadyUsesService
    forOwnMembersOrFinancialGroupBenefit : Prop) : Prop :=
  ancillaryToMainActivities ∧ federationAlreadyUsesService ∧ forOwnMembersOrFinancialGroupBenefit

/-- Section 369, topics for which the federation must adopt standards. -/
inductive MandatoryStandardSubject where
  | commercialPractices | section135FinancialReportContents | chiefManagerEmployment
  | capitalAndAssets | complaintsAndDisputes | investments | doubtfulDebtAndContingentLossReserves
  deriving DecidableEq

def mandatoryStandardSubjects : List MandatoryStandardSubject :=
  [.commercialPractices, .section135FinancialReportContents, .chiefManagerEmployment,
    .capitalAndAssets, .complaintsAndDisputes, .investments, .doubtfulDebtAndContingentLossReserves]

def approvalExpresslyRequiredBySection369 (subject : MandatoryStandardSubject) : Bool :=
  subject == .section135FinancialReportContents

/-- Section 375. -/
inductive FederationStandardFeature where
  | classOfPersonsOrPartnerships | classOfActivitiesOrOperations | classConditionsRestrictionsOrTerms
  | measuresAfterNonCompliance

def standardMayInclude (_feature : FederationStandardFeature)
    (standardAdoptedRegardingCreditUnions : Prop) : Prop :=
  standardAdoptedRegardingCreditUnions

/-- Section 376. -/
def adoptedRulesTransmitted (bylawsSentToAuthority standardsSentToAuthority : Prop) : Prop :=
  bylawsSentToAuthority ∧ standardsSentToAuthority

/-- Section 382. -/
def federationMayLimitAllocationPower (memberCreditUnion
    concernsSurplusEarningsOrShareableReserves : Prop) : Prop :=
  memberCreditUnion ∧ concernsSurplusEarningsOrShareableReserves

/-- Section 382.1. Both the affected member and the credit union have an
opportunity to make observations before suspension or expulsion. -/
def memberSuspensionOrExpulsionPermitted (federationFindsUnacceptableFinancialRisk
    federationFindsConductContraryToUnionInterests memberGivenWrittenGrounds memberOpportunityToRespond
    creditUnionInformedOfIntention creditUnionOpportunityToRespond : Prop) : Prop :=
  (federationFindsUnacceptableFinancialRisk ∨ federationFindsConductContraryToUnionInterests) ∧
    memberGivenWrittenGrounds ∧ memberOpportunityToRespond ∧ creditUnionInformedOfIntention ∧
    creditUnionOpportunityToRespond

def memberDecisionFollowUpComplies (federationInformedUnion unionInformedMember
    unionEnteredDecisionInRegister : Prop) : Prop :=
  federationInformedUnion ∧ unionInformedMember ∧ unionEnteredDecisionInRegister

/-- Section 383. -/
def memberCreditUnionOwesAssessment (memberOfFederation assessmentValidlyFixed : Prop) : Prop :=
  memberOfFederation ∧ assessmentValidlyFixed

/-- Section 384. -/
def specialServiceAssessmentPermitted (creditUnionAgreedToUseSpecialServices
    setByFederationBoardResolution : Prop) : Prop :=
  creditUnionAgreedToUseSpecialServices ∧ setByFederationBoardResolution

/-- Section 385. -/
def assessmentReportRequired (reportRequiredUnderFederationStandards
    purposeDeterminingAssessmentAmount : Prop) : Prop :=
  reportRequiredUnderFederationStandards ∧ purposeDeterminingAssessmentAmount

/-- Section 385.1. -/
def complaintExaminationPolicyComplies (adoptedPolicyCoversComplaintsOfMemberCreditUnionClients :
    Prop) : Prop :=
  adoptedPolicyCoversComplaintsOfMemberCreditUnionClients

/-- Section 385.2. -/
def complaintRegisterComplies (keepsRegisterOfRecordsSubmittedForExamination : Prop) : Prop :=
  keepsRegisterOfRecordsSubmittedForExamination

/-- Section 385.3. -/
def complaintReceiptNoticeComplies (daysAfterReceipt : Nat)
    (noticeSentToComplainant statesReceiptDate statesAuthorityReviewRight : Prop) : Prop :=
  daysAfterReceipt ≤ 10 ∧ noticeSentToComplainant ∧ statesReceiptDate ∧ statesAuthorityReviewRight

/-- Section 385.4. -/
def federationMustTransmitComplaintForReview (recordSentToFederation
    dissatisfiedWithExaminationOrOutcome requestedAuthorityReviewThroughFederation : Prop) : Prop :=
  recordSentToFederation ∧ dissatisfiedWithExaminationOrOutcome ∧
    requestedAuthorityReviewThroughFederation

/-- Section 385.5. -/
def incorporatedComplaintSections : List (Nat × Nat) := [(131, 4), (131, 5), (131, 6)]

/-- Section 385.6. Dates are comparable encodings supplied by the caller. -/
def complaintExaminationReportComplies (filedOn authoritySetDate : Nat)
    (concernsSection385_1Policy statesNumberAndNatureOfRegisteredRecords coversAuthoritySetPeriod :
      Prop) : Prop :=
  filedOn = authoritySetDate ∧ concernsSection385_1Policy ∧ statesNumberAndNatureOfRegisteredRecords ∧
    coversAuthoritySetPeriod

/-- Section 386. -/
def federationInspectionDutyComplies (establishesCreditUnionInspectionService
    maintainsCreditUnionInspectionService : Prop) : Prop :=
  establishesCreditUnionInspectionService ∧ maintainsCreditUnionInspectionService

end QuebecLaw.FinancialCooperatives.FederationStandardsAndComplaintReview
