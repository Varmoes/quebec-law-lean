import Std
import Std.Internal.Rat

open Std.Internal (Rat)

namespace QuebecLaw.TaxationAct.Provisions4951To5160

private def ratMin (x y : Rat) : Rat := if x ≤ y then x else y

private def ratMax (x y : Rat) : Rat := if x ≤ y then y else x

/-- Applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  verifiedTemporalScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.verifiedTemporalScope

/-- Section 965.39.3. Attribute qualifying first purchase by the trust to the qualified annuitant. -/
def selfDirectedPlanFirstPurchaser (a : Applicability) (selfDirectedRrspTrust qualifyingFirstPurchase annuitantQualifiedInvestor : Prop) : Prop :=
  a.verified ∧ (selfDirectedRrspTrust ∧ qualifyingFirstPurchase ∧ annuitantQualifiedInvestor)

/-- Section 965.39.4. Québec resident’s acquisition-year and five-year carryforward ceiling before overall income cap. -/
def cooperativeDeductionCarryforward (a : Applicability) (year acquisitionYear : Nat) (adjustedCost previousDeductions claimed : Rat)  (individualNotTrust residentQuebecDecember31 : Prop) : Prop :=
  a.verified ∧ (individualNotTrust ∧ residentQuebecDecember31 ∧ acquisitionYear ≤ year ∧ year ≤ acquisitionYear + 5 ∧ claimed ≤ adjustedCost - previousDeductions)

/-- Section 965.39.5. Attribute partnership cost at the agreed proportion to eligible fiscal period-end member. -/
def cooperativePartnershipDeemedCost (a : Applicability) (partnershipCost agreedShare attributedCost : Rat)  (qualifyingPurchase eligibleMemberAtPeriodEnd : Prop) : Prop :=
  a.verified ∧ (qualifyingPurchase ∧ eligibleMemberAtPeriodEnd ∧ attributedCost = partnershipCost * agreedShare)

/-- Section 965.39.6. 30 percent overall income ceiling. -/
def cooperativeDeductionIncomeCeiling (a : Applicability) (totalIncome claimed : Rat) : Prop :=
  a.verified ∧ (claimed ≤ totalIncome * 3 / 10)

/-- Section 965.39.7. Election triggers prescribed form and received investment return copies with fiscal return. -/
def cooperativeElectionAttachments (a : Applicability) (electsToApplyTitle : Prop) : Prop :=
  a.verified ∧ (electsToApplyTitle)

/-- Section 965.55. Common share carries voting rights in all circumstances. -/
def votingCommonShareDefinition (a : Applicability) (commonShare rightToVoteInAllCircumstances : Prop) : Prop :=
  a.verified ∧ (commonShare ∧ rightToVoteInAllCircumstances)

/-- Section 965.56. Dealer custody route for qualifying and valid shares outside other tax plans. -/
def dealerCustodyPlanRoute (a : Applicability) (nonTrustIndividual arrangementWithDealer custodyOfIndicatedQualifyingOrValidShares includedInOtherTaxPlan : Prop) : Prop :=
  a.verified ∧ (nonTrustIndividual ∧ arrangementWithDealer ∧ custodyOfIndicatedQualifyingOrValidShares ∧ ¬ includedInOtherTaxPlan)

/-- Section 965.57. Sixty-day deadline for issuer steps to list on designated Canadian exchange. -/
def listingStepsTimeliness (a : Applicability) (prospectusReceiptDay listingStepDeadlineDay : Nat)  (qualifiedIssuer publicIssueWithPlanStipulation : Prop) : Prop :=
  a.verified ∧ (qualifiedIssuer ∧ publicIssueWithPlanStipulation ∧ listingStepDeadlineDay = prospectusReceiptDay + 60)

/-- Section 965.58. Dealer must keep a separate Québec account covering all plan transactions. -/
def dealerSeparateQuebecRecordDuty (a : Applicability) (dealerHasIndividualPlanArrangement : Prop) : Prop :=
  a.verified ∧ (dealerHasIndividualPlanArrangement)

/-- Section 965.59. Dealer’s acquisition, certificate and issuer statement checks. -/
def qualifyingShareVerification (a : Applicability) (moneyConsideration publicShareIssue directCertificate certifiedUninterruptedDealerCustody issuerStatedPlanInclusion : Prop) : Prop :=
  a.verified ∧ (moneyConsideration ∧ publicShareIssue ∧ (directCertificate ∨ certifiedUninterruptedDealerCustody) ∧ issuerStatedPlanInclusion)

/-- Section 965.60. Dealer checks Chapter III requirements before inclusion. -/
def validShareDealerCheck (a : Applicability) (dealerProposesToIncludeValidShare chapterIIIRequirementsVerified : Prop) : Prop :=
  a.verified ∧ (dealerProposesToIncludeValidShare ∧ chapterIIIRequirementsVerified)

/-- Section 965.61. Fund must keep separate Québec record of all individual plan transactions. -/
def mutualFundSeparateQuebecRecordDuty (a : Applicability) (qualifiedFundHasIndividualPlanArrangement : Prop) : Prop :=
  a.verified ∧ (qualifiedFundHasIndividualPlanArrangement)

/-- Section 965.62. Trustee or manager files undertaking fulfilment statement within three months. -/
def mutualFundStatementTiming (a : Applicability) (monthsAfterRelevantYear : Rat)  (trusteeOrManagerOfQualifiedFund : Prop) : Prop :=
  a.verified ∧ (trusteeOrManagerOfQualifiedFund ∧ 0 ≤ monthsAfterRelevantYear ∧ monthsAfterRelevantYear ≤ 3)

/-- Section 965.63. Election requires prescribed plan information and received information-return copies. -/
def stockPlanElectionAttachmentsDuty (a : Applicability) (electsToApplyStockPlanTitle : Prop) : Prop :=
  a.verified ∧ (electsToApplyStockPlanTitle)

/-- Section 965.64. Ordinary statement source before computing statutory asset adjustments. -/
def ordinaryAssetStatementBasis (a : Applicability) (submittedToShareholders mostRecentTaxYearBeforeProspectusEvent compliantWithAccountingPrinciples : Prop) : Prop :=
  a.verified ∧ (submittedToShareholders ∧ mostRecentTaxYearBeforeProspectusEvent ∧ compliantWithAccountingPrinciples)

/-- Section 965.65. Recent amalgamation uses greater of adjusted predecessor aggregate and amalgamated assets. -/
def amalgamationMaximumAssets (a : Applicability) (daysBeforeTrigger : Nat) (combinedPredecessorAssets amalgamatedAssets result : Rat)  (statutoryAmalgamation : Prop) : Prop :=
  a.verified ∧ (statutoryAmalgamation ∧ 0 < daysBeforeTrigger ∧ daysBeforeTrigger ≤ 365 ∧ result = ratMax combinedPredecessorAssets amalgamatedAssets)

/-- Section 965.66. Consolidate associated assets and remove cross-investments and intercompany amounts. -/
def associatedCorporationNetAssets (a : Applicability) (aggregate crossInvestment intercompanyBalances result : Rat)  (associatedDuringTwelveMonths : Prop) : Prop :=
  a.verified ∧ (associatedDuringTwelveMonths ∧ result = aggregate - crossInvestment - intercompanyBalances)

/-- Section 965.67. Check every independently determined fiscal-period combination. -/
def assetComputationAllCombinations (a : Applicability) (possible verified : List Nat) : Prop :=
  a.verified ∧ (∀ fiscalCombination ∈ possible, fiscalCombination ∈ verified)

/-- Section 965.68. Use statements at the beginning of first fiscal period. -/
def initialFiscalPeriodStatementRule (a : Applicability) (firstFiscalPeriod assetComputationUnder965_64 : Prop) : Prop :=
  a.verified ∧ (firstFiscalPeriod ∧ assetComputationUnder965_64)

/-- Section 965.69. Exclude former government associate’s assets when no longer associated at issue end. -/
def excludeFormerGovernmentAssociatedAssets (a : Applicability) (issuerDescribedIn965_70 publiclyIssues governmentNoLongerAssociatedAtIssueEnd : Prop) : Prop :=
  a.verified ∧ (issuerDescribedIn965_70 ∧ publiclyIssues ∧ governmentNoLongerAssociatedAtIssueEnd)

/-- Section 965.70. Former government associate branch for qualifying issuer classification. -/
def formerGovernmentAssociatedIssuerRoute (a : Applicability) (qualifiesButForGovernmentAssociateAtProspectusEvent noLongerAssociatedWhenIssueEnds : Prop) : Prop :=
  a.verified ∧ (qualifiesButForGovernmentAssociateAtProspectusEvent ∧ noLongerAssociatedWhenIssueEnds)

/-- Section 965.71. Exclude former venture capital associate assets when association ends before issue completes. -/
def excludeFormerVentureCapitalAssociate (a : Applicability) (qualifiesExceptForVentureCapitalAssociationWhenProspectusEvent publicShareIssue noLongerAssociatedAtIssueEnd : Prop) : Prop :=
  a.verified ∧ (qualifiesExceptForVentureCapitalAssociationWhenProspectusEvent ∧ publicShareIssue ∧ noLongerAssociatedAtIssueEnd)

/-- Section 965.72. Requirement applies in every relevant fiscal period. -/
def requirementsForAllRelevantPeriods (a : Applicability) (relevant verified : List Nat) : Prop :=
  a.verified ∧ (∀ fiscalPeriod ∈ relevant, fiscalPeriod ∈ verified)

/-- Section 965.73. Disregard purpose-driven asset reduction unless Minister decides otherwise. -/
def assetReductionDisregarded (a : Applicability) (issuerOrAssociateReducedAssets reductionToReachUnder200Million ministerDecidesOtherwise : Prop) : Prop :=
  a.verified ∧ (issuerOrAssociateReducedAssets ∧ reductionToReachUnder200Million ∧ ¬ ministerDecidesOtherwise)

/-- Section 965.74. Voting and absence of redemption or purchase rights as required ordinary share conditions. -/
def ordinaryQualifyingSharePrerequisite (a : Applicability) (commonVotingShare directOrIndirectPurchaseRight issuerRedemptionRight : Prop) : Prop :=
  a.verified ∧ (commonVotingShare ∧ ¬ directOrIndirectPurchaseRight ∧ ¬ issuerRedemptionRight)

/-- Section 965.75. Three certificate delivery and registration routes. -/
def certificateDeliveryRoutes (a : Applicability) (issuerDeliveredDirectly dealerCertifiedContinuousCustody issuedAndRegisteredToDealerOrNominee : Prop) : Prop :=
  a.verified ∧ (issuerDeliveredDirectly ∨ dealerCertifiedContinuousCustody ∨ issuedAndRegisteredToDealerOrNominee)

/-- Section 965.76. Fund acquisition requirements for exempt-distribution qualifying share route. -/
def exemptDistributionFundPurchasePrerequisite (a : Applicability) (qualifyingMutualFund firstPurchaser moneyConsideration qualifyingExemptDistribution notIntermediaryOrFirmUnderwriter : Prop) : Prop :=
  a.verified ∧ (qualifyingMutualFund ∧ firstPurchaser ∧ moneyConsideration ∧ qualifyingExemptDistribution ∧ notIntermediaryOrFirmUnderwriter)

/-- Section 965.77. Prior issue outside specified exemption removes paragraph c condition. -/
def advanceRulingConditionException (a : Applicability) (priorTitlePublicIssue otherThanQualifyingProspectusExemption : Prop) : Prop :=
  a.verified ∧ (priorTitlePublicIssue ∧ otherThanQualifyingProspectusExemption)

/-- Section 965.78. Required manager’s statement on issuer and exempted qualifying share. -/
def exemptIssueCertificateContents (a : Applicability) (fromIssuerManager certifiesQualifiedIssuer certifiesQualifyingShareForExemptDistribution : Prop) : Prop :=
  a.verified ∧ (fromIssuerManager ∧ certifiesQualifiedIssuer ∧ certifiesQualifyingShareForExemptDistribution)

/-- Section 965.79. Major proceeds used to acquire securities disable qualification absent statutory exception. -/
def securitiesAcquisitionProceedsDisqualification (a : Applicability) (majorProceedsUsedForSecuritiesAcquisition statutoryException : Prop) : Prop :=
  a.verified ∧ (majorProceedsUsedForSecuritiesAcquisition ∧ ¬ statutoryException)

/-- Section 965.80. Proceeds paying qualifying acquisition debt deemed used for acquisition. -/
def repaymentDeemedAcquisitionUse (a : Applicability) (prospectusShowsProceeds repaysBorrowedMoneyOrDebt contractedWithinReasonableProspectusPeriod financingSecuritiesAcquisition : Prop) : Prop :=
  a.verified ∧ (prospectusShowsProceeds ∧ repaysBorrowedMoneyOrDebt ∧ contractedWithinReasonableProspectusPeriod ∧ financingSecuritiesAcquisition)

/-- Section 965.81. Acquisition financing and resulting statutory amalgamation trigger conditions. -/
def amalgamationDeemingPrerequisites (a : Applicability) (proceedsRepayQualifyingAcquisitionFinancing issuerAmalgamatesAcquirerAndOtherIssuer statutoryAmalgamation : Prop) : Prop :=
  a.verified ∧ (proceedsRepayQualifyingAcquisitionFinancing ∧ issuerAmalgamatesAcquirerAndOtherIssuer ∧ statutoryAmalgamation)

/-- Section 965.82. Dealer inventory property excluded from relevant acquisition securities definition. -/
def dealerInventorySecurityExcluded (a : Applicability) (issuerOperatesDealerBusiness propertyRecordedInInventory : Prop) : Prop :=
  a.verified ∧ (issuerOperatesDealerBusiness ∧ propertyRecordedInInventory)

/-- Section 965.83. Bank issuer excluded from section 965.79 disqualification. -/
def bankExceptionToShareDisqualification (a : Applicability) (bankIssuer : Prop) : Prop :=
  a.verified ∧ (bankIssuer)

/-- Section 965.84. Prospectus-linked outside-Québec activity and Minister’s Québec harm finding trigger disqualification. -/
def outsideQuebecActivityDisqualification (a : Applicability) (proceedsRelateToOutsideQuebecActivity ministerFindsTangibleNegativeImpact : Prop) : Prop :=
  a.verified ∧ (proceedsRelateToOutsideQuebecActivity ∧ ministerFindsTangibleNegativeImpact)

/-- Section 965.85. Fund and prospectus conditions for security qualification. -/
def qualifyingSecurityProspectusGate (a : Applicability) (issuedByQualifiedMutualFund prospectusAllowsPlanInclusion prospectusStatesTaxBenefit : Prop) : Prop :=
  a.verified ∧ (issuedByQualifiedMutualFund ∧ prospectusAllowsPlanInclusion ∧ prospectusStatesTaxBenefit)

/-- Section 965.86. Ordinary trading-session acquisition and stock exchange eligibility. -/
def validShareExchangeTradePrerequisite (a : Applicability) (acquiredThroughExchangeTrade duringTradingSession listedOnQualifyingExchangeAtAcquisition : Prop) : Prop :=
  a.verified ∧ (acquiredThroughExchangeTrade ∧ duringTradingSession ∧ listedOnQualifyingExchangeAtAcquisition)

/-- Section 965.87. First purchaser route for valid share acquisition. -/
def validShareFirstPurchasePrerequisite (a : Applicability) (individualOrQualifiedMutualFund firstPurchaser notIntermediaryOrFirmUnderwriter listedOnQualifyingExchangeWhenAcquired : Prop) : Prop :=
  a.verified ∧ (individualOrQualifiedMutualFund ∧ firstPurchaser ∧ notIntermediaryOrFirmUnderwriter ∧ listedOnQualifyingExchangeWhenAcquired)

/-- Section 965.88. Prescribed designation application, director certification and exchange listing. -/
def shareDesignationFilingGate (a : Applicability) (prescribedApplication directorCertification listedOnDesignatedCanadianExchangeOnApplicationDate : Prop) : Prop :=
  a.verified ∧ (prescribedApplication ∧ directorCertification ∧ listedOnDesignatedCanadianExchangeOnApplicationDate)

/-- Section 965.89. Qualified issuer may request class listing based on an exempt-distribution qualifying share. -/
def exemptShareClassListRequest (a : Applicability) (qualifiedIssuer completedPublicShareIssue classIncludesShareQualifyingUnder965_76 : Prop) : Prop :=
  a.verified ∧ (qualifiedIssuer ∧ completedPublicShareIssue ∧ classIncludesShareQualifyingUnder965_76)

/-- Section 965.90. Canadian incorporation and Québec management with strict asset and wage thresholds. -/
def ordinaryIssuerAssetAndWagesGate (a : Applicability) (assets quebecWageFraction : Rat)  (canadianCorporation centralManagementInQuebec : Prop) : Prop :=
  a.verified ∧ (canadianCorporation ∧ centralManagementInQuebec ∧ assets < 200000000 ∧ 1 / 2 < quebecWageFraction)

/-- Section 965.91. Twelve-month designated listing and qualifying service contract deem the issuer to have at least five qualifying employees. -/
def employeeCountExchangeDeemingPrerequisite (a : Applicability) (ordinaryFullTimeEmployeesNeeded : Nat)  (qualifyingShareClassListedThroughoutPrecedingTwelveMonths qualifyingServiceContract : Prop) : Prop :=
  a.verified ∧ (qualifyingShareClassListedThroughoutPrecedingTwelveMonths ∧ qualifyingServiceContract ∧ 5 < ordinaryFullTimeEmployeesNeeded)

/-- Section 965.92. At least 20 percent qualifying voting investment. -/
def qualifiedVotingInvestmentThreshold (a : Applicability) (votingFraction : Rat)  (particularCorporationMeets965_90e : Prop) : Prop :=
  a.verified ∧ (particularCorporationMeets965_90e ∧ 1 / 5 ≤ votingFraction)

/-- Section 965.93. Minister may require documents to establish compliance with the 50 percent property limit. -/
def issuerPropertyDocumentsPower (a : Applicability) (documentDeemedNecessaryToTestStatutoryPropertyLimit : Prop) : Prop :=
  a.verified ∧ (documentDeemedNecessaryToTestStatutoryPropertyLimit)

/-- Section 965.94. Québec connection and subsidiary property prerequisites for holding-company route. -/
def issuerHoldingCompanyPrerequisite (a : Applicability) (canadianCorporation headOfficeInQuebec principalPlaceOfBusinessInQuebec substantiallyAllAssetsAreControlledSubsidiarySharesOrDebt : Prop) : Prop :=
  a.verified ∧ (canadianCorporation ∧ (headOfficeInQuebec ∨ principalPlaceOfBusinessInQuebec) ∧ substantiallyAllAssetsAreControlledSubsidiarySharesOrDebt)

/-- Section 965.95. Canadian capital pool issuer’s prospectus receipt and asset threshold prerequisites. -/
def capitalPoolDesignationAssetPrerequisite (a : Applicability) (assets : Rat)  (capitalPoolCompany distributedUnderAMFReceipt canadianCorporation : Prop) : Prop :=
  a.verified ∧ (capitalPoolCompany ∧ distributedUnderAMFReceipt ∧ canadianCorporation ∧ assets < 200000000)

/-- Section 965.95.1. Exempt distribution must occur concurrently with eligible transaction. -/
def capitalPoolExemptIssueTiming (a : Applicability) (capitalPoolCompany exemptIssueToQualifiedMutualFund contemporaneousEligibleTransaction : Prop) : Prop :=
  a.verified ∧ (capitalPoolCompany ∧ exemptIssueToQualifiedMutualFund ∧ contemporaneousEligibleTransaction)

/-- Section 965.96. Substitute relevant predecessor’s Québec wage fraction, strictly over one-half. -/
def amalgamatedIssuerWagesThreshold (a : Applicability) (predecessorQuebecWageFraction : Rat)  (statutoryAmalgamation : Prop) : Prop :=
  a.verified ∧ (statutoryAmalgamation ∧ 1 / 2 < predecessorQuebecWageFraction)

/-- Section 965.97. Earlier amalgamation within twelve months triggers predecessor-level wage inquiry. -/
def recursiveAmalgamationWageRuleGate (a : Applicability) (monthsUntilProspectusTrigger : Rat)  (eligiblePredecessorWasAmalgamated : Prop) : Prop :=
  a.verified ∧ (eligiblePredecessorWasAmalgamated ∧ 0 ≤ monthsUntilProspectusTrigger ∧ monthsUntilProspectusTrigger < 12)

/-- Section 965.98. Winding-up route threshold for substitution in employee test. -/
def subsidiaryWindingUpEmployeeGate (a : Applicability) (issuerFailsEmployeeRequirement qualifyingParentAndSubsidiaryWindingUp terminatedWithinPrecedingTwelveMonths : Prop) : Prop :=
  a.verified ∧ (issuerFailsEmployeeRequirement ∧ qualifyingParentAndSubsidiaryWindingUp ∧ terminatedWithinPrecedingTwelveMonths)

/-- Section 965.99. Recursive subsidiary relationship and failure prerequisites. -/
def secondWindingUpEmployeeGate (a : Applicability) (particularSubsidiaryFailsEmployeeRequirement subsidiaryWasParentImmediatelyBeforeSecondWindingUp : Prop) : Prop :=
  a.verified ∧ (particularSubsidiaryFailsEmployeeRequirement ∧ subsidiaryWasParentImmediatelyBeforeSecondWindingUp)

/-- Section 965.100. Ministerial finding triggers continuation-business employment and wage rules. -/
def businessContinuationFinding (a : Applicability) (ministerDecidesMainlyContinuesAnotherTaxpayersPriorBusiness : Prop) : Prop :=
  a.verified ∧ (ministerDecidesMainlyContinuesAnotherTaxpayersPriorBusiness)

/-- Section 965.101. Recent fiscal-period change requires examining each preceding taxation year within 365 days. -/
def modifiedFiscalPeriodWagesGate (a : Applicability) (daysBeforeProspectusTrigger : Nat)  (corporationModifiedUsualAcceptedFiscalPeriod : Prop) : Prop :=
  a.verified ∧ (corporationModifiedUsualAcceptedFiscalPeriod ∧ 0 < daysBeforeProspectusTrigger ∧ daysBeforeProspectusTrigger ≤ 365)

/-- Section 965.102. Use opening statements for first fiscal-period property test absent paragraph c exception. -/
def firstFiscalPeriodPropertyBalance (a : Applicability) (firstFiscalPeriod coveredByParagraphCException : Prop) : Prop :=
  a.verified ∧ (firstFiscalPeriod ∧ ¬ coveredByParagraphCException)

/-- Section 965.103. Issuer may elect the property-test rules for predominantly Québec research financing. -/
def researchFinancingElection (a : Applicability) (majorIssueProceedsFinanceResearchAndDevelopmentInQuebec : Prop) : Prop :=
  a.verified ∧ (majorIssueProceedsFinanceResearchAndDevelopmentInQuebec)

/-- Section 965.104. Ministerial authority to address substantial composition changes during the statutory period. -/
def ministerMayUseAdjustedPropertyEvidence (a : Applicability) (substantialCompositionChangeInStatutoryWindow ministerFindsOtherObjectivesMet : Prop) : Prop :=
  a.verified ∧ (substantialCompositionChangeInStatutoryWindow ∧ ministerFindsOtherObjectivesMet)

/-- Section 965.105. Purchase or redemption exclusion trigger in the statutory lookback window. -/
def purchaseRedemptionLookbackGate (a : Applicability) (transactionInFifthCalendarYearThroughProspectusWindow coveredPurchaseOrRedemption : Prop) : Prop :=
  a.verified ∧ (transactionInFifthCalendarYearThroughProspectusWindow ∧ coveredPurchaseOrRedemption)

/-- Section 965.106. Fractional share is one classification for section 965.105. -/
def fractionalShare105Category (a : Applicability) (fractionalShare : Prop) : Prop :=
  a.verified ∧ (fractionalShare)

/-- Section 965.107. Covered transaction and lookback prerequisites. -/
def transactionLookbackGate (a : Applicability) (transactionInFifthCalendarYearThroughProspectusWindow issuedSharesSubjectToCoveredTransaction : Prop) : Prop :=
  a.verified ∧ (transactionInFifthCalendarYearThroughProspectusWindow ∧ issuedSharesSubjectToCoveredTransaction)

/-- Section 965.108. Fractional share is one classification for section 965.107. -/
def fractionalShare107Category (a : Applicability) (fractionalShare : Prop) : Prop :=
  a.verified ∧ (fractionalShare)

/-- Section 965.109. Minister’s comparison with hypothetical share acquisition amount. -/
def redemptionCounterfactualAmount (a : Applicability) (amount counterfactualCost : Rat)  (ministerSoFinds : Prop) : Prop :=
  a.verified ∧ (ministerSoFinds ∧ counterfactualCost ≤ amount)

/-- Section 965.110. Timing and effect on shareholder equity as disqualification prerequisites. -/
def equityTransactionLookbackGate (a : Applicability) (inFifthCalendarYearThroughProspectusWindow netShareholderEquityAffected coveredTransactions : Prop) : Prop :=
  a.verified ∧ (inFifthCalendarYearThroughProspectusWindow ∧ netShareholderEquityAffected ∧ coveredTransactions)

/-- Section 965.111. Fractional share classification for section 965.110. -/
def fractionalShare110Category (a : Applicability) (fractionalShare : Prop) : Prop :=
  a.verified ∧ (fractionalShare)

/-- Section 965.112. Qualifying transaction serves statutory or sectoral regulatory requirements. -/
def sectorComplianceTransaction (a : Applicability) (transactionOrSeries toMeetActOrSectorRegulationRequirements : Prop) : Prop :=
  a.verified ∧ (transactionOrSeries ∧ toMeetActOrSectorRegulationRequirements)

/-- Section 965.113. Exception when verified capital reduction is strictly less than five percent of relevant paid-up capital. -/
def reductionExceptionPrerequisite (a : Applicability) (capitalReduction paidUpCapital : Rat)  (transactionWithin965_105Or107Or110 : Prop) : Prop :=
  a.verified ∧ (transactionWithin965_105Or107Or110 ∧ capitalReduction < paidUpCapital / 20)

/-- Section 965.114. Plan issuance and share-history prerequisites. -/
def firstPlanIssueHistoryPrerequisite (a : Applicability) (plansQualifyingIssue priorPlanStipulatedShare priorCoveredReplacementShare : Prop) : Prop :=
  a.verified ∧ (plansQualifyingIssue ∧ ¬ priorPlanStipulatedShare ∧ ¬ priorCoveredReplacementShare)

/-- Section 965.115. Ministerial finding permits transaction without linked second-paragraph requirement. -/
def undesirableSituationException (a : Applicability) (coveredTransaction ministerFindsOtherwiseUndesirableSituation : Prop) : Prop :=
  a.verified ∧ (coveredTransaction ∧ ministerFindsOtherwiseUndesirableSituation)

/-- Section 965.116. Ministerial avoidance finding excludes issuer from qualification. -/
def avoidanceOfIssuerTestsDisqualification (a : Applicability) (transactionOrSeries ministerReasonablyBelievesDesignedToMeetEmployeeOrPropertyTest : Prop) : Prop :=
  a.verified ∧ (transactionOrSeries ∧ ministerReasonablyBelievesDesignedToMeetEmployeeOrPropertyTest)

/-- Section 965.117. Securities Act definition plus requirements of the division. -/
def qualifiedMutualFundGeneralDefinition (a : Applicability) (securitiesActMutualFund divisionRequirementsMet : Prop) : Prop :=
  a.verified ∧ (securitiesActMutualFund ∧ divisionRequirementsMet)

/-- Section 965.118. Fund establishment and manager or trustee’s residence and establishment conditions. -/
def qualifiedMutualFundLocationGate (a : Applicability) (fundEstablishedInQuebec managerOrTrusteeResidentCanada managerOrTrusteeQuebecEstablishment : Prop) : Prop :=
  a.verified ∧ (fundEstablishedInQuebec ∧ managerOrTrusteeResidentCanada ∧ managerOrTrusteeQuebecEstablishment)

/-- Section 965.119. Eligible public issue triggers required prospectus undertakings. -/
def fundProspectusUndertakingDuty (a : Applicability) (qualifiedFund eligiblePublicIssue : Prop) : Prop :=
  a.verified ∧ (qualifiedFund ∧ eligiblePublicIssue)

/-- Section 965.120. Intent to use expected proceeds triggers specified prospectus stipulations. -/
def intendedExpectedProceedsUndertaking (a : Applicability) (qualifiedFund intendsPublicSecurityIssue intendsAcquisitionUsingExpectedProceeds : Prop) : Prop :=
  a.verified ∧ (qualifiedFund ∧ intendsPublicSecurityIssue ∧ intendsAcquisitionUsingExpectedProceeds)

/-- Section 965.121. First eligible issue opens alternate prospectus undertaking route. -/
def firstFundIssueAlternativeElectionGate (a : Applicability) (qualifiedMutualFund firstPublicPlanEligibleSecurityIssue : Prop) : Prop :=
  a.verified ∧ (qualifiedMutualFund ∧ firstPublicPlanEligibleSecurityIssue)

/-- Section 965.122. Prospectus specifying percentage must also stipulate qualifying-share allocation portion. -/
def fundPercentAllocationDisclosure (a : Applicability) (stipulatesPercentageUnder965_124a : Prop) : Prop :=
  a.verified ∧ (stipulatesPercentageUnder965_124a)

/-- Section 965.123. 150 percent adjusted cost branch during specified historical acquisition window. -/
def qualifyingShareAdjustedCostHistorical (a : Applicability) (costWithoutFees adjustedCost : Rat)  (acquiredAfterMarch19_2009Before2011 : Prop) : Prop :=
  a.verified ∧ (acquiredAfterMarch19_2009Before2011 ∧ adjustedCost = costWithoutFees * 3 / 2)

/-- Section 965.124. Adjusted cost multiplies eligible purchase cost by prospectus percentage. -/
def qualifyingSecurityAdjustedCostProspectus (a : Applicability) (costWithoutFees prospectusPercentage adjustedCost : Rat)  (percentageStatedInFinalProspectus : Prop) : Prop :=
  a.verified ∧ (percentageStatedInFinalProspectus ∧ adjustedCost = costWithoutFees * prospectusPercentage)

/-- Section 965.125. 150 percent adjusted cost branch for valid shares in the historical window. -/
def validShareAdjustedCostHistorical (a : Applicability) (costWithoutFees adjustedCost : Rat)  (acquiredAfterMarch19_2009Before2011 : Prop) : Prop :=
  a.verified ∧ (acquiredAfterMarch19_2009Before2011 ∧ adjustedCost = costWithoutFees * 3 / 2)

/-- Section 965.126. Plan acquisition deduction limited by lesser of two verified component calculations. -/
def stockSavingsAcquisitionDeductionCap (a : Applicability) (componentA componentB componentC componentD componentE componentF claimed : Rat)  (residentAtDecember31 acquiredQualifyingInterestIncludedInBeneficiaryPlan : Prop) : Prop :=
  a.verified ∧ (residentAtDecember31 ∧ acquiredQualifyingInterestIncludedInBeneficiaryPlan ∧ claimed ≤ ratMin (componentA + componentB) ((componentC - componentD) - (componentE - componentF)))

/-- Section 965.127. 10 percent annual total-income ceiling. -/
def stockSavingsIncomeCeiling (a : Applicability) (deduction totalIncome : Rat) : Prop :=
  a.verified ∧ (deduction ≤ totalIncome / 10)

/-- Section 965.128. Withdrawal inclusion uses lesser of prescribed arithmetic amounts. -/
def withdrawalIncomeFormula (a : Applicability) (componentA componentB componentC componentD componentE componentF amount : Rat)  (residentAtDecember31 withdrewShareOrSecurityFromBeneficiaryPlan : Prop) : Prop :=
  a.verified ∧ (residentAtDecember31 ∧ withdrewShareOrSecurityFromBeneficiaryPlan ∧ amount = ratMin (componentA + componentB) ((componentC - componentD) - (componentE - componentF)))

/-- Section 965.129. Compute deficiency with independently verified costs and statutory offsets. -/
def coverageDeficiencyFormula (a : Applicability) (shareCost securityCost componentC componentD amount : Rat) : Prop :=
  a.verified ∧ (amount = shareCost + securityCost - (componentC + componentD))

/-- Section 965.130. Covered deemed disposition is not a withdrawal absent second-paragraph exception. -/
def deemedDispositionNotWithdrawal (a : Applicability) (deemedDispositionUnder299Or436Or440 shareInPlan secondParagraphException : Prop) : Prop :=
  a.verified ∧ (deemedDispositionUnder299Or436Or440 ∧ shareInPlan ∧ ¬ secondParagraphException)

/-- Section 965.131. Qualifying shares-only split or replacement with valid certificates avoids a withdrawal. -/
def shareReplacementNotWithdrawal (a : Applicability) (qualifyingShareIncludedInPlan qualifyingSplitOrReplacement sharesOnlyConsideration certificatesComplyForAllShares : Prop) : Prop :=
  a.verified ∧ (qualifyingShareIncludedInPlan ∧ qualifyingSplitOrReplacement ∧ sharesOnlyConsideration ∧ certificatesComplyForAllShares)

/-- Section 965.132. Per-share adjusted cost after split or replacement. -/
def splitShareAdjustedCost (a : Applicability) (oldAdjustedCost numberOfShares newAdjustedCost : Rat)  (section965_131SecondParagraphCase : Prop) : Prop :=
  a.verified ∧ (section965_131SecondParagraphCase ∧ 0 < numberOfShares ∧ newAdjustedCost = oldAdjustedCost / numberOfShares)

/-- Section 965.133. New share deemed acquired by fund at original time and with same funds. -/
def fundReplacementDeemedAcquisition (a : Applicability) (qualifiedFundOwnsQualifyingShare qualifyingSplitOrReplacement sharesOnlyConsideration : Prop) : Prop :=
  a.verified ∧ (qualifiedFundOwnsQualifyingShare ∧ qualifyingSplitOrReplacement ∧ sharesOnlyConsideration)

/-- Section 966. Surrender is an included life-policy disposition subject to exceptions in the definition. -/
def policySurrenderDisposition (a : Applicability) (policySurrendered statutoryExclusion : Prop) : Prop :=
  a.verified ∧ (policySurrendered ∧ ¬ statutoryExclusion)

/-- Section 966.1. Original policyholder acquires on the later of effective date and signed application filing. -/
def originalPolicyAcquisitionDay (a : Applicability) (effectiveDay filingDay acquisitionDay : Nat)  (heldInterestSinceIssue : Prop) : Prop :=
  a.verified ∧ (heldInterestSinceIssue ∧ acquisitionDay = max effectiveDay filingDay)

/-- Section 967. Entitlement to policy dividend or equivalent triggers deemed disposition at that time. -/
def policyDividendDeemedDisposition (a : Applicability) (policyholderEntitledToDividendEquivalent : Prop) : Prop :=
  a.verified ∧ (policyholderEntitledToDividendEquivalent)

/-- Section 967.1. Rule on post-2016 term conversion deemed issue time for listed contexts. -/
def termConversionPolicyReissueRoute (a : Applicability) (nonAnnuityPolicyIssuedBefore2017 firstQualifyingPost2016Event termConvertedToPermanentUnderPolicy : Prop) : Prop :=
  a.verified ∧ (nonAnnuityPolicyIssuedBefore2017 ∧ firstQualifyingPost2016Event ∧ termConvertedToPermanentUnderPolicy)

/-- Section 968. Income inclusion for excess of disposition proceeds over adjusted cost basis. -/
def policyDispositionIncomeExcess (a : Applicability) (proceeds costBasis amount : Rat)  (coveredDisposition : Prop) : Prop :=
  a.verified ∧ (coveredDisposition ∧ amount = ratMax 0 (proceeds - costBasis))

/-- Section 968.1. Historical contract class and date prerequisite. -/
def historicalAnnuityIncomeTimingGate (a : Applicability) (policyOfClass968 regulatedLifeAnnuity enteredAfterNovember16_1978BeforeStatutoryCutoff : Prop) : Prop :=
  a.verified ∧ (policyOfClass968 ∧ regulatedLifeAnnuity ∧ enteredAfterNovember16_1978BeforeStatutoryCutoff)

/-- Section 970. Annuity purchase price deemed equal to pre-first-payment adjusted policy basis. -/
def annuityConversionPurchasePrice (a : Applicability) (costBasis purchasePrice : Rat)  (nonAnnuityPolicyLastAcquiredBeforeDecember2_1982 allNonDividendProceedsInAnnuityForm beforeDeathOfInsured : Prop) : Prop :=
  a.verified ∧ (nonAnnuityPolicyLastAcquiredBeforeDecember2_1982 ∧ allNonDividendProceedsInAnnuityForm ∧ beforeDeathOfInsured ∧ purchasePrice = costBasis)

/-- Section 971. Non-arm’s-length branch of policy disposition rule. -/
def nonArmsLengthPolicyDispositionPrerequisite (a : Applicability) (disposedOfPolicyInterest noArmsLengthDealingWithRecipient : Prop) : Prop :=
  a.verified ∧ (disposedOfPolicyInterest ∧ noArmsLengthDealingWithRecipient)

/-- Section 971.1. No-consideration child transfer with the statutory insured-child relationship. -/
def policyTransferToChildRollover (a : Applicability) (nonAnnuityPolicy transferredToPolicyholdersChild withoutConsideration insuredIsChildOfHolderOrTransferee : Prop) : Prop :=
  a.verified ∧ (nonAnnuityPolicy ∧ transferredToPolicyholdersChild ∧ withoutConsideration ∧ insuredIsChildOfHolderOrTransferee)

/-- Section 971.2. Covered policy transferred to spouse or former spouse in settlement of marital rights. -/
def spousalSettlementPolicyTransferGate (a : Applicability) (notPolicyUnder968SecondParagraph transfereeSpouseOrFormerSpouse transferredInSettlementOfMaritalRights : Prop) : Prop :=
  a.verified ∧ (notPolicyUnder968SecondParagraph ∧ transfereeSpouseOrFormerSpouse ∧ transferredInSettlementOfMaritalRights)

/-- Section 971.3. Death, Canadian residence, and eligible policy type prerequisites. -/
def deathTransferPolicyPrerequisite (a : Applicability) (transferredConsequentOnDeath heldCanadianResidenceImmediatelyBeforeDeath notPolicyUnder968SecondParagraph : Prop) : Prop :=
  a.verified ∧ (transferredConsequentOnDeath ∧ heldCanadianResidenceImmediatelyBeforeDeath ∧ notPolicyUnder968SecondParagraph)

/-- Section 972. Statutory disposition proceeds exclude amounts payable out of the applicable segregated fund. -/
def segregatedFundProceedsExclusion (a : Applicability) (insurerReservesVaryWithFundAssets proceedsPayableOutOfFund : Prop) : Prop :=
  a.verified ∧ (insurerReservesVaryWithFundAssets ∧ proceedsPayableOutOfFund)

/-- Section 976. Positive excess of independently determined inclusions over section 976.1 reductions. -/
def policyAdjustedCostBasisExcess (a : Applicability) (aggregate deductions basis : Rat) : Prop :=
  a.verified ∧ (basis = ratMax 0 (aggregate - deductions))

/-- Section 976.0.1. Policy loan amount uses statutory A minus B formula. -/
def policyLoanBasisAdjustment (a : Applicability) (componentA componentB adjustment : Rat) : Prop :=
  a.verified ∧ (adjustment = componentA - componentB)

/-- Section 976.0.2. Post-2016 issue and disposition prerequisites for deemed prior repayment. -/
def deemedPolicyLoanRepaymentDateGate (a : Applicability) (policyIssuedAfter2016 dispositionByTaxpayer : Prop) : Prop :=
  a.verified ∧ (policyIssuedAfter2016 ∧ dispositionByTaxpayer)

/-- Section 976.1. Aggregate subtraction includes prior proceeds to which policyholder was entitled. -/
def priorDisposalProceedsBasisReduction (a : Applicability) (entitlementBeforeRelevantTime proceedsFromDispositionOfPolicyInterests : Prop) : Prop :=
  a.verified ∧ (entitlementBeforeRelevantTime ∧ proceedsFromDispositionOfPolicyInterests)

/-- Section 976.2. Six-component coverage termination formula with independently supplied components. -/
def terminationCoverageBasisAdjustment (a : Applicability) (componentA componentB componentC componentD componentE componentF adjustment : Rat) : Prop :=
  a.verified ∧ (componentE ≠ 0 ∧ adjustment = componentA * (componentB + componentC + componentD) / componentE - componentF)

/-- Section 977. Applicability conditions for special segregated-fund premium treatment. -/
def segregatedAllocationPremiumRulePrerequisite (a : Applicability) (premiumOnPolicy insurerReservesVaryWithSegregatedFundProperty : Prop) : Prop :=
  a.verified ∧ (premiumOnPolicy ∧ insurerReservesVaryWithSegregatedFundProperty)

/-- Section 977.1. Allocate basis to partial disposition using verified statutory denominator. -/
def partialDispositionBasisFormula (a : Applicability) (wholeInterestBasis proceeds denominator partBasis : Rat)  (partialDisposition acquiredAfterDecember1_1982 : Prop) : Prop :=
  a.verified ∧ (partialDisposition ∧ acquiredAfterDecember1_1982 ∧ denominator ≠ 0 ∧ partBasis = wholeInterestBasis * proceeds / denominator)

/-- Section 977.2. Historical leveraged insurance surrender deduction date and transaction prerequisites. -/
def historicLeveragedInsuranceSurrenderGate (a : Applicability) (leveragedPolicyInterest surrenderPartialOrComplete dispositionAfterMarch20_2013BeforeApril2014 : Prop) : Prop :=
  a.verified ∧ (leveragedPolicyInterest ∧ surrenderPartialOrComplete ∧ dispositionAfterMarch20_2013BeforeApril2014)

/-- Section 979.19. Define cemetery care trust by provincial statute and purpose. -/
def cemeteryCareTrustDefinition (a : Applicability) (trustEstablishedUnderProvincialAct cemeteryCareAndMaintenancePurpose : Prop) : Prop :=
  a.verified ∧ (trustEstablishedUnderProvincialAct ∧ cemeteryCareAndMaintenancePurpose)

/-- Section 979.20. Mere accrual, addition or credit to eligible arrangement does not cause income inclusion. -/
def funeralArrangementAccrualExclusion (a : Applicability) (eligibleFuneralArrangement solelyAccruedAddedOrCredited : Prop) : Prop :=
  a.verified ∧ (eligibleFuneralArrangement ∧ solelyAccruedAddedOrCredited)

/-- Section 979.21. Lesser-of property income calculation for eligible non-service distribution. -/
def funeralArrangementDistributionIncome (a : Applicability) (distribution componentA componentB componentC componentD inclusion : Rat)  (eligibleAtEstablishment distributionFromIndividualsBalance nonServicePayment : Prop) : Prop :=
  a.verified ∧ (eligibleAtEstablishment ∧ distributionFromIndividualsBalance ∧ nonServicePayment ∧ inclusion = ratMin distribution (componentA + componentB - (componentC - componentD)))

/-- Section 979.22. Covered transfer deemed distributed to the transferor if living when transferred. -/
def funeralTransferDeemedDistributedToLivingTransferor (a : Applicability) (coveredBalanceTransfer transferorAliveAtTransfer : Prop) : Prop :=
  a.verified ∧ (coveredBalanceTransfer ∧ transferorAliveAtTransfer)

/-- Section 979.23. Full same-person arrangement transfer and immediate termination excepted. -/
def funeralArrangementFullTransferException (a : Applicability) (sameTransferorAndRecipient transferredFullBalance immediatelyTerminatedTransferorArrangement : Prop) : Prop :=
  a.verified ∧ (sameTransferorAndRecipient ∧ transferredFullBalance ∧ immediatelyTerminatedTransferorArrangement)

/-- Section 979.24. Qualified property allocation branch distinguished from attributable investment returns. -/
def reserveEligibleAdditionClassification (a : Applicability) (qualifiedPropertyAllocatedByShipowner attributableInterest attributableDividend proceedsRepresentCapitalGain : Prop) : Prop :=
  a.verified ∧ (qualifiedPropertyAllocatedByShipowner ∧ ¬ attributableInterest ∧ ¬ attributableDividend ∧ ¬ proceedsRepresentCapitalGain)

/-- Section 979.25. Qualifying maintenance, renovation or construction purpose of reserve. -/
def shipownerReservePurposeGate (a : Applicability) (qualifiedShipowner assetsInCapitalReserve qualifyingShipyardVesselWorkPurpose : Prop) : Prop :=
  a.verified ∧ (qualifiedShipowner ∧ assetsInCapitalReserve ∧ qualifyingShipyardVesselWorkPurpose)

/-- Section 979.26. Qualification certificate prerequisite to reserve creation. -/
def shipownerReserveCertificateBeforeCreation (a : Applicability) (certificateObtainedBeforeReserveCreation : Prop) : Prop :=
  a.verified ∧ (certificateObtainedBeforeReserveCreation)

/-- Section 979.27. Reserve begins on the first prescribed notice day. -/
def shipownerReserveStartDay (a : Applicability) (firstNoticeDay firstReserveDay : Nat)  (noticeRequiredBy979_28 : Prop) : Prop :=
  a.verified ∧ (noticeRequiredBy979_28 ∧ firstReserveDay = firstNoticeDay)

/-- Section 979.28. Eligible addition takes effect on the day the shipowner informs the Minister in prescribed form. -/
def shipownerQualifiedAdditionDate (a : Applicability) (noticeDay additionDay : Nat)  (qualifiedProperty allocatedToReserve prescribedNoticeToMinister : Prop) : Prop :=
  a.verified ∧ (qualifiedProperty ∧ allocatedToReserve ∧ prescribedNoticeToMinister ∧ additionDay = noticeDay)

/-- Section 979.29. Ordinary December 31, 2023 deadline and later qualification certificate exception. Input date is YYYYMMDD. -/
def shipownerFirstReserveAdditionTimely (a : Applicability) (additionDate : Nat)  (certifiedAfter2023 reasonableTimeFollowingCertificate : Prop) : Prop :=
  a.verified ∧ (additionDate ≤ 20231231 ∨ (certifiedAfter2023 ∧ reasonableTimeFollowingCertificate))

/-- Section 979.30. Retain interest or dividends attributable to qualified reserve property unless either exception applies. -/
def shipownerReserveInvestmentReturnsGate (a : Applicability) (interestOrDividendsAttributableToQualifiedReserveProperty eligibleWithdrawal qualifyingTaxOrSimilarObligation : Prop) : Prop :=
  a.verified ∧ (interestOrDividendsAttributableToQualifiedReserveProperty ∧ ¬ eligibleWithdrawal ∧ ¬ qualifyingTaxOrSimilarObligation)

/-- Section 979.31. Latest reserve end is December 31, 2033. Input date is YYYYMMDD. -/
def shipownerReserveFinalEndDate (a : Applicability) (actualEndDate : Nat) : Prop :=
  a.verified ∧ (actualEndDate ≤ 20331231)

/-- Section 979.32. Reserve deemed to end on first day of year if prescribed filing fails or ineligible withdrawal occurs. -/
def shipownerReserveEarlyEndTrigger (a : Applicability) (requiredDocumentsMissingForYear ineligibleWithdrawalDuringYear : Prop) : Prop :=
  a.verified ∧ (requiredDocumentsMissingForYear ∨ ineligibleWithdrawalDuringYear)

/-- Section 979.33. Anti-avoidance deeming for tax-driven reserve without the specified shipyard purpose. -/
def shipownerReserveDeemedNeverExisted (a : Applicability) (reasonablyUltimatePurposeTaxBenefit qualifyingShipyardWorkPurpose : Prop) : Prop :=
  a.verified ∧ (reasonablyUltimatePurposeTaxBenefit ∧ ¬ qualifyingShipyardWorkPurpose)

/-- Section 979.34. Minister required to make adjustment necessary after section 979.33 applies. -/
def shipownerReserveReassessmentDuty (a : Applicability) (assessmentNecessaryToApply979_33 : Prop) : Prop :=
  a.verified ∧ (assessmentNecessaryToApply979_33)

/-- Section 979.35. Separate accounting must record specified reserve balances and additions for the year. -/
def shipownerSeparateReserveAccountingDuty (a : Applicability) (qualifiedShipowner hasReserveInYear : Prop) : Prop :=
  a.verified ∧ (qualifiedShipowner ∧ hasReserveInYear)

/-- Section 979.36. Prescribed disclosure covers reserve interest, dividends and realized gains or losses. -/
def shipownerReservePrescribedDisclosureDuty (a : Applicability) (qualifiedShipowner reserveInterestDividendOrDispositionAmountInYear : Prop) : Prop :=
  a.verified ∧ (qualifiedShipowner ∧ reserveInterestDividendOrDispositionAmountInYear)

/-- Section 979.37. File separate accounting and prescribed disclosure with the year’s fiscal return. -/
def shipownerReserveReturnAttachmentsDuty (a : Applicability) (qualifiedShipowner reserveDuringFiscalReturnYear : Prop) : Prop :=
  a.verified ∧ (qualifiedShipowner ∧ reserveDuringFiscalReturnYear)

/-- Section 979.38. Deduction equals included qualifying interest and dividends subject to verified restrictions. -/
def shipownerReserveInterestDeduction (a : Applicability) (includedQualifiedInterestAndDividends deduction : Rat)  (noDuplicativeDeduction remainingStatutoryConditions : Prop) : Prop :=
  a.verified ∧ (noDuplicativeDeduction ∧ remainingStatutoryConditions ∧ deduction = includedQualifiedInterestAndDividends)

/-- Section 979.39. Taxable capital gain on disposition of qualified property held in reserve deemed nil. -/
def shipownerReserveGainIsNil (a : Applicability) (taxableCapitalGain : Rat)  (dispositionOfQualifiedReserveProperty : Prop) : Prop :=
  a.verified ∧ (dispositionOfQualifiedReserveProperty ∧ taxableCapitalGain = 0)

/-- Section 979.40. Denial of loss when original or identical property is allocated through eligible addition in following 90 days. -/
def shipownerLossOnReacquisitionIsNil (a : Applicability) (daysAfterDisposal : Nat) (loss : Rat)  (originalPropertyOutsideReserve allocatedIdenticalOrOriginalPropertyByEligibleAddition : Prop) : Prop :=
  a.verified ∧ (originalPropertyOutsideReserve ∧ allocatedIdenticalOrOriginalPropertyByEligibleAddition ∧ 0 < daysAfterDisposal ∧ daysAfterDisposal ≤ 90 ∧ loss = 0)

/-- Section 980. Title exemption applies to taxable income for qualifying period. -/
def titleExemptIncomeTaxZero (a : Applicability) (tax : Rat)  (statutoryExemptionConditionsThroughoutPeriod : Prop) : Prop :=
  a.verified ∧ (statutoryExemptionConditionsThroughoutPeriod ∧ tax = 0)

/-- Section 981. Apportion taxable income by exempt days over total days. -/
def partYearExemptIncomeFraction (a : Applicability) (annualIncome exemptDays annualDays amount : Rat)  (exemptionForPartOfYear : Prop) : Prop :=
  a.verified ∧ (exemptionForPartOfYear ∧ 0 < annualDays ∧ amount = annualIncome * exemptDays / annualDays)

/-- Section 982. Residence, duties and reciprocity conditions for foreign government officer exemption. -/
def foreignGovernmentOfficerExemptionGate (a : Applicability) (foreignGovernmentOfficerOrServant dutiesRequireCanadianResidence previouslyResidedOutsideCanada countryGrantsEquivalentPrivilege statutoryException : Prop) : Prop :=
  a.verified ∧ (foreignGovernmentOfficerOrServant ∧ dutiesRequireCanadianResidence ∧ previouslyResidedOutsideCanada ∧ countryGrantsEquivalentPrivilege ∧ ¬ statutoryException)

/-- Section 983. Household and employee scope with reciprocal privilege. -/
def foreignOfficerHouseholdExemptionGate (a : Applicability) (coveredForeignOfficial familyMemberResidingWithOfficial employeeOfOfficial reciprocalPrivilegeForRelevantGroup : Prop) : Prop :=
  a.verified ∧ (coveredForeignOfficial ∧ (familyMemberResidingWithOfficial ∨ employeeOfOfficial) ∧ reciprocalPrivilegeForRelevantGroup)

/-- Section 984. Tax exemption for municipality or specified governmental body. -/
def municipalGovernmentBodyExemption (a : Applicability) (municipality municipalOrPublicBodyPerformingGovernmentFunctionInCanada : Prop) : Prop :=
  a.verified ∧ (municipality ∨ municipalOrPublicBodyPerformingGovernmentFunctionInCanada)

/-- Section 985. Public ownership exemption branch’s ownership and entity requirements. -/
def publicOwnershipExemptionPrerequisite (a : Applicability) (corporationCommissionOrAssociation allRelevantOwnershipHeldByQualifyingPublicOwners : Prop) : Prop :=
  a.verified ∧ (corporationCommissionOrAssociation ∧ allRelevantOwnershipHeldByQualifyingPublicOwners)

/-- Section 985.0.0.1. Post-1998 transition governing continued exclusion from section 985 subject to the pre-2002 election and timing facts. -/
def publicOwnershipExemptionTransitionGate (a : Applicability) (taxationYearBeganAfter1998 paragraphADidNotApplyInLastTaxationYearBefore1999 paragraphsCDEWouldApplyInBaselineYear noChangeOfControl timelyWrittenElection timelyRevocationNotice : Prop) : Prop :=
  a.verified ∧ (taxationYearBeganAfter1998 ∧ paragraphADidNotApplyInLastTaxationYearBefore1999 ∧ paragraphsCDEWouldApplyInBaselineYear ∧ noChangeOfControl ∧ timelyWrittenElection ∧ ¬ timelyRevocationNotice)

/-- Section 985.0.0.2. Wholly owned subsidiary amalgamation and predecessor prerequisites. -/
def publicOwnershipAmalgamationPrerequisite (a : Applicability) (statutoryAmalgamation allOtherCorporationsWhollyOwnedSubsidiaries section985ExcludedForPredecessorUnder985_0_0_1 : Prop) : Prop :=
  a.verified ∧ (statutoryAmalgamation ∧ allOtherCorporationsWhollyOwnedSubsidiaries ∧ section985ExcludedForPredecessorUnder985_0_0_1)

/-- Section 985.0.1. Writing and public counterparty requirements for geographic-income exclusion. -/
def outsideBoundaryAgreementGate (a : Applicability) (writtenAgreement qualifyingPublicCounterparty : Prop) : Prop :=
  a.verified ∧ (writtenAgreement ∧ qualifyingPublicCounterparty)

/-- Section 985.0.2. Nonpublic ownership over 10 percent of shareholder votes blocks linked public exemptions. -/
def publicOwnershipExemptionNonpublicVoteBar (a : Applicability) (nonpublicVotingFraction : Rat)  (corporateTaxpayerDuringPeriod : Prop) : Prop :=
  a.verified ∧ (corporateTaxpayerDuringPeriod ∧ 1 / 10 < nonpublicVotingFraction)

/-- Section 985.0.3. Boundary classification by legally recognized territory, subject to statutory powers and alternatives. -/
def governmentalBodyTerritorialBoundary (a : Applicability) (federalLawOrFederallyImplementedAgreement recognizesOrGrantsTerritorialPower : Prop) : Prop :=
  a.verified ∧ (federalLawOrFederallyImplementedAgreement ∧ recognizesOrGrantsTerritorialPower)

/-- Section 985.1. Public policy dialogue and development included in charitable activities where furthering charitable purpose. -/
def charitablePolicyDialoguePurpose (a : Applicability) (publicPolicyDialogueOrDevelopment furthersCharitablePurpose : Prop) : Prop :=
  a.verified ∧ (publicPolicyDialogueOrDevelopment ∧ furthersCharitablePurpose)

/-- Section 985.1.1. Strict majority arm’s-length officials test with verified qualifying counts. -/
def foundationOfficialsArmsLengthMajority (a : Applicability) (qualifyingOfficials totalOfficials : Nat) : Prop :=
  a.verified ∧ (totalOfficials < 2 * qualifyingOfficials)

/-- Section 985.1.2. Complete allocation of resources to qualifying purposes is one prerequisite. -/
def charitableOrganizationResourceDevotionGate (a : Applicability) (allResourcesDevotedToOwnCharitableActivitiesOrQualifyingDisbursements : Prop) : Prop :=
  a.verified ∧ (allResourcesDevotedToOwnCharitableActivitiesOrQualifyingDisbursements)

/-- Section 985.2. Resources used in related business deemed devoted to the organization’s own charitable activities. -/
def relatedBusinessResourceDeeming (a : Applicability) (charitableOrganization usesResourcesInRelatedBusiness : Prop) : Prop :=
  a.verified ∧ (charitableOrganization ∧ usesResourcesInRelatedBusiness)

/-- Section 985.2.0.1. Gift disbursement and absence of deemed association are threshold facts for this rule. -/
def nonassociatedDoneeGiftPrerequisite (a : Applicability) (incomeDisbursementByGiftToQualifiedDonee recipientDeemedAssociatedCharity : Prop) : Prop :=
  a.verified ∧ (incomeDisbursementByGiftToQualifiedDonee ∧ ¬ recipientDeemedAssociatedCharity)

/-- Section 985.2.1. Exclude designated gift from the linked spending and qualified-donee calculations. -/
def designatedGiftExcludedFromSpend (a : Applicability) (designatedGift : Prop) : Prop :=
  a.verified ∧ (designatedGift)

/-- Section 985.2.2. Reduce disbursement quota by Minister’s specified amount after prescribed application. -/
def ministerialDisbursementQuotaReduction (a : Applicability) (quota specifiedAmount reducedQuota : Rat)  (registeredCharity prescribedApplication ministerSpecifiedAmount : Prop) : Prop :=
  a.verified ∧ (registeredCharity ∧ prescribedApplication ∧ ministerSpecifiedAmount ∧ reducedQuota = quota - specifiedAmount)

/-- Section 985.2.3. Deemed failure of exclusive charitable purpose under paragraph d. -/
def politicalSupportDisqualifiesFoundation (a : Applicability) (corporationOrTrust usedAnyResourcesForPartyOrCandidateSupportOrOpposition : Prop) : Prop :=
  a.verified ∧ (corporationOrTrust ∧ usedAnyResourcesForPartyOrCandidateSupportOrOpposition)

/-- Section 985.2.4. Deemed failure of exclusive charitable purpose under paragraph g. -/
def politicalSupportDisqualifiesOrganization (a : Applicability) (organization usedAnyResourcesForPartyOrCandidateSupportOrOpposition : Prop) : Prop :=
  a.verified ∧ (organization ∧ usedAnyResourcesForPartyOrCandidateSupportOrOpposition)

/-- Section 985.2.6. Policy dialogue supporting stated purposes deemed exclusively in furtherance, subject to partisan limits. -/
def policyDialogueDeemedFurtherance (a : Applicability) (organizationCorporationOrTrust publicPolicyDialogueOrDevelopment supportsStatedPurposes prohibitedPoliticalSupport : Prop) : Prop :=
  a.verified ∧ (organizationCorporationOrTrust ∧ publicPolicyDialogueOrDevelopment ∧ supportsStatedPurposes ∧ ¬ prohibitedPoliticalSupport)

/-- Section 985.2.7. Tax-law deemed absence of listed status during the period after qualifying delisting, outside this provision itself. -/
def statutoryDelistingRetroactivity (a : Applicability) (listedAt delistedAt queryDay : Nat)  (verifiedQualifyingDelisting outsideThisSection : Prop) : Prop :=
  a.verified ∧ (verifiedQualifyingDelisting ∧ outsideThisSection ∧ listedAt ≤ queryDay ∧ queryDay ≤ delistedAt)

/-- Section 985.3. Federal written designation deems association from specified date until revocation. -/
def associatedCharitiesDeemedFromDesignation (a : Applicability) (federalWrittenDesignationAfterDecember19_2006 specifiedDateReached designationRevoked : Prop) : Prop :=
  a.verified ∧ (federalWrittenDesignationAfterDecember19_2006 ∧ specifiedDateReached ∧ ¬ designationRevoked)

/-- Section 985.4. Private foundation deemed public from the date specified by Minister until revocation. -/
def publicFoundationDesignationApplies (a : Applicability) (privateFoundation ministerGrantedDesignation specifiedDateReached designationRevoked : Prop) : Prop :=
  a.verified ∧ (privateFoundation ∧ ministerGrantedDesignation ∧ specifiedDateReached ∧ ¬ designationRevoked)

/-- Section 985.4.3. Minister may redesignate by notice sent by registered mail. -/
def charityRedesignationAuthority (a : Applicability) (registeredCharity ministerInitiated prescribedApplication : Prop) : Prop :=
  a.verified ∧ (registeredCharity ∧ (ministerInitiated ∨ prescribedApplication))

/-- Section 985.5. Application, residence and Canadian creation or establishment for discretionary approval. -/
def charityRegistrationGate (a : Applicability) (prescribedApplication residentInCanada createdInCanada establishedInCanada qualifiedCharityCategory : Prop) : Prop :=
  a.verified ∧ (prescribedApplication ∧ residentInCanada ∧ (createdInCanada ∨ establishedInCanada) ∧ qualifiedCharityCategory)

/-- Section 985.5.2. Category deeming begins for taxation years starting after notice, subject to termination events. -/
def redesignatedCategoryTaxYearApplicability (a : Applicability) (noticeDay taxationYearStart : Nat)  (noticeUnder985_4_3 redesignated registrationRevoked deemedRegistrationCeased : Prop) : Prop :=
  a.verified ∧ (noticeUnder985_4_3 ∧ noticeDay < taxationYearStart ∧ ¬ redesignated ∧ ¬ registrationRevoked ∧ ¬ deemedRegistrationCeased)

/-- Section 985.6. Unrelated business is discretionary revocation ground. -/
def charitableOrganizationRevocationForUnrelatedBusiness (a : Applicability) (registeredCharitableOrganization carriesOnUnrelatedBusiness : Prop) : Prop :=
  a.verified ∧ (registeredCharitableOrganization ∧ carriesOnUnrelatedBusiness)

/-- Section 985.7. Verified disbursement below quota is discretionary revocation ground for public foundation. -/
def publicFoundationRevocationForQuotaDeficit (a : Applicability) (qualifyingSpend disbursementQuota : Rat)  (registeredPublicFoundation : Prop) : Prop :=
  a.verified ∧ (registeredPublicFoundation ∧ qualifyingSpend < disbursementQuota)

/-- Section 985.8. Private foundation carrying on business is discretionary revocation ground. -/
def privateFoundationRevocationForBusiness (a : Applicability) (registeredPrivateFoundation carriesOnBusiness : Prop) : Prop :=
  a.verified ∧ (registeredPrivateFoundation ∧ carriesOnBusiness)

/-- Section 985.8.1. Discretionary revocation route for avoidance or undue postponement of charitable expenditure. -/
def charityRevocationForDisbursementDelay (a : Applicability) (registeredCharity enteredTransaction reasonablyPurposeAvoidOrUndulyDelayCharitableSpending : Prop) : Prop :=
  a.verified ∧ (registeredCharity ∧ enteredTransaction ∧ reasonablyPurposeAvoidOrUndulyDelayCharitableSpending)

/-- Section 985.8.5. Registration refusal triggers mandatory notice by registered mail. -/
def charityRefusalNoticeDuty (a : Applicability) (ministerRefusedRegistration : Prop) : Prop :=
  a.verified ∧ (ministerRefusedRegistration)

/-- Section 985.8.5.1. An ineligible representative can trigger discretionary refusal. -/
def ineligibleApplicantRefusalGround (a : Applicability) (applicationMadeByIneligibleIndividualOnBehalf : Prop) : Prop :=
  a.verified ∧ (applicationMadeByIneligibleIndividualOnBehalf)

/-- Section 985.8.6. Annulment grounds lead to deemed absence of registration and notice upon exercise of discretion. -/
def charityAnnulmentGround (a : Applicability) (registeredCharity registrationGrantedInError ceasedToBeCharitySolelyByChangeInLaw : Prop) : Prop :=
  a.verified ∧ (registeredCharity ∧ (registrationGrantedInError ∨ ceasedToBeCharitySolelyByChangeInLaw))

end QuebecLaw.TaxationAct.Provisions4951To5160
