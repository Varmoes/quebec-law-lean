namespace QuebecLaw.EnvironmentQuality.JamesBayProcedureAndCollectionTransitions

namespace ImpactProcedure

/-- Section 1 of r. 25. Institutional identities and the project class follow the parent Act. -/
inductive DefinedReference where
  | evaluatingCommittee | commission | act | project | minister

def parentActReference : DefinedReference → Option Nat
  | .evaluatingCommittee => some 148
  | .commission => some 181
  | .act => none
  | .project => some 131
  | .minister => none

def ministerRoleSatisfied (categoryIAOrIB minister designatedUnder210WhereApplicable
    appointedUnder166 : Prop) : Prop :=
  (categoryIAOrIB ∧ appointedUnder166) ∨
    (¬ categoryIAOrIB ∧ (minister ∨ designatedUnder210WhereApplicable))

/-- Section 2. Preliminary information for requests under sections 154 or 189. -/
def preliminaryInformationCompliant (qualifyingAuthorizationOrExemptionRequest submittedToMinister
    projectPurpose natureAndScope alternativeSiteExaminationApplicable intentionDisclosed
    oneProposedSite reasonsOtherSitesImpossible section157Or192Project
    sufficientDataForSummaryReview : Prop) : Prop :=
  qualifyingAuthorizationOrExemptionRequest ∧ submittedToMinister ∧ projectPurpose ∧
    natureAndScope ∧ (alternativeSiteExaminationApplicable → intentionDisclosed) ∧
    (oneProposedSite → reasonsOtherSitesImpossible) ∧
    (section157Or192Project → sufficientDataForSummaryReview)

/-- Section 3. Preliminary statements support a decision on the need and scope of detailed work. -/
def preliminaryStatementCompliant (evaluatesAlternativeSites usesExistingAndExploratoryInformation
    informsDecisionOnNeedAndNatureOfDetailedReview : Prop) : Prop :=
  evaluatesAlternativeSites ∧ usesExistingAndExploratoryInformation ∧
    informsDecisionOnNeedAndNatureOfDetailedReview

def detailedStatementCompliant (usesAdvancedKnowledgeOfNaturalAndSocialMilieu
    evaluatesAllEffectsOfAcceptedProject : Prop) : Prop :=
  usesAdvancedKnowledgeOfNaturalAndSocialMilieu ∧ evaluatesAllEffectsOfAcceptedProject

/-- Section 4. The assessment must address all six stated objectives. -/
structure AssessmentObjectives where
  environmentAndSocialConcernsIntegrated : Prop
  systematicIdentificationOfImpactsIncludingIndigenousPopulations : Prop
  evaluatedAlternativesForImpactReductionAndBenefits : Prop
  includesPreventiveAndCorrectiveMeasures : Prop
  identifiesRelevantInteractionsAndEcologicalElements : Prop
  informsCompetentAuthorityRecommendationsOrDecisions : Prop

def AssessmentObjectives.satisfied (facts : AssessmentObjectives) : Prop :=
  facts.environmentAndSocialConcernsIntegrated ∧
    facts.systematicIdentificationOfImpactsIncludingIndigenousPopulations ∧
    facts.evaluatedAlternativesForImpactReductionAndBenefits ∧
    facts.includesPreventiveAndCorrectiveMeasures ∧
    facts.identifiesRelevantInteractionsAndEcologicalElements ∧
    facts.informsCompetentAuthorityRecommendationsOrDecisions

/-- Section 5. All applicable content classes and proportionate detail. -/
inductive ContentClass where
  | projectDescription | physicalAndEcologicalEnvironment | socialMilieu | impactEvaluation
  | reasonableSiteAndDesignAlternatives | correctiveAndRestorativeMeasures

def sectionFiveStatementCompliant (applicable included : ContentClass → Prop)
    (detailProportionateToImpactExtentAndConsequences : Prop) : Prop :=
  (∀ item, applicable item → included item) ∧ detailProportionateToImpactExtentAndConsequences

/-- Section 6. The Minister's section 195 scope and content decision particularly considers
the elements in section 5. -/
def section195ScopeDecisionCompliant (makingSection195ScopeAndContentDecision
    particularlyConsideredSectionFiveElements : Prop) : Prop :=
  makingSection195ScopeAndContentDecision → particularlyConsideredSectionFiveElements

/-- Section 7. Presentation and number of copies. -/
def statementPresentationCompliant (tableOfContents summaryOfContents summaryOfConclusions : Prop)
    (copiesSubmittedToMinister : Nat) : Prop :=
  tableOfContents ∧ summaryOfContents ∧ summaryOfConclusions ∧ copiesSubmittedToMinister = 15

end ImpactProcedure

namespace CollectionTransition

/-- Section 1 of r. 32.1.1. These measures serve the application of 2021, chapter 5. -/
def statutoryPurpose (measureNeededToApply2021ChapterFive : Prop) : Prop :=
  measureNeededToApply2021ChapterFive

/-- Section 2. Use identical currency units throughout and verify the pre-commencement credit. -/
def netBeerDepositProvision (reportedMarch31BeerDepositProvision eligiblePriorPayment : Nat) :
    Nat :=
  reportedMarch31BeerDepositProvision - eligiblePriorPayment

def provisionPaymentCompliant (paymentDate reportedProvision priorPayment paid : Nat)
    (paidDesignatedDepositRefundManagementBody : Prop) : Prop :=
  paymentDate ≤ 20231215 ∧ paidDesignatedDepositRefundManagementBody ∧
    priorPayment ≤ reportedProvision ∧ paid = netBeerDepositProvision reportedProvision priorPayment

/-- Section 3. The transferred provision may only support the designated deposit-refund system. -/
def provisionUsePermitted (developsOrImplementsDepositRefundSystemUnderR16One : Prop) : Prop :=
  developsOrImplementsDepositRefundSystemUnderR16One

/-- Section 4. Disclose the calculation and listed data to all statutory recipients. -/
def provisionDisclosureCompliant (sentDate : Nat) (sentToMinister sentToManagementBody
    sentToAllSignatoriesWithQualifyingOctober31Agreements disclosedProvisionAmountAndMethod
    disclosedAllCalculationFactors includingAverageReturnDelay includingDailyRefundAndBonus
    includingProvisionAndBonusByDepositAmount : Prop) : Prop :=
  sentDate ≤ 20231215 ∧ sentToMinister ∧ sentToManagementBody ∧
    sentToAllSignatoriesWithQualifyingOctober31Agreements ∧ disclosedProvisionAmountAndMethod ∧
    disclosedAllCalculationFactors ∧ includingAverageReturnDelay ∧ includingDailyRefundAndBonus ∧
    includingProvisionAndBonusByDepositAmount

/-- Section 5. Amounts collected to indemnify management and other eligible costs are excluded. -/
def residualRemittanceRequired (certifiedBody statutoryLastPaymentDeadlineExpired
    allRequiredCompensationPaid holdsRemainingCollectedSums itemIsManagementOrOtherCostsIndemnity :
    Prop) : Prop :=
  certifiedBody ∧ statutoryLastPaymentDeadlineExpired ∧ allRequiredCompensationPaid ∧
    holdsRemainingCollectedSums ∧ ¬ itemIsManagementOrOtherCostsIndemnity

def residualRemittanceCompliant (daysFollowingLastCompensationPaymentFor2025 : Nat)
    (remittedToDesignatedSelectiveCollectionBody : Prop) : Prop :=
  daysFollowingLastCompensationPaymentFor2025 ≤ 30 ∧
    remittedToDesignatedSelectiveCollectionBody

/-- Section 6. Failure to declare by the prescribed date triggers a one-month repayment. -/
def declarationDefaultRepaymentRequired (municipalityMissedDeadline certifiedBodyCollectedAndPaid
    compensationDueOnOrBeforeDeadline : Prop) : Prop :=
  municipalityMissedDeadline ∧ certifiedBodyCollectedAndPaid ∧ compensationDueOnOrBeforeDeadline

def declarationDefaultRepaymentCompliant (withinMonthFollowingDeclarationDeadline
    repaidCertifiedBodyItsQualifyingCompensation : Prop) : Prop :=
  withinMonthFollowingDeclarationDeadline ∧ repaidCertifiedBodyItsQualifyingCompensation

/-- Section 7. Statutory tax-administration rate applies from day 31 after service. -/
def interestAccrues (daysAfterNoticeOfClaimServed : Nat) (sumOwedUnderRegulation : Prop) : Prop :=
  sumOwedUnderRegulation ∧ 31 ≤ daysAfterNoticeOfClaimServed

end CollectionTransition
end QuebecLaw.EnvironmentQuality.JamesBayProcedureAndCollectionTransitions
