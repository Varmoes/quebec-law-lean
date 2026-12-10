namespace QuebecLaw.FinancialCooperatives.AmalgamationAndInboundContinuance

def inspectionRecommendationsRequired (periodicalInspectionReportReceived : Prop) : Prop :=
  periodicalInspectionReportReceived

def specialMeetingMayBeCalledForInspectionMatter (matterRaisedInReport : Prop) : Prop :=
  matterRaisedInReport

def supervisoryAnnualReportCompliant (submittedToBoardAtFiscalYearEnd presentedAtAnnualMeeting
    conflictMeasuresCovered restrictedCreditExtended ethicsMeasuresCovered : Prop) : Prop :=
  submittedToBoardAtFiscalYearEnd ∧ presentedAtAnnualMeeting ∧ conflictMeasuresCovered ∧
    (restrictedCreditExtended → ethicsMeasuresCovered)

/-- Federation membership is optional. All federated participants must share one
federation; independent participants may join those participants. -/
def affiliationAllowsAmalgamation (memberships : List (Option Nat)) : Prop :=
  ∀ x y, some x ∈ memberships → some y ∈ memberships → x = y

structure AgreementFields where
  preparedInDuplicate : Prop
  successorNameAndHeadOfficeDistrict : Prop
  firstBoardAndSupervisoryMembersNamesAddresses : Prop
  laterBoardAndSupervisoryElectionMode : Prop
  shareInformationAndConversion : Prop
  conditionsAndRestrictions : Prop

def agreementCompliant (a : AgreementFields) : Prop :=
  a.preparedInDuplicate ∧ a.successorNameAndHeadOfficeDistrict ∧
    a.firstBoardAndSupervisoryMembersNamesAddresses ∧
    a.laterBoardAndSupervisoryElectionMode ∧ a.shareInformationAndConversion ∧
    a.conditionsAndRestrictions

def federationConsentCompliant (federatedCreditUnionParticipates federationConsents : Prop) :
    Prop :=
  federatedCreditUnionParticipates → federationConsents

inductive OptionalAgreementTerm where
  | nonAuxiliaryRecruitmentCharacteristic | allocationOfAccumulatedSurplus
  | completionOrganizationOrManagementMeasure

def specialResolutionCompliant (eachCreditUnionAdoptsAtSpecialMeeting signerDesignated
    secretaryAttestsMemberVote : Prop) : Prop :=
  eachCreditUnionAdoptsAtSpecialMeeting ∧ signerDesignated ∧ secretaryAttestsMemberVote

def meetingNoticeCompliant (statesMembersMayReceiveFreeCopy
    noticeAndAgreementSentToFederationWithinCallPeriod : Prop) : Prop :=
  statesMembersMayReceiveFreeCopy ∧ noticeAndAgreementSentToFederationWithinCallPeriod

def articlesPreparedCompliantly (allCreditUnionsAdopted jointPreparation
    constitutionParticularsExceptFounders successorNameAndDistrict : Prop) : Prop :=
  allCreditUnionsAdopted ∧ jointPreparation ∧ constitutionParticularsExceptFounders ∧
    successorNameAndDistrict

def articlesTransmissionCompliant (duplicate signedByEachAuthorizedSigner
    withinNineMonthsOfFirstAdoption : Prop) : Prop :=
  duplicate ∧ signedByEachAuthorizedSigner ∧ withinNineMonthsOfFirstAdoption

structure FilingMaterials where
  signedJointAuthorizationApplication : Prop
  copyOfAgreement : Prop
  certifiedResolutionsAndAttestations : Prop
  signedReasonsAndObjectives : Prop
  headOfficeAddressNotice : Prop
  fiscalYearAndAuditorNotice : Prop
  federationConsentDocumentIfRequired : Prop
  firstYearBudgetStatements : Prop

def filingMaterialsCompliant (f : FilingMaterials) : Prop :=
  f.signedJointAuthorizationApplication ∧ f.copyOfAgreement ∧ f.certifiedResolutionsAndAttestations ∧
    f.signedReasonsAndObjectives ∧ f.headOfficeAddressNotice ∧ f.fiscalYearAndAuditorNotice ∧
    f.federationConsentDocumentIfRequired ∧ f.firstYearBudgetStatements

def authorityMayRequireAmalgamationMaterials (forExaminingApplication : Prop) : Prop :=
  forExaminingApplication

def authorityMayAuthorizeAmalgamation (completeArticlesDocumentsFeesAndAdditionalMaterials
    advisable : Prop) : Prop :=
  completeArticlesDocumentsFeesAndAdditionalMaterials ∧ advisable

def amalgamationCertificationCompliant (section15Procedure endorsementOnEachCopy
    duplicateCertificateWithEffectiveDate copySentAndDepositedByRegistrar : Prop) : Prop :=
  section15Procedure ∧ endorsementOnEachCopy ∧ duplicateCertificateWithEffectiveDate ∧
    copySentAndDepositedByRegistrar

def amalgamationEffectsAttach (certificateEffectiveDateReached : Prop) : Prop :=
  certificateEffectiveDateReached

def federationMembershipContinuesByLaw (certificateEffectiveDateReached
    predecessorBelongedToFederation : Prop) : Prop :=
  certificateEffectiveDateReached ∧ predecessorBelongedToFederation

/-- Both numbers measure member-deposit liabilities in the same unit. -/
def absorptionThresholdMet (absorbed absorbing : Nat) : Prop := 4 * absorbed ≤ absorbing

def absorptionSuccessorRulesCompliant (officersAndElectionModeFromAbsorbing
    absorbingCapitalCompositionAndConvertedShares absorbingHeadOfficeConditionsAndRestrictions
    absorbingBylaws : Prop) : Prop :=
  officersAndElectionModeFromAbsorbing ∧ absorbingCapitalCompositionAndConvertedShares ∧
    absorbingHeadOfficeConditionsAndRestrictions ∧ absorbingBylaws

def simpleAbsorptionApprovalCompliant (absorbingBoardSimpleResolution
    certifiedCopySentToAuthority certifiedCopySentToFederation : Prop) : Prop :=
  absorbingBoardSimpleResolution ∧ certifiedCopySentToAuthority ∧ certifiedCopySentToFederation

def adaptedLongFormRuleApplies (longFormRule notDisplacedBySpecificAbsorptionRule :
    Prop) : Prop := longFormRule ∧ notDisplacedBySpecificAbsorptionRule

def continuanceEligible (outOfQuebecCooperativeWithSimilarMission governingActPermits
    federationAdmission federationOrFundGuaranteeCommitmentSufficient
    cooperativeProvidesSufficientGuarantees canRetainPrincipalEstablishmentOutsideQuebec :
    Prop) : Prop :=
  outOfQuebecCooperativeWithSimilarMission ∧ governingActPermits ∧
    ((federationAdmission ∧ federationOrFundGuaranteeCommitmentSufficient) ∨
      cooperativeProvidesSufficientGuarantees) ∧ canRetainPrincipalEstablishmentOutsideQuebec

def continuanceFilingCompliant (ministerialPermissionApplication articlesFiledWithAuthority :
    Prop) : Prop := ministerialPermissionApplication ∧ articlesFiledWithAuthority

def continuanceArticlesCompliant (constitutionParticularsExceptFounders
    federationMember headOfficeParticulars precisePriorActAndApplicableDate : Prop) : Prop :=
  constitutionParticularsExceptFounders ∧ (¬ federationMember → headOfficeParticulars) ∧
    precisePriorActAndApplicableDate

def amendmentOnContinuanceAvailable (creditUnionCouldMakeThisAmendment : Prop) : Prop :=
  creditUnionCouldMakeThisAmendment

structure ContinuanceAttachments where
  articles : Prop
  directorsNamesAndAddresses : Prop
  principalEstablishmentAddress : Prop
  federationConsentIfApplicable : Prop
  guaranteeDocuments : Prop
  firstYearBudgetStatements : Prop
  needsAssessment : Prop
  prescribedFees : Prop

def continuanceAttachmentsCompliant (f : ContinuanceAttachments) : Prop :=
  f.articles ∧ f.directorsNamesAndAddresses ∧ f.principalEstablishmentAddress ∧
    f.federationConsentIfApplicable ∧ f.guaranteeDocuments ∧ f.firstYearBudgetStatements ∧
    f.needsAssessment ∧ f.prescribedFees

def authorityMayRequireContinuanceMaterials (forExaminingApplication : Prop) : Prop :=
  forExaminingApplication

def continuanceReportRequired (applicationAndRequiredMaterialsAndFeesComplete : Prop) : Prop :=
  applicationAndRequiredMaterialsAndFeesComplete

def continuanceReportCompliant (reasonsForGrantOrDenial section14Information : Prop) : Prop :=
  reasonsForGrantOrDenial ∧ section14Information

def continuanceReportMustBeForwarded (reportReady nameCompliesWithAct : Prop) : Prop :=
  reportReady ∧ nameCompliesWithAct

def ministerMayGrantContinuance (advisable : Prop) : Prop := advisable

def authorityMustProcessAndCertifyContinuance (ministerGrantsPermission : Prop) : Prop :=
  ministerGrantsPermission

def continuanceEffectsAttach (certificateIssued : Prop) (certificateInstant evaluatedInstant :
    Nat) : Prop := certificateIssued ∧ certificateInstant ≤ evaluatedInstant

def continuanceHeadOfficeDeemedAtFederationOffice (continuanceEffective federationMember :
    Prop) : Prop := continuanceEffective ∧ federationMember

def continuityOfRightsObligationsAndActs (continuanceEffective : Prop) : Prop :=
  continuanceEffective

def continuedCreditUnionRemainsParty (continuanceEffective predecessorWasParty : Prop) :
    Prop := continuanceEffective ∧ predecessorWasParty

def certificateCopyToFormerAuthorityRequired (continuanceCertificateIssued : Prop) : Prop :=
  continuanceCertificateIssued

end QuebecLaw.FinancialCooperatives.AmalgamationAndInboundContinuance
