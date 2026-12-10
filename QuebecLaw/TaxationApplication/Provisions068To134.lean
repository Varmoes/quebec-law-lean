namespace QuebecLaw.TaxationApplication.Provisions068To134

/-- Verify the applicable pension plan, statutory edition, regulations and savings independently. -/
def inApplicableEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- I-4, s. 56. Greater of acquisition FMV and otherwise determined actual cost for qualifying shares. -/
def pre1972AgreementShareCost (acquisitionValue otherwiseActualCost : Nat) : Nat :=
  max acquisitionValue otherwiseActualCost

/-- I-4, s. 57. Receipt-date FMV for qualifying in-kind non-stock dividend and listed plan property. -/
def qualifyingPropertyDividendOrPlanCost (receiptFairMarketValue : Nat) : Nat :=
  receiptFairMarketValue

/-- I-4, s. 58. Post-1971 trigger for referenced disposition regime. -/
def post1971DispositionTransition (dispositionOrDeemingEventDate : Nat) : Prop :=
  19720101 ≤ dispositionOrDeemingEventDate

/-- I-4, s. 59. Principal cap at valuation-day FMV for debt outstanding January 1, 1972. -/
def outstandingDebtDeemedPrincipal (otherwisePrincipal valuationDayValue : Nat) : Nat :=
  min otherwisePrincipal valuationDayValue

/-- I-4, s. 61. Applies section 69 with December 31 substituted for June 18 in qualifying child transfers. -/
def continuousLandTransferToChild (qualifiesUnder444Or459 ownedContinuouslySinceDec31_1971 : Prop) : Prop :=
  qualifiesUnder444Or459 ∧ ownedContinuouslySinceDec31_1971

/-- I-4, s. 62. Threshold for deemed asset value at principal in foreign-affiliate share valuation. -/
def affiliateAssetDeemedFairMarketValue (eligibleElection qualifyingLaterAffiliateTransfer : Prop) : Prop :=
  eligibleElection ∧ qualifyingLaterAffiliateTransfer

/-- I-4, s. 63. Qualifying election deems income use to begin January 1, 1972. -/
def principalResidenceTransitionElection (ownedAtEnd1971 otherwiseCouldBeResidence incomeUseBeganPre1972 : Prop) (electionYear : Nat) : Prop :=
  ownedAtEnd1971 ∧ otherwiseCouldBeResidence ∧ incomeUseBeganPre1972 ∧ (electionYear = 1974 ∨ electionYear = 1975)

/-- I-4, s. 64. Section 63 election deems section 284 election in 1972 return. -/
def deemed1972ResidenceElection (electedUnder63 : Prop) : Prop :=
  electedUnder63

/-- I-4, s. 65. Denies section 130(a) deductions while election remains in force from 1974. -/
def capitalAllowanceUnavailable (electionInForce : Prop) (taxYear : Nat) : Prop :=
  electionInForce ∧ 1974 ≤ taxYear

/-- I-4, s. 66. Thirty-day replacement or redemption ownership deeming. -/
def repurchaseContinuationGate (ownedOnJune18 disposedAfterJune18Before1972 sameOrAlmostSimilar : Prop) (days : Nat) : Prop :=
  ownedOnJune18 ∧ disposedAfterJune18Before1972 ∧ sameOrAlmostSimilar ∧ days ≤ 30

/-- I-4, s. 67. Division covers nondepreciable capital property other than partnership interests. -/
def ordinaryCapitalPropertyScope (capitalProperty depreciable partnershipInterest : Prop) : Prop :=
  capitalProperty ∧ ¬ depreciable ∧ ¬ partnershipInterest

/-- I-4, s. 68. Middle of three amounts, including equal-amount rule. -/
def continuousCapitalPropertyMedianCost (actualOrAmortized valuationDay adjustedProceeds : Int) : Int :=
  max (min actualOrAmortized valuationDay) (min (max actualOrAmortized valuationDay) adjustedProceeds)

/-- I-4, s. 69. Non-arm’s-length succession gate for ownership and cost continuity. -/
def nonArmLengthSuccessionGate (qualifyingProperty originalHeldJune18 coveredNonArmLengthTransfer originalOwnerElected72 : Prop) : Prop :=
  qualifyingProperty ∧ originalHeldJune18 ∧ coveredNonArmLengthTransfer ∧ ¬ originalOwnerElected72

/-- I-4, s. 70. Net of section 70(a)–(c.1) less (d)–(e), using prequalified amounts. -/
def successionCostAdjustment (gain includedInBase section559Excess exemptGainOffset loss deductedFromBase : Int) : Int :=
  gain + includedInBase + section559Excess + exemptGainOffset - loss - deductedFromBase

/-- I-4, s. 71. Deemed non-arm’s-length disposition for section 69 after May 6, 1974. -/
def electedDisposalDeemedNonArmLength (disposalDate : Nat) (electedUnder518Or529 : Prop) : Prop :=
  19740506 < disposalDate ∧ electedUnder518Or529

/-- I-4, s. 72. Valuation-day FMV election for qualifying individual capital property. -/
def valuationDayElectionGate (individual heldDec31_1971 section69Applies excludedProperty prescribedFormAndTimely : Prop) : Prop :=
  individual ∧ heldDec31_1971 ∧ ¬ section69Applies ∧ ¬ excludedProperty ∧ prescribedFormAndTimely

/-- I-4, s. 73. Exact average cost or FMV for identical non-obligation properties. -/
def identicalNonObligationAllocation (allocated groupAggregate count : Nat) : Prop :=
  0 < count ∧ allocated * count = groupAggregate

/-- I-4, s. 74. Life insurer property remains identical for section 73 only if section 836 conditions are met. -/
def lifeInsurerIdentityException (otherwiseIdentical section836ConditionsMet : Prop) : Prop :=
  otherwiseIdentical ∧ section836ConditionsMet

/-- I-4, s. 75. Optional deeming for qualifying post-1971 affiliate stock dividend. -/
def affiliateDividendNonArmLengthOption (residentCorporation dividendAfter1971 identicalShare heldDuringRelevantPeriod opted : Prop) : Prop :=
  residentCorporation ∧ dividendAfter1971 ∧ identicalShare ∧ heldDuringRelevantPeriod ∧ opted

/-- I-4, s. 75.1. Optional end-1971 ownership deeming for qualifying arm’s-length affiliate stock dividend. -/
def affiliateDividendArmLengthOption (residentCorporation dividendAfter1971 identicalShare acquiredAtArmLengthAfterJune18 ownedEnd1971 opted : Prop) : Prop :=
  residentCorporation ∧ dividendAfter1971 ∧ identicalShare ∧ acquiredAtArmLengthAfterJune18 ∧ ownedEnd1971 ∧ opted

/-- I-4, s. 75.2. First paragraph of section 549 applies for sections 75 and 75.1 after statutory amalgamation. -/
def stockDividendAmalgamationRule (amalgamationUnder544 : Prop) : Prop :=
  amalgamationUnder544

/-- I-4, s. 76. Middle of the three statutory inputs, including ties. -/
def partnershipInterestMedianCost (actual section77Amount adjustedMarketValue : Int) : Int :=
  continuousCapitalPropertyMedianCost actual section77Amount adjustedMarketValue

/-- I-4, s. 77. Net partnership amount used for section 76(b). -/
def partnershipInterestEquityAmount (taxEquityShare eligibleCapitalContribution post1971InterestIncrease section78Aggregate : Int) : Int :=
  taxEquityShare + eligibleCapitalContribution + post1971InterestIncrease - section78Aggregate

/-- I-4, s. 78. Timing of amounts received under section 78(a). -/
def partnershipPre1972ReceiptsScope (receivedBefore1972 afterFirstPeriodBeginning : Prop) : Prop :=
  receivedBefore1972 ∧ afterFirstPeriodBeginning

/-- I-4, s. 79. Deems ownership position from start of relevant period for enumerated subparagraphs. -/
def acquiredInterestRetroactivePosition (acquiredFromAnother before1972 afterRelevantFirstPeriodStart : Prop) : Prop :=
  acquiredFromAnother ∧ before1972 ∧ afterRelevantFirstPeriodStart

/-- I-4, s. 80. Lesser of the two statutory excesses used for a deemed section 257 deduction. -/
def partnershipAdjustedBaseExtraDeduction (firstExcess secondExcess : Nat) : Nat :=
  min firstExcess secondExcess

/-- I-4, s. 81. Threshold for modified reading of I-3 sections 255 and 257. -/
def partnershipIncorporealAdjustmentGate (memberAtEnd1971 continuousMembership throughPost1971Date : Prop) : Prop :=
  memberAtEnd1971 ∧ continuousMembership ∧ throughPost1971Date

/-- I-4, s. 82. Statutory actual-cost composition before section 76. -/
def transitionalPartnershipActualCost (ordinaryCost priorIncomeAndProfit eligibleCapital professionalReceivables section83Aggregate : Int) : Int :=
  ordinaryCost + priorIncomeAndProfit + eligibleCapital + professionalReceivables - section83Aggregate

/-- I-4, s. 83. Includes allocated actual cost of part-interest disposition in section 83 aggregate. -/
def partnershipDispositionCostDeduction (partInterestDisposed verifiedAllocatedActualCost : Prop) : Prop :=
  partInterestDisposed ∧ verifiedAllocatedActualCost

/-- I-4, s. 84. Asset aggregate net of section 85 amounts for partnership fiscal equity. -/
def partnershipFiscalEquity (statutoryAssetAggregate section85LiabilityAggregate : Int) : Int :=
  statutoryAssetAggregate - section85LiabilityAggregate

/-- I-4, s. 85. Debt and obligation aggregate net of deductible portions. -/
def partnershipFiscalEquityLiabilities (outstandingDebtsAndObligations hypotheticalDeductiblePart : Nat) : Nat :=
  outstandingDebtsAndObligations - hypotheticalDeductiblePart

/-- I-4, s. 86. Continuity gate for qualifying property converted on amalgamation. -/
def amalgamatedPropertyContinues (eligibleAmalgamationAfterMay6_1974 continuousOldOwnership qualifyingNewPropertySoleConsideration : Prop) : Prop :=
  eligibleAmalgamationAfterMay6_1974 ∧ continuousOldOwnership ∧ qualifyingNewPropertySoleConsideration

/-- I-4, s. 87. Extends section 86 rules to listed exchanges or reorganizations. -/
def reorganizationContinuityImport (coveredExchangeOrReorganization eligibleNewPropertyReceivedForOld : Prop) : Prop :=
  coveredExchangeOrReorganization ∧ eligibleNewPropertyReceivedForOld

/-- I-4, s. 88. Additional section 86 share conditions and predecessor exclusion. -/
def amalgamationShareRestriction (taxpayerIsPredecessor singleNewShareClass costUnder553_1c : Prop) : Prop :=
  ¬ taxpayerIsPredecessor ∧ singleNewShareClass ∧ ¬ costUnder553_1c

/-- I-4, s. 88.1. Deemed continuous ownership for subsequent qualifying replacement. -/
def successiveReplacementContinuity (priorAcquisitionUnder69_86Or87 laterWouldQualifyButForOwnership : Prop) : Prop :=
  priorAcquisitionUnder69_86Or87 ∧ laterWouldQualifyButForOwnership

/-- I-4, s. 88.2. Denies deemed end-1971 ownership for qualifying later basis computations. -/
def excludedHistoricalOwnership (section726_9_2Applies : Prop) (valuationDate : Nat) : Prop :=
  section726_9_2Applies ∧ 19940222 < valuationDate

/-- I-4, s. 88.3. Chapter applies to enumerated resource activities. -/
def resourceChapterScope (listedResourceActivity : Prop) : Prop :=
  listedResourceActivity

/-- I-4, s. 88.4. Deduction gate for pre-1972 Canadian exploration or development expenses. -/
def legacyResourceExpenseDeduction (priorCanadianExpense eligibleUnder88_5 coveredActivity federalDeductionAvailable : Prop) : Prop :=
  priorCanadianExpense ∧ eligibleUnder88_5 ∧ coveredActivity ∧ federalDeductionAvailable

/-- I-4, s. 88.5. Identifies qualifying legal expense categories. -/
def legacyResourceExpenseCategory (coveredDrillingExploration coveredMineralProspectingOrDevelopment : Prop) : Prop :=
  coveredDrillingExploration ∨ coveredMineralProspectingOrDevelopment

/-- I-4, s. 88.6. Ordinary corporate income inclusion gate for historic licence dispositions. -/
def resourceRightCorporateInclusionGate (coveredCorporateBusiness eligibleRight acquiredByLegacyOrInheritance earlyDispositionException : Prop) (dispositionDate : Nat) : Prop :=
  coveredCorporateBusiness ∧ eligibleRight ∧ ¬ acquiredByLegacyOrInheritance ∧ ¬ earlyDispositionException ∧ 19620410 < dispositionDate ∧ dispositionDate < 19681023

/-- I-4, s. 88.7. Historic acquisition and disposition windows for income inclusion. -/
def resourceRightIndividualOrCorporateInclusion (eligibleTaxpayerAndRight acquiredByLegacyOrInheritance : Prop) (acquisitionDate dispositionDate : Nat) : Prop :=
  eligibleTaxpayerAndRight ∧ ¬ acquiredByLegacyOrInheritance ∧ 19620410 < acquisitionDate ∧ acquisitionDate < 19720101 ∧ dispositionDate < 19681023

/-- I-4, s. 88.8. Sections 88.6–88.7 require acquisition without disallowed additional rights in the land. -/
def resourceRightAgreementLimitation (qualifyingRight otherLandRightOutsideExceptions : Prop) : Prop :=
  qualifyingRight ∧ ¬ otherLandRightOutsideExceptions

/-- I-4, s. 88.9. Deems qualifying land or production interest proceeds to be right proceeds. -/
def resourceRightProceedsDeeming (dispositionByCoveredVendor qualifyingAgreement listedLandOrInterestDisposition : Prop) : Prop :=
  dispositionByCoveredVendor ∧ qualifyingAgreement ∧ listedLandOrInterestDisposition

/-- I-4, s. 88.10. Excludes qualifying equity-linked expenses from specified exploration activities. -/
def equityConsiderationExpenseExcluded (coveredResourceExpense agreementExchangesExpensesForQualifyingEquityRights : Prop) : Prop :=
  coveredResourceExpense ∧ agreementExchangesExpensesForQualifyingEquityRights

/-- I-4, s. 88.11. Special reading of Taxation Act section 420 for pre-1972 outlays. -/
def historicExpenditureReadingGate (outlayDate : Nat) : Prop :=
  outlayDate < 19720101

/-- I-4, s. 89. Pre-1972 acquisitions require historical deemed-payable test for section 422(b). -/
def pre1972FmvAcquisitionPresumptionGate (legacyLawsWouldDeemPaidOrPayable : Prop) : Prop :=
  legacyLawsWouldDeemPaidOrPayable

/-- I-4, s. 89.1. Nine percent tax on qualifying elected RRSP refund. -/
def legacyRrspRefundTaxRatio (tax refund : Nat) : Prop :=
  100 * tax = 9 * refund

/-- I-4, s. 89.2. Caps amount receiving former section 44 treatment at hypothetical withdrawal amount. -/
def retirementElectionAmountCap (actualPayment hypotheticalJanuary1972Withdrawal : Nat) : Nat :=
  min actualPayment hypotheticalJanuary1972Withdrawal

/-- I-4, s. 90. Foreign affiliate status deemed to arise on January 1, 1972 if it existed on that day. -/
def foreignAffiliateDeemedAcquisitionDate : Nat :=
  19720101

/-- I-4, s. 92. Preserves deemed foreign affiliate status from eligible earlier election. -/
def historicForeignAffiliateElectionGate (priorStatusUnderFormer442d : Prop) (statusDate : Nat) : Prop :=
  priorStatusUnderFormer442d ∧ statusDate < 19740507

/-- I-4, s. 93. Section 688 exclusion for qualifying earlier trust distribution. -/
def earlierTrustDistributionExcluded (distributesBeforeStart1972TaxationYear : Prop) : Prop :=
  distributesBeforeStart1972TaxationYear

/-- I-4, s. 93.1. Imports federal capital dividend account amount after corporation’s 1972 year. -/
def personalCorporationCapitalDividendAccount (federalComputedAccount : Nat) : Nat :=
  federalComputedAccount

/-- I-4, s. 94. Credit union income-computation starting year. -/
def creditUnionIncomeChapterScope (savingsAndCreditUnion : Prop) (taxYear : Nat) : Prop :=
  savingsAndCreditUnion ∧ 1972 ≤ taxYear

/-- I-4, s. 95. Actual cost adjusted upward for discount or downward for premium. -/
def creditUnionCoveredInvestmentValue (originalCost signedReasonableAmortization : Int) : Int :=
  originalCost + signedReasonableAmortization

/-- I-4, s. 96. Outstanding amount determines qualifying debt value. -/
def creditUnionDebtValue (outstandingBalance : Nat) : Nat :=
  outstandingBalance

/-- I-4, s. 97. Deemed adjusted opening capital cost for qualifying pre-1972 property. -/
def creditUnionOpeningDepreciableCost (depreciableCost presumedDepreciation : Nat) : Nat :=
  depreciableCost - presumedDepreciation

/-- I-4, s. 98. Exact depreciation for qualifying property with rates in half-basis-point units. -/
def creditUnionDepreciationRatio (depreciation depreciableCost fullYears rateInHalfBasisPoints : Nat) : Prop :=
  20000 * depreciation = depreciableCost * fullYears * rateInHalfBasisPoints

/-- I-4, s. 99. Exact lease depreciation proportion by elapsed months. -/
def creditUnionLeaseDepreciationRatio (depreciation capitalCost monthsElapsed totalLeaseMonths : Nat) : Prop :=
  0 < totalLeaseMonths ∧ depreciation * totalLeaseMonths = capitalCost * monthsElapsed

/-- I-4, s. 100. Uses actual cost or section 99 deemed acquisition amount. -/
def creditUnionDepreciableCost (deemedUnder99 : Bool) (actualCost deemedCost : Nat) : Nat :=
  if deemedUnder99 then deemedCost else actualCost

/-- I-4, s. 101. Sums class capital costs before credit union’s 1972 year opening. -/
def creditUnionOpeningUndepreciatedCost (classCapitalCosts : List Nat) : Nat :=
  classCapitalCosts.sum

/-- I-4, s. 102. Sections 97–99 excluded for capital gain cost on qualifying disposition. -/
def creditUnionCapitalGainOldCost (acquiredInTaxYearEndingBefore1972 : Prop) : Prop :=
  acquiredInTaxYearEndingBefore1972

/-- I-4, s. 104. Regulations may apply before publication if provided and no earlier than 1972 tax year. -/
def retroactiveRegulationGate (expressRetroactiveProvision : Prop) (taxYear : Nat) : Prop :=
  expressRetroactiveProvision ∧ 1972 ≤ taxYear

/-- I-4, s. 105. Names statutory administering minister. -/
def statutoryApplicationMinister : String :=
  "Minister of Revenue"

/-- I-4, s. 98. Rates in half-basis-point units preserve exact halving of prescribed rates. -/
inductive LegacyDepreciationClass where
  | building
  | motorVehicle
  | other (prescribedRateBasisPoints : Nat)

def legacyDepreciationRate : LegacyDepreciationClass → Nat
  | .building => 500
  | .motorVehicle => 3000
  | .other prescribedRateBasisPoints => prescribedRateBasisPoints

/-- I-4, s. 98. Qualifying improvement or addition is treated as a separate building. -/
def separatelyDepreciatedBuildingImprovement (capitalCostDollars : Nat) : Prop :=
  10000 < capitalCostDollars

end QuebecLaw.TaxationApplication.Provisions068To134
