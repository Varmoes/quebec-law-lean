namespace QuebecLaw.CreeNationGovernment.Provisions075To111

-- Sections 70–79
def intermediaryUsesCompensationLawfully (receivedOrInvestedThroughCoveredEntity
    compliesWithSections68And69 : Prop) : Prop :=
  receivedOrInvestedThroughCoveredEntity → compliesWithSections68And69

def compensationUseAndDistributionComply (communityOrGeneralCreeBenefit distributesAssets
    recipientBandOrCreeVillage communityBenefitOnly : Prop) : Prop :=
  communityOrGeneralCreeBenefit ∧ (distributesAssets → recipientBandOrCreeVillage ∧ communityBenefitOnly)

def agreementImplementationPresumedGeneralBenefit (creesAgreementImplementationSpendingByCNG :
    Prop) : Prop :=
  creesAgreementImplementationSpendingByCNG

def personalCompensationBenefitProhibited (coveredGovernmentOrEntity compensationOrAcquiredAssets
    benefitsIndividualAsDistinctFromCommunity : Prop) : Prop :=
  coveredGovernmentOrEntity ∧ compensationOrAcquiredAssets ∧
    benefitsIndividualAsDistinctFromCommunity

def compensationTransferForecastComplies (boardTransfersOrDistributesToLegalEntity
    detailedAmountsAndUsesForecastProvided : Prop) : Prop :=
  boardTransfersOrDistributesToLegalEntity → detailedAmountsAndUsesForecastProvided

def compensationTransactionAuthorizationComplies (transferDistributionOrCompensationContract
    boardAuthorizedByResolution : Prop) : Prop :=
  transferDistributionOrCompensationContract → boardAuthorizedByResolution

def governmentRecipientObligationsApply (boardDistributionBenefitsCNG : Prop) : Prop :=
  boardDistributionBenefitsCNG

def separateCompensationAccountsComply (keptApart separateFund separateAccounts
    divisionIXFinancialDisclosure : Prop) : Prop :=
  keptApart ∧ separateFund ∧ separateAccounts ∧ divisionIXFinancialDisclosure

def compensationAssetSeizureBarred (compensationAsset debtDirectlyRelatesToManagementOrInvestment :
    Prop) : Prop :=
  compensationAsset ∧ ¬ debtDirectlyRelatesToManagementOrInvestment

def initialFinancialStatementsFilingComplies (fiscalYear monthsAfterYearEnd : Nat)
    (filedWithBothMinisters : Prop) : Prop :=
  1 ≤ fiscalYear → fiscalYear ≤ 20 → monthsAfterYearEnd ≤ 6 ∧ filedWithBothMinisters

-- Sections 79.1–79.15, Cree regional land and resource use plan
def eeyouPlanningCommissionConstitutionComplies (establishedByCNG appointedFromCreeCommunities :
    Prop) : Prop :=
  establishedByCNG ∧ appointedFromCreeCommunities

def eeyouDraftPlanPreparationComplies (commissionDrafted concernsCategoryII followsDivision :
    Prop) : Prop :=
  commissionDrafted ∧ concernsCategoryII ∧ followsDivision

def eeyouDraftConsultationComplies (cngAndCreeCommunitiesConsulted otherNecessaryPersonsConsulted
    regionalCommissionConsultedForHarmonization : Prop) : Prop :=
  cngAndCreeCommunitiesConsulted ∧ otherNecessaryPersonsConsulted ∧
    regionalCommissionConsultedForHarmonization

def eeyouPublicConsultationComplies (meetings : Nat)
    (subjectAndParticipationInformationPublic : Prop) : Prop :=
  1 ≤ meetings ∧ subjectAndParticipationInformationPublic

def eeyouAfterPublicConsultationComplies (neededAmendment reflectsConsultation
    measuresToMakeDraftPublic : Prop) : Prop :=
  (neededAmendment → reflectsConsultation) ∧ measuresToMakeDraftPublic

def eeyouCouncilReviewComplies (draftSubmittedAndExamined councilAccepted
    requestedChangesWithWrittenReasons amendedDraftResubmitted : Prop) : Prop :=
  draftSubmittedAndExamined ∧
    (councilAccepted ∨ (requestedChangesWithWrittenReasons ∧ amendedDraftResubmitted))

def eeyouAcceptedDraftTransmittalComplies (councilAccepted madePlanPublic
    draftAndConsultationMaterialsSentToMinister : Prop) : Prop :=
  councilAccepted → madePlanPublic ∧ draftAndConsultationMaterialsSentToMinister

def representativeDraftReviewRequired (ministerDidNotApprove : Prop) : Prop :=
  ministerDidNotApprove

def unresolvedDraftReferralRequired (noAgreementBy90thDayAfterTransmission : Prop) : Prop :=
  noAgreementBy90thDayAfterTransmission

def liaisonRecommendationsComply (daysAfterReferral : Nat)
    (recommendationsSentToGovernmentAndMinister : Prop) : Prop :=
  daysAfterReferral ≤ 90 ∧ recommendationsSentToGovernmentAndMinister

def eeyouLiaisonAmendmentProcedureComplies (amendsToImplementRecommendations ministerInformedBefore
    amendedDraftSentForApproval : Prop) : Prop :=
  amendsToImplementRecommendations → ministerInformedBefore ∧ amendedDraftSentForApproval

def eeyouMinisterialResponseComplies (actedAsSoonAsPossible approved returnedForCommissionReview
    writtenStatutoryReasons : Prop) : Prop :=
  actedAsSoonAsPossible ∧ (approved ∨ (returnedForCommissionReview ∧ writtenStatutoryReasons))

def eeyouRevisedPlanRoutingComplies (revisionNecessary considersMinisterReasons sentToCouncil
    councilSendsForApproval : Prop) : Prop :=
  revisionNecessary → considersMinisterReasons ∧ sentToCouncil ∧ councilSendsForApproval

def finalRefusalProcedureComplies (intendedRefusal metGovernmentBeforeFinalDecision
    explainedAndDiscussedPosition : Prop) : Prop :=
  intendedRefusal → metGovernmentBeforeFinalDecision ∧ explainedAndDiscussedPosition

def approvedPlanAndAgreementPublicationComplies (approvedPlanPublished qualifyingAgreementExists
    agreementPublished : Prop) : Prop :=
  approvedPlanPublished ∧ (qualifyingAgreementExists → agreementPublished)

-- Sections 79.16–79.26, Québec State land use plan.
def specialStateLandPlanRulesApply (categoryII includedInStateLandUsePlan : Prop) : Prop :=
  categoryII ∧ includedInStateLandUsePlan

def cngStatePlanInvitationRequired (proposedStateLandPlanPertainsToCategoryII : Prop) : Prop :=
  proposedStateLandPlanPertainsToCategoryII

def ministerMustSendStatePlanForOpinion (coveredProposalDrawnUp : Prop) : Prop :=
  coveredProposalDrawnUp

def statePlanSubmissionPermitted (waitingPeriodExpired timelyCNGObservationsOrAmendments
    resolutionProcessCompleted cngWrittenApproval : Prop) : Prop :=
  waitingPeriodExpired ∧
    (timelyCNGObservationsOrAmendments → resolutionProcessCompleted ∨ cngWrittenApproval)

inductive CngStatePlanConsideration
  | approvedPolicyDirections | specialVocation | stateLandStatusWithCreeRights
  deriving DecidableEq

def statePlanConsiderationParagraph : CngStatePlanConsideration → Nat
  | .approvedPolicyDirections => 1
  | .specialVocation => 2
  | .stateLandStatusWithCreeRights => 3

def statePlanRepresentativesMeetComplies (representativesMet ministerialRepresentativeQualified
    reviewedSubmissions soughtMutualSolution : Prop) : Prop :=
  representativesMet ∧ ministerialRepresentativeQualified ∧ reviewedSubmissions ∧ soughtMutualSolution

def disagreementOnCNGSubmissionsReferralRequired (ninetyDaysExpiredSinceSubmission
    noMutuallySatisfactorySolution : Prop) : Prop :=
  ninetyDaysExpiredSinceSubmission ∧ noMutuallySatisfactorySolution

def ministerLiaisonStatePlanResponseComplies (prompt
    appliedAllRecommendationsAndSubmitted conclusionsSentToBoth withWrittenReasons : Prop) : Prop :=
  prompt ∧ (appliedAllRecommendationsAndSubmitted ∨ (conclusionsSentToBoth ∧ withWrittenReasons))

def cngFinalStatePlanReviewTimely (daysAfterMinisterSentConclusions : Nat)
    (reviewedInLightOfWrittenReasons : Prop) : Prop :=
  daysAfterMinisterSentConclusions ≤ 30 ∧ reviewedInLightOfWrittenReasons

def finalStatePlanMeetingComplies (daysAfterExpiryOfCNGPeriod : Nat)
    (finalObservationsRejected metBeforeFinalDecision explainedAndDiscussedPosition : Prop) : Prop :=
  finalObservationsRejected →
    daysAfterExpiryOfCNGPeriod ≤ 30 ∧ metBeforeFinalDecision ∧ explainedAndDiscussedPosition

-- Section 80. Month and day are represented separately, historical dates as YYYYMMDD.
def fiscalYearDefaultStart : Nat × Nat := (4, 1)

def fiscalYearChangeValid (councilBylaw approvedAtSpecialGeneralMeetingCalledForPurpose : Prop) :
    Prop :=
  councilBylaw ∧ approvedAtSpecialGeneralMeetingCalledForPurpose

def firstFiscalYear : Nat × Nat := (19780628, 19790331)

end QuebecLaw.CreeNationGovernment.Provisions075To111
