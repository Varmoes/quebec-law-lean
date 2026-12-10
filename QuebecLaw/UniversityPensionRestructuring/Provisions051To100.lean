namespace QuebecLaw.UniversityPensionRestructuring.Provisions051To100

/-- Verify the applicable version and the case, including restructuring status,
    dates, statutory references and relevant pension plan facts. -/
structure Applicability where
  verified : Prop

def extraArbitrationArticle (articleNumber : Nat) : Prop :=
  articleNumber = 282 ∨ articleNumber = 283 ∨ articleNumber = 289

/-- For articles with excluded paragraphs, assess the particular paragraph
    rather than using the whole article as an indivisible unit. -/
def excludedArbitrationParagraph (articleNumber : Nat) (paragraphNumber : Option Nat) : Prop :=
  match articleNumber with
  | 632 => paragraphNumber = none ∨ paragraphNumber = some 3 ∨ paragraphNumber = some 4
  | 642 => paragraphNumber = none ∨ paragraphNumber = some 3
  | 643 => paragraphNumber = none ∨ paragraphNumber = some 2 ∨ paragraphNumber = some 3
  | _ => False

inductive BallotAuthorization where
  | singleAssociation (secret : Bool) (votesInFavour votesCast : Nat)
  | jointUnderUsualRules (usualRulesSatisfied : Bool)
  | jointWithoutUsualRules (secret pooledBasisVerified : Bool)
      (votesInFavour votesInApplicablePool : Nat)
  deriving DecidableEq, Repr

def strictMajority (votesInFavour denominator : Nat) : Prop :=
  votesInFavour ≤ denominator ∧ denominator < 2 * votesInFavour

inductive ResponsibleMinister where
  | supplementalPensionPlans | labourCode
  deriving DecidableEq, Repr

inductive Sector where
  | university | municipal
  deriving DecidableEq, Repr

/-- R-26.2.1, s. 51. -/
def arbitratorGoodFaithImmunity (scope : Applicability)
    (arbitrator performedOfficialAct goodFaith : Prop) : Prop :=
  scope.verified ∧ (arbitrator ∧ performedOfficialAct ∧ goodFaith)

/-- R-26.2.1, s. 52. -/
def agreementRecordedWithoutAmendment (scope : Applicability)
    (agreementOnDisputedMatter recordedInAward awardLeavesAgreementUnamended : Prop) : Prop :=
  scope.verified ∧ (agreementOnDisputedMatter → recordedInAward ∧ awardLeavesAgreementUnamended)

/-- R-26.2.1, s. 53. -/
def arbitralDecisionRequirements (scope : Applicability)
    (followsRulesOfLaw consideredIntergenerationalEquityAndSustainability consideredCostSharingAndStatutoryObjectives consideredContributionHolidaysAndImprovements consideredPastCompensationConcessions : Prop) : Prop :=
  scope.verified ∧ (followsRulesOfLaw ∧ consideredIntergenerationalEquityAndSustainability ∧ consideredCostSharingAndStatutoryObjectives ∧ consideredContributionHolidaysAndImprovements ∧ consideredPastCompensationConcessions)

/-- R-26.2.1, s. 54. -/
def arbitralDecisionSentToMinister (scope : Applicability)
    (arbitralDecisionRendered copySentToMinister : Prop) : Prop :=
  scope.verified ∧ (arbitralDecisionRendered → copySentToMinister)

/-- R-26.2.1, s. 55. -/
def civilProcedureRuleAppliesInArbitration (scope : Applicability)
    (withinNamedBookAndChapters : Prop) (articleNumber : Nat) (paragraphNumber : Option Nat) : Prop :=
  scope.verified ∧ (extraArbitrationArticle articleNumber ∨ (withinNamedBookAndChapters ∧ ¬ excludedArbitrationParagraph articleNumber paragraphNumber))

/-- R-26.2.1, s. 56. -/
def arbitratorReliefBar (scope : Applicability)
    (officialCapacity judicialReviewOrInjunction jurisdictionQuestion : Prop) : Prop :=
  scope.verified ∧ (officialCapacity ∧ judicialReviewOrInjunction ∧ ¬ jurisdictionQuestion)

/-- R-26.2.1, s. 57. -/
def collectiveAgreementDoesNotBarAct (scope : Applicability)
    (otherwiseCoveredCase : Prop) : Prop :=
  scope.verified ∧ (otherwiseCoveredCase)

/-- R-26.2.1, s. 58. -/
def agreementSignatureBallotAuthorized (scope : Applicability)
    (signatureAuthorization : BallotAuthorization) : Prop :=
  scope.verified ∧ (match signatureAuthorization with | .singleAssociation secret votesInFavour votesCast => secret = true ∧ strictMajority votesInFavour votesCast | .jointUnderUsualRules usualRulesSatisfied => usualRulesSatisfied = true | .jointWithoutUsualRules secret pooledBasisVerified votesInFavour votesInApplicablePool => secret = true ∧ pooledBasisVerified = true ∧ strictMajority votesInFavour votesInApplicablePool)

/-- R-26.2.1, s. 59. -/
def unrepresentedMembersAmendmentCanApply (scope : Applicability)
    (observationsEnabled arbitralDecisionAuthorizes : Prop) (objections coveredActiveMembers : Nat) : Prop :=
  scope.verified ∧ (observationsEnabled ∧ 0 < coveredActiveMembers ∧ objections ≤ coveredActiveMembers ∧ (100 * objections < 30 * coveredActiveMembers ∨ arbitralDecisionAuthorizes))

/-- R-26.2.1, s. 60. -/
def collectiveAgreementAmendmentEffect (scope : Applicability)
    (chapterVAgreementOrDecision changesCollectiveTerms collectiveAgreementInForce negotiationsToRenewUnderway nowEffective : Prop) : Prop :=
  scope.verified ∧ (chapterVAgreementOrDecision ∧ changesCollectiveTerms ∧ (collectiveAgreementInForce ∨ (negotiationsToRenewUnderway ∧ nowEffective)))

/-- R-26.2.1, s. 61. -/
def planAuthorityAmendmentDeemedAgreement (scope : Applicability)
    (preNovember2015RulesDoNotRequireNegotiatingWithEachAssociation competentAuthority conditionsInPlanMet adaptedDivisionsIThroughIIIFollowed : Prop) : Prop :=
  scope.verified ∧ (preNovember2015RulesDoNotRequireNegotiatingWithEachAssociation ∧ competentAuthority ∧ conditionsInPlanMet ∧ adaptedDivisionsIThroughIIIFollowed)

/-- R-26.2.1, s. 62. -/
def retiredIndexationNotice (scope : Applicability)
    (agreementModifiesAutomaticIndexation chapterVArbitrationDecision promptWrittenNoticeToEveryRetiredMemberAndBeneficiary effectiveDateStated sentCopyWithRegistration : Prop) : Prop :=
  scope.verified ∧ ((agreementModifiesAutomaticIndexation ∨ chapterVArbitrationDecision) → promptWrittenNoticeToEveryRetiredMemberAndBeneficiary ∧ effectiveDateStated ∧ sentCopyWithRegistration)

/-- R-26.2.1, s. 63. -/
def voluntaryRestructuringObjectionGate (scope : Applicability)
    (planNotRequiringSection19Restructuring observationsEnabled : Prop) (objections coveredActiveMembers : Nat) : Prop :=
  scope.verified ∧ (planNotRequiringSection19Restructuring ∧ observationsEnabled ∧ objections ≤ coveredActiveMembers ∧ (coveredActiveMembers = 0 ∨ 100 * objections < 30 * coveredActiveMembers))

/-- R-26.2.1, s. 64. -/
def planAmendmentContents (scope : Applicability)
    (contributionSharingRules stabilizationFundContributionRate anyChangedBenefitsSetOut : Prop) : Prop :=
  scope.verified ∧ (contributionSharingRules ∧ stabilizationFundContributionRate ∧ anyChangedBenefitsSetOut)

/-- R-26.2.1, s. 65. -/
def amendmentsCommunicatedToRetraiteQuebec (scope : Applicability)
    (coveredBySection19 ministerReceivedQualifiedNoticeOrDecision promptlySubmittedOnTrigger deliveredByJanuary312018 : Prop) : Prop :=
  scope.verified ∧ ((coveredBySection19 → (ministerReceivedQualifiedNoticeOrDecision → promptlySubmittedOnTrigger)) ∧ (¬ coveredBySection19 → deliveredByJanuary312018))

/-- R-26.2.1, s. 66. -/
def registrationValuationRequirements (scope : Applicability)
    (filedWithCompleteDecember312015Valuation amendmentsReflected sameEconomicAssumptions sameDiscountRate sameOtherDemographicAssumptions retirementAssumptionUnchangedOrAdjustedForAmendments : Prop) : Prop :=
  scope.verified ∧ (filedWithCompleteDecember312015Valuation ∧ amendmentsReflected ∧ sameEconomicAssumptions ∧ sameDiscountRate ∧ sameOtherDemographicAssumptions ∧ retirementAssumptionUnchangedOrAdjustedForAmendments)

/-- R-26.2.1, s. 67. -/
def noncompliantAmendmentReferred (scope : Applicability)
    (unableToRegisterForNoncompliance retraiteQuebecInformedCommittee resultsFromChapterVAgreement committeeNotifiedPartiesAndRequestedCorrectionWithin30Days resultsFromChapterVDecision committeeNotifiedArbitratorAndRequestedCorrectionWithin30Days : Prop) : Prop :=
  scope.verified ∧ (unableToRegisterForNoncompliance → retraiteQuebecInformedCommittee ∧ (resultsFromChapterVAgreement → committeeNotifiedPartiesAndRequestedCorrectionWithin30Days) ∧ (resultsFromChapterVDecision → committeeNotifiedArbitratorAndRequestedCorrectionWithin30Days))

/-- R-26.2.1, s. 77. -/
def fundingReliefEnd (scope : Applicability)
    (planRequiresSection19Restructuring qualifyingHalfPaymentsInstructionBeforeNovember112015 otherPlanConspicuousNoticeAndAgreement : Prop) (agreementOrDecisionDay : Option Nat) (reliefEndDate : Nat) : Prop :=
  scope.verified ∧ (((planRequiresSection19Restructuring ∧ qualifyingHalfPaymentsInstructionBeforeNovember112015) ∨ (¬ planRequiresSection19Restructuring ∧ otherPlanConspicuousNoticeAndAgreement)) ∧ reliefEndDate = min 20171231 (agreementOrDecisionDay.getD 20171231))

/-- R-26.2.1, s. 78. -/
def historicalSurplusProvisionUsable (scope : Applicability)
    (concernsAppropriationOfSurplus effectiveBeforeNovember112015 coveredDebtReimbursement : Prop) : Prop :=
  scope.verified ∧ (concernsAppropriationOfSurplus ∧ effectiveBeforeNovember112015 ∧ coveredDebtReimbursement)

/-- R-26.2.1, s. 79. -/
def deemedRetiredOnDecember312014 (scope : Applicability)
    (pensionBeganAfterDecember2014BeforeNovember112015 eligibleEarlierRetirementAgreement eligiblePhasedDepartureAgreement phasedBenefitsUnderR151OnDecember312014 : Prop) : Prop :=
  scope.verified ∧ ((pensionBeganAfterDecember2014BeforeNovember112015 ∨ eligibleEarlierRetirementAgreement ∨ eligiblePhasedDepartureAgreement) ∧ (phasedBenefitsUnderR151OnDecember312014 → eligiblePhasedDepartureAgreement))

/-- R-26.2.1, s. 80. -/
def benefitExcludesRestructuring (scope : Applicability)
    (transferOrRefundBeforeNovember112015 transferOrRefundApplicationBeforeThatDate entitledDeathBenefitBeforeThatDate : Prop) : Prop :=
  scope.verified ∧ (transferOrRefundBeforeNovember112015 ∨ transferOrRefundApplicationBeforeThatDate ∨ entitledDeathBenefitBeforeThatDate)

/-- R-26.2.1, s. 81. -/
def partialPaymentDuringRestructuring (scope : Applicability)
    (sections19And27Apply duringRestructuring coveredMemberOrDeathPaymentOnOrAfterNovember112015 protectedBySection80FirstParagraph : Prop) : Prop :=
  scope.verified ∧ (sections19And27Apply ∧ duringRestructuring ∧ coveredMemberOrDeathPaymentOnOrAfterNovember112015 ∧ ¬ protectedBySection80FirstParagraph)

/-- R-26.2.1, s. 82. -/
def priorContributionsDeemedValid (scope : Applicability)
    (contributionsPaidByEmployerOrActiveMembers establishedInSection4Valuation : Prop) : Prop :=
  scope.verified ∧ (contributionsPaidByEmployerOrActiveMembers ∧ establishedInSection4Valuation)

/-- R-26.2.1, s. 83. -/
def extraEmployerContributionExcluded (scope : Applicability)
    (paidAboveR151Requirement forServiceAfterDecember312015 : Prop) : Prop :=
  scope.verified ∧ (paidAboveR151Requirement ∧ forServiceAfterDecember312015)

/-- R-26.2.1, s. 84. -/
def existingStabilizationFundRecognition (scope : Applicability)
    (establishedUnderRegulationSection386 : Prop) (earlierAgreedDate : Option Nat) (relevantDate : Nat) : Prop :=
  scope.verified ∧ (establishedUnderRegulationSection386 ∧ min 20180101 (earlierAgreedDate.getD 20180101) ≤ relevantDate)

/-- R-26.2.1, s. 85. -/
def preAgreementIndexationDeemedValid (scope : Applicability)
    (pensionPaidAfterDecember312014 memberRetiredOnThatDate beforeOrOnQualifiedAgreementOrAward usesPreSection21AmendmentFormula : Prop) : Prop :=
  scope.verified ∧ (pensionPaidAfterDecember312014 ∧ memberRetiredOnThatDate ∧ beforeOrOnQualifiedAgreementOrAward ∧ usesPreSection21AmendmentFormula)

/-- R-26.2.1, s. 86. -/
def pre2016DeficiencySharingAllowed (scope : Applicability)
    (valuationAfterDecember312015 deficitForPre2016Service : Prop) (activeMemberShare totalSharedDeficiency : Nat) : Prop :=
  scope.verified ∧ (valuationAfterDecember312015 ∧ deficitForPre2016Service ∧ 2 * activeMemberShare ≤ totalSharedDeficiency)

/-- R-26.2.1, s. 87. -/
def serviceRedemptionAndTransferRevision (scope : Applicability)
    (qualifyingPost2015FullyMemberPaidRedemption qualifyingPost2015ServiceTransfer chapterVDecisionOrAgreementOrSection27Change : Prop) : Prop :=
  scope.verified ∧ ((qualifyingPost2015FullyMemberPaidRedemption ∨ qualifyingPost2015ServiceTransfer) ∧ chapterVDecisionOrAgreementOrSection27Change)

/-- R-26.2.1, s. 88. -/
def newCoveredPlanComplies (scope : Applicability)
    (newPlanByEmployerCoveredUnderSection1SecondParagraph meetsChapterIIDivisionII : Prop) : Prop :=
  scope.verified ∧ (newPlanByEmployerCoveredUnderSection1SecondParagraph → meetsChapterIIDivisionII)

/-- R-26.2.1, s. 89. -/
def dividedOrMergedPlanCovered (scope : Applicability)
    (divisionOrMergerUnderR151ChapterXII : Prop) : Prop :=
  scope.verified ∧ (divisionOrMergerUnderR151ChapterXII)

/-- R-26.2.1, s. 90. -/
def technicalDirectiveAuthority (scope : Applicability)
    (retraiteQuebecIssues directiveConcernsAdministrationOfAct : Prop) : Prop :=
  scope.verified ∧ (retraiteQuebecIssues ∧ directiveConcernsAdministrationOfAct)

/-- R-26.2.1, s. 91. -/
def administrativeInformationDemand (scope : Applicability)
    (requestedByRetraiteQuebec fromCommitteeOrEmployer consideredNecessaryForAct : Prop) : Prop :=
  scope.verified ∧ (requestedByRetraiteQuebec ∧ fromCommitteeOrEmployer ∧ consideredNecessaryForAct)

/-- R-26.2.1, s. 92. -/
def nonCalendarFiscalYearValuation (scope : Applicability)
    (fiscalYearEndsOtherThanDecember31 section4ValuationProduced : Prop) : Prop :=
  scope.verified ∧ (fiscalYearEndsOtherThanDecember31 → section4ValuationProduced)

/-- R-26.2.1, s. 93. -/
def section4ReportDeemedRegulationReport (scope : Applicability)
    (section7Applies regulationRequiresDecember2015Report existingRegulationReportSent amendedVersionSentByJune302016 : Prop) : Prop :=
  scope.verified ∧ (¬ section7Applies ∧ regulationRequiresDecember2015Report ∧ (existingRegulationReportSent → amendedVersionSentByJune302016))

/-- R-26.2.1, s. 94. -/
def lateActuarialReportFees (scope : Applicability)
    (coveredFailureToProduceReports annualReturnMembershipCountUsedForBaseFees : Prop) (fullMonthsLate prescribedBaseFee fiveTimesFeeDue : Nat) : Prop :=
  scope.verified ∧ (coveredFailureToProduceReports ∧ annualReturnMembershipCountUsedForBaseFees ∧ fiveTimesFeeDue = prescribedBaseFee * min fullMonthsLate 5)

/-- R-26.2.1, s. 95. -/
def unpaidAmortizationIncludedInGeneralAccount (scope : Applicability)
    (valuationAfterDecember312015 unpaidEmployerAmortizationForNonconsolidatedDeficiencyPart includedInGeneralAccount : Prop) : Prop :=
  scope.verified ∧ (valuationAfterDecember312015 ∧ unpaidEmployerAmortizationForNonconsolidatedDeficiencyPart → includedInGeneralAccount)

/-- R-26.2.1, s. 96. -/
def statutePrevailsOnConflict (scope : Applicability)
    (caseWithinAct conflictWithOtherProvision : Prop) : Prop :=
  scope.verified ∧ (caseWithinAct ∧ conflictWithOtherProvision)

/-- R-26.2.1, s. 97. -/
def administrationAssigned (scope : Applicability)
    (chapterVFirstThreeDivisions : Bool) (administrator : ResponsibleMinister) : Prop :=
  scope.verified ∧ (administrator = (if chapterVFirstThreeDivisions then .labourCode else .supplementalPensionPlans))

/-- R-26.2.1, s. 98. -/
def regulation382TemporalScope (scope : Applicability)
    (sector : Sector) (valuationDate : Nat) (municipalSection51Valuation : Prop) : Prop :=
  scope.verified ∧ (match sector with | .university => 20151231 ≤ valuationDate | .municipal => 20131231 < valuationDate ∨ (valuationDate = 20131231 ∧ municipalSection51Valuation))

/-- R-26.2.1, s. 53. The award binds upon rendering, with no appeal under this rule. -/
def arbitrationAwardBinding (scope : Applicability) (awardRendered : Prop) : Prop :=
  scope.verified ∧ awardRendered

/-- R-26.2.1, s. 63, last paragraph. Default contribution rules. -/
def voluntaryContributionDefaults (scope : Applicability)
    (planNotRequiringSection19Restructuring noConsentBeforeJanuary2018 : Prop) : Prop :=
  scope.verified ∧ planNotRequiringSection19Restructuring ∧ noConsentBeforeJanuary2018

/-- R-26.2.1, s. 67, second paragraph. Failed agreement resolution requires appointment
    of a listed arbitrator and disposition within three months after referral. -/
def failedAmendmentCorrectionArbitration (scope : Applicability)
    (partiesFailedToAgree labourMinisterAppointedListedArbitrator
      decisionWithinThreeMonthsOfSeizure : Prop) : Prop :=
  scope.verified ∧ (partiesFailedToAgree →
    labourMinisterAppointedListedArbitrator ∧ decisionWithinThreeMonthsOfSeizure)

/-- R-26.2.1, s. 77, last paragraph. -/
def earlyEndOfMandatoryReliefNotification (scope : Applicability)
    (firstParagraphReliefEndedBeforeDecember312017 retraiteQuebecInformedImmediately : Prop) :
    Prop :=
  scope.verified ∧ (firstParagraphReliefEndedBeforeDecember312017 →
    retraiteQuebecInformedImmediately)

/-- R-26.2.1, s. 79. Maximum five-year term after November 11, 2015 and
    a sustained minimum 20 percent work-time reduction. -/
def qualifiesAsPhasedDepartureAgreement (scope : Applicability)
    (agreementEnteredBeforeNovember112015 endsAtRetirement : Prop)
    (termYearsAfterNovember112015 reductionPercent : Nat) : Prop :=
  scope.verified ∧ agreementEnteredBeforeNovember112015 ∧ endsAtRetirement ∧
    termYearsAfterNovember112015 ≤ 5 ∧ 20 ≤ reductionPercent ∧ reductionPercent ≤ 100

/-- R-26.2.1, s. 81, first paragraph. Payment-start route distinct from
    member or death benefits governed by the second paragraph. -/
def newlyStartedBenefitPartPayment (scope : Applicability)
    (sections19And27Apply duringRestructuring paymentBeganOnOrAfterNovember112015 : Prop) :
    Prop :=
  scope.verified ∧ sections19And27Apply ∧ duringRestructuring ∧ paymentBeganOnOrAfterNovember112015

/-- R-26.2.1, s. 92, second sentence. The amortization period may expire
    on another date notwithstanding R-15.1, s. 142. -/
def differentAmortizationEndDateAllowed (scope : Applicability)
    (technicalDeficiencyPartAssumedByEmployer nonconsolidatedUnderSection23FirstParagraph : Prop) :
    Prop :=
  scope.verified ∧ technicalDeficiencyPartAssumedByEmployer ∧
    nonconsolidatedUnderSection23FirstParagraph

end QuebecLaw.UniversityPensionRestructuring.Provisions051To100
