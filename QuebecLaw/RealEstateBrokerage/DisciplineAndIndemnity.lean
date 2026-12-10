import Std

namespace QuebecLaw.RealEstateBrokerage.DisciplineAndIndemnity

/-- Section 87. -/
def syndicAnnualReportComplies (sentToOrganization onOrganizationDate inOrganizationForm : Prop) :
    Prop :=
  sentToOrganization ∧ onOrganizationDate ∧ inOrganizationForm

/-- Section 88. -/
def offenceReferralPermitted (syndicOrAssistant coveredLicenceHolderOrBrokerCorporation
    relatedToLicenceHolderActivitiesInReferrersOpinion guiltyDecisionOrPlea : Prop) : Prop :=
  syndicOrAssistant ∧ coveredLicenceHolderOrBrokerCorporation ∧
    relatedToLicenceHolderActivitiesInReferrersOpinion ∧ guiltyDecisionOrPlea

def judicialDecisionProvesOffenceAndReportedFacts (dulyCertifiedCopyOfDecision : Prop) : Prop :=
  dulyCertifiedCopyOfDecision

/-- Section 89. Investigation sections incorporated for syndics and their assistants. -/
def syndicInvestigationSections : List Nat := [78, 79, 80]

def syndicCommissionerPowerIncludesOrderingImprisonment : Bool := false

/-- Section 90. -/
def syndicReviewCommitteeRulesComply (constitutedWithinOrganization
    operationAndDecisionProcessSetByOrganizationRegulation : Prop) : Prop :=
  constitutedWithinOrganization ∧ operationAndDecisionProcessSetByOrganizationRegulation

/-- Section 91. Supply elapsed days since the requester received the syndic's decision. -/
def mayRequestSyndicReview (daysFromDecisionReceipt : Nat)
    (requestedInvestigation syndicDecidedAgainstComplaint : Prop) : Prop :=
  daysFromDecisionReceipt ≤ 30 ∧ requestedInvestigation ∧ syndicDecidedAgainstComplaint

def syndicReviewRulingComplies (daysFromReviewReceipt : Nat)
    (written consideredEntireRecordAndEvidence heardSyndicAndRequester : Prop) : Prop :=
  daysFromReviewReceipt ≤ 90 ∧ written ∧ consideredEntireRecordAndEvidence ∧ heardSyndicAndRequester

/-- Section 92. -/
inductive SyndicReviewOutcome where
  | noCause | recommendCompletingInvestigation | causeAndRecommendAdHocSyndic

def investigationFeeReimbursementRequired (outcome : SyndicReviewOutcome) (feesCharged : Prop) :
    Prop :=
  feesCharged ∧
    match outcome with
    | .noCause => False
    | .recommendCompletingInvestigation | .causeAndRecommendAdHocSyndic => True

/-- Section 92.1. -/
def furtherReviewAvailableForSection92Paragraph3AdHocDecision : Bool := false

/-- Section 93. -/
def disciplineCommitteeSeized (syndicFiledComplaint allegesOffenceUnderAct
    brokerOrAgencyLicenceHolderOrAgencyDirectorOrExecutiveOfficer : Prop) : Prop :=
  syndicFiledComplaint ∧ allegesOffenceUnderAct ∧
    brokerOrAgencyLicenceHolderOrAgencyDirectorOrExecutiveOfficer

/-- Section 94. -/
def disciplineCommitteeSizeComplies (members : Nat) : Prop := 3 ≤ members

def ministerAppointeeQualifies (practiceYears termYears : Nat)
    (advocate ministerAppointedAfterBarreauConsultation : Prop) : Prop :=
  10 ≤ practiceYears ∧ termYears ≤ 5 ∧ advocate ∧ ministerAppointedAfterBarreauConsultation

def otherCommitteeAppointeeQualifies (termYears : Nat)
    (brokerLicenceHolder appointedByBoard : Prop) : Prop :=
  termYears = 3 ∧ brokerLicenceHolder ∧ appointedByBoard

/-- Section 95. -/
def disciplineCommitteeMayRestrictOpenness (committeeFindsPublicOrderRequires : Prop) : Prop :=
  committeeFindsPublicOrderRequires

def breachOfCommitteeOrderConstitutesContempt (infringedCoveredOrderByActOrOmission : Prop) :
    Prop :=
  infringedCoveredOrderByActOrOmission

/-- Section 96. Loss of a licence alone is no bar to opening or continuing
disciplinary proceedings. -/
def lossOfLicenceBarsDisciplinaryProcess : Bool := false

/-- Section 97. -/
def disciplineCommitteeHasExclusiveFirstInstanceJurisdiction
    (disciplinaryMatterWithinCommitteeAuthority : Prop) : Prop :=
  disciplinaryMatterWithinCommitteeAuthority

def respondentDeemedWitnessForCompulsion (forCommitteeWitnessCompulsionOrRefusalPower : Prop) :
    Prop :=
  forCommitteeWitnessCompulsionOrRefusalPower

/-- Section 98. -/
inductive DisciplinaryPenalty where
  | reprimand | licenceMeasure | fine | remitMoney | provideDocumentsOrInformation
  | completeDeleteUpdateOrRectify | training

def disciplineFineBounds (isRepeatOffence : Bool) : Nat × Nat :=
  if isRepeatOffence then (5000, 125000) else (2500, 62500)

def licenceSuspensionAtLeastRequired (guiltyOfAppropriatingOrMisusingEntrustedAssets : Prop) :
    Prop :=
  guiltyOfAppropriatingOrMisusingEntrustedAssets

def fineAtLeastRequired (guiltyOfUndisclosedConflict designatedRegulatoryOffence : Prop) : Prop :=
  guiltyOfUndisclosedConflict ∨ designatedRegulatoryOffence

/-- Section 98.1. -/
def mustDecideWhetherToPublish (suspendsRevokesRestrictsOrConditionsLicence : Prop) : Prop :=
  suspendsRevokesRestrictsOrConditionsLicence

inductive PublicationCostAllocation where
  | licenceHolder | organization | apportioned

def disciplinaryPaymentOrderMayBeHomologated (coveredCostsFineOrPublicationCostOrder noncompliance
    courtHasApplicableJurisdiction : Prop) : Prop :=
  coveredCostsFineOrPublicationCostOrder ∧ noncompliance ∧ courtHasApplicableJurisdiction

/-- Section 99. -/
def decisionServiceComplies (daysAfterDecision : Nat)
    (renderedInPartysPresence servedInAccordanceWithCodeOfCivilProcedure : Prop) : Prop :=
  renderedInPartysPresence ∨
    (daysAfterDecision ≤ 10 ∧ servedInAccordanceWithCodeOfCivilProcedure)

/-- Section 100. -/
def disciplineAppealRoutingComplies (beforeCourtOfQuebec followsAdaptedProfessionalCodeRules :
    Prop) : Prop :=
  beforeCourtOfQuebec ∧ followsAdaptedProfessionalCodeRules

/-- Section 101. Revocation is independent of the alternative-time power
for sanctions and publication decisions. -/
inductive DecisionKind where
  | ordinaryPenalty | licenceRevocation | publicationDecision

inductive EnforcementTrigger where
  | appealPeriodExpired | servedOnRespondent | finalCourtDecisionServed | committeeSpecifiedTime
  deriving DecidableEq

def enforcementTrigger (kind : DecisionKind) (provisionallyEnforcedOnService
    suspensionAppealed committeeOrderedOtherTime : Bool) : EnforcementTrigger :=
  match kind with
  | .licenceRevocation => .servedOnRespondent
  | .ordinaryPenalty =>
    if committeeOrderedOtherTime then .committeeSpecifiedTime
    else if provisionallyEnforcedOnService then .servedOnRespondent
    else .appealPeriodExpired
  | .publicationDecision =>
    if committeeOrderedOtherTime then .committeeSpecifiedTime
    else if suspensionAppealed then .finalCourtDecisionServed
    else .appealPeriodExpired

def committeeMayRectifyDecision (alreadyEnforceable beingAppealed : Prop) : Prop :=
  ¬ alreadyEnforceable ∧ ¬ beingAppealed

/-- Section 102. -/
def disciplineFinePaidToCorrectRecipient (paidToOrganization : Prop) : Prop := paidToOrganization

/-- Section 103. -/
def remittanceOrderNoticeTimely (daysSinceDecision : Nat) (recipientInformed : Prop) : Prop :=
  daysSinceDecision ≤ 6 ∧ recipientInformed

def automaticSuspensionForUnpaidRemittance (orderedAmountDue fullPrincipalInterestAndCostsRemitted :
    Prop) : Prop :=
  orderedAmountDue ∧ ¬ fullPrincipalInterestAndCostsRemitted

/-- Section 104. -/
def earlyPenaltyLiftingPetitionComplies (daysNoticeBeforePresentation : Nat)
    (coveredPenaltyStillRunning petitionServedOnSyndicAccordingToCode : Prop) : Prop :=
  10 ≤ daysNoticeBeforePresentation ∧ coveredPenaltyStillRunning ∧ petitionServedOnSyndicAccordingToCode

def renewedPetitionBeforeExpiryPermitted (committeeAuthorizedRenewal : Prop) : Prop :=
  committeeAuthorizedRenewal

/-- Section 105. -/
def indemnityCommitteeEstablishedWithinOrganization (constitutedWithinOrganization : Prop) : Prop :=
  constitutedWithinOrganization

/-- Section 106. -/
def indemnityAdjudicationComplies (committeeDeterminedEligibilityAndAmount
    followedOrganizationRegulations : Prop) : Prop :=
  committeeDeterminedEligibilityAndAmount ∧ followedOrganizationRegulations

def prosecutionOrConvictionRequiredForClaimEligibilityDecision : Bool := false

/-- Section 107. -/
def indemnityCommitteeProcedureSetByRegulation (operationAndDecisionRulesPrescribedByOrganization :
    Prop) : Prop :=
  operationAndDecisionRulesPrescribedByOrganization

/-- Section 108. -/
def victimWithinFundPurpose (licenceHolderResponsible fraud fraudulentTactics misappropriationOfFunds :
    Prop) : Prop :=
  licenceHolderResponsible ∧ (fraud ∨ fraudulentTactics ∨ misappropriationOfFunds)

/-- Section 109. -/
inductive FundRevenue where
  | regulatedLicenceHolderContributions | disciplinaryFinesNetOfDisciplineCosts
  | licenceHolderSubrogationRecoveries | interest | assetAppreciation

def insufficiencyFundingComplies (assetsInsufficient organizationBorrows fundRepaysLoan : Prop) :
    Prop :=
  assetsInsufficient → organizationBorrows ∧ fundRepaysLoan

/-- Section 110. -/
def indemnityFundAdministrationComplies (organizationManagesFund separateBooks
    administrationAndOperationPaidFromFund fundAssetsKeptSeparate
    assetsNeverUsedForOrganizationObligations : Prop) : Prop :=
  organizationManagesFund ∧ separateBooks ∧ administrationAndOperationPaidFromFund ∧
    fundAssetsKeptSeparate ∧ assetsNeverUsedForOrganizationObligations

/-- Section 111. -/
def victimCompensationComplies (organizationPaidAsCommitteeDecided : Prop) : Prop :=
  organizationPaidAsCommitteeDecided

/-- Section 112. Monetary amounts are expressed in the same unit. -/
def subrogatedClaimWithinCap (claimed paid : Nat) : Prop := claimed ≤ paid
def subrogationPrescriptionStartsAt (paymentDate : Nat) : Nat := paymentDate

/-- Section 113. -/
def ministerMayConductOrOrderInspection (considersInspectionAppropriateForAct : Prop) : Prop :=
  considersInspectionAppropriateForAct

/-- Section 114. -/
inductive InspectionPower where
  | enterHeadOfficeAtReasonableHour | examineAndCopyActivityRecords
  | requireActAdministrationInformationOrDocuments

def inspectorMayExercise (_power : InspectionPower) (forInspectionPurpose : Prop) : Prop :=
  forInspectionPurpose

/-- Section 115. -/
def inspectionCredentialsComply (requested identifiesInspector producesMinisterSignedCertificate :
    Prop) : Prop :=
  requested → identifiesInspector ∧ producesMinisterSignedCertificate

/-- Section 116. -/
def conductInterferingWithInspectionProhibited (hindersInspector misleadsInspector : Prop) :
    Prop :=
  hindersInspector ∨ misleadsInspector

/-- Section 117. -/
def ministerMayOrderInvestigation (matterWithinPurview ministerConsidersPublicInterestRequires :
    Prop) : Prop :=
  matterWithinPurview ∧ ministerConsidersPublicInterestRequires

/-- Section 118. -/
def ministerMayOrderCorrection (ministerConsidersOrganizationConductContraryToAct : Prop) :
    Prop :=
  ministerConsidersOrganizationConductContraryToAct

/-- Section 119. -/
def ministerOrderNoticeComplies (daysPriorNotice : Nat)
    (reasonedOrder sentToOrganization givesOpportunityForObservations : Prop) : Prop :=
  15 ≤ daysPriorNotice ∧ reasonedOrder ∧ sentToOrganization ∧ givesOpportunityForObservations

def ministerOrderEffectiveDate (serviceDate : Nat) (specifiedLaterDate : Option Nat) : Nat :=
  max serviceDate (specifiedLaterDate.getD serviceDate)

end QuebecLaw.RealEstateBrokerage.DisciplineAndIndemnity
