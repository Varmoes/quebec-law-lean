import Std

namespace QuebecLaw.TaxationAct.Provisions1371To1510

/-- I-3, s. 279. Models the gateway to elected replacement-property treatment. -/
def replacementPropertyElectionGate (verifiedApplicableVersion : Prop)
    (section278Applies replacementAcquiredInYear validFederalOrAuthorizedQuebecElection : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section278Applies ∧ replacementAcquiredInYear ∧ validFederalOrAuthorizedQuebecElection)

/-- I-3, s. 279.1. Models replacement of the ordinary denominator and multiplier. -/
def familyImmovableReplacementReserveParameters (verifiedApplicableVersion : Prop)
    (verifiedSections460To462Via459 : Prop) (reserveDenominator multiplier : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedSections460To462Via459 → reserveDenominator = 10 ∧ multiplier = 9)

/-- I-3, s. 280. Models scope of special disposition timing for qualifying proceeds. -/
def replacementTimingForSpecifiedProceeds (verifiedApplicableVersion : Prop)
    (specifiedProceedsUnderSection251 disposingTimeDeemedForPart : Prop) : Prop :=
  verifiedApplicableVersion ∧ (specifiedProceedsUnderSection251 ∧ disposingTimeDeemedForPart)

/-- I-3, s. 280.1. Models coordinated election effect for qualifying former property. -/
def parallelReplacementElectionDeeming (verifiedApplicableVersion : Prop)
    (validReplacementElection equivalentElectionApplies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (validReplacementElection → equivalentElectionApplies)

/-- I-3, s. 280.2. Models incorporation of the specified rules. -/
def replacementPropertyCrossReference (verifiedApplicableVersion : Prop)
    (replacementDetermination adaptedSection96ParagraphsAToDApplied : Prop) : Prop :=
  verifiedApplicableVersion ∧ (replacementDetermination → adaptedSection96ParagraphsAToDApplied)

/-- I-3, s. 280.3. Models property scope for paired land and building rules. -/
def formerBusinessBuildingLandScope (verifiedApplicableVersion : Prop)
    (formerBusinessProperty containedBuildingAndQualifyingLand : Prop) : Prop :=
  verifiedApplicableVersion ∧ (formerBusinessProperty ∧ containedBuildingAndQualifyingLand)

/-- I-3, s. 280.4. Models the statutory cross-reference. -/
def applySection235ToReplacementDeduction (verifiedApplicableVersion : Prop)
    (deductionUnderSection279FirstParagraphA adaptedSection235Applied : Prop) : Prop :=
  verifiedApplicableVersion ∧ (deductionUnderSection279FirstParagraphA → adaptedSection235Applied)

/-- I-3, s. 280.5. Models scope for the adjusted-cost-base reduction definition. -/
def replacementShareDefinitionScope (verifiedApplicableVersion : Prop)
    (individual qualifyingDisposition replacementShare : Prop) : Prop :=
  verifiedApplicableVersion ∧ (individual ∧ qualifyingDisposition ∧ replacementShare)

/-- I-3, s. 280.6. Models gain computation after verified deferral. -/
def reduceQualifyingCapitalGainByPermittedDeferral (verifiedApplicableVersion : Prop)
    (grossGain permittedDeferral recognizedGain : Nat) : Prop :=
  verifiedApplicableVersion ∧ (recognizedGain = grossGain - permittedDeferral)

/-- I-3, s. 280.7. Models threshold scope of the pooling transaction deeming. -/
def poolingTransactionDeemingScope (verifiedApplicableVersion : Prop)
    (transactionByInvestmentArrangement exceptionForPoolingDefinition : Prop) : Prop :=
  verifiedApplicableVersion ∧ (transactionByInvestmentArrangement ∧ ¬ exceptionForPoolingDefinition)

/-- I-3, s. 280.8. Models the acquisition-event gateway. -/
def deathShareContinuityScope (verifiedApplicableVersion : Prop)
    (shareAcquiredByIndividualOnDeath deceasedWasQualifyingRelatedPerson : Prop) : Prop :=
  verifiedApplicableVersion ∧ (shareAcquiredByIndividualOnDeath ∧ deceasedWasQualifyingRelatedPerson)

/-- I-3, s. 280.9. Models threshold for former-spouse transfer treatment. -/
def formerSpouseShareContinuityScope (verifiedApplicableVersion : Prop)
    (acquiredCorporateShareFromFormerSpouse qualifyingTransfer : Prop) : Prop :=
  verifiedApplicableVersion ∧ (acquiredCorporateShareFromFormerSpouse ∧ qualifyingTransfer)

/-- I-3, s. 280.10. Models gateway for qualifying replacement shares. -/
def eligibleSmallBusinessReplacementSharesScope (verifiedApplicableVersion : Prop)
    (receivedEligibleSmallBusinessCorporationShares coveredExchange : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receivedEligibleSmallBusinessCorporationShares ∧ coveredExchange)

/-- I-3, s. 280.11. Models the basic share and transaction scope. -/
def commonShareExchangeContinuityScope (verifiedApplicableVersion : Prop)
    (receivedCommonShares qualifyingCorporationAndTransaction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receivedCommonShares ∧ qualifyingCorporationAndTransaction)

/-- I-3, s. 280.12. Models scope of the rule for affected definitions. -/
def lookThroughCorporatePropertyScope (verifiedApplicableVersion : Prop)
    (propertyHeldByCorporation otherwiseWithinDefinitionScope : Prop) : Prop :=
  verifiedApplicableVersion ∧ (propertyHeldByCorporation ∧ otherwiseWithinDefinitionScope)

/-- I-3, s. 280.13. Models the required Canadian-operation duration for a verified share history. -/
def eligibleCorporationPrimarilyCanadianPeriod (verifiedApplicableVersion : Prop)
    (qualifyingSharePeriodDays daysPrimarilyCanadian : Nat) : Prop :=
  verifiedApplicableVersion ∧ (daysPrimarilyCanadian ≤ qualifyingSharePeriodDays ∧ min qualifyingSharePeriodDays 730 ≤ daysPrimarilyCanadian)

/-- I-3, s. 280.14. Models one express excluded company category. -/
def professionalCorporationNotEligibleBusinessCorporation (verifiedApplicableVersion : Prop)
    (professionalCorporation eligibleSmallBusinessOrEligibleBusinessCorporation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (professionalCorporation → ¬ eligibleSmallBusinessOrEligibleBusinessCorporation)

/-- I-3, s. 280.15. Models exclusion of specified rules from eligibility reading. -/
def smallBusinessShareEligibilityIgnoreSpecifiedRules (verifiedApplicableVersion : Prop)
    (determinesSmallBusinessShareEligibility ignoresVerifiedListedRules : Prop) : Prop :=
  verifiedApplicableVersion ∧ (determinesSmallBusinessShareEligibility → ignoresVerifiedListedRules)

/-- I-3, s. 280.16. Models statutory denial when the full transaction conditions hold. -/
def nilDeferralForVerifiedShareTransaction (verifiedApplicableVersion : Prop)
    (qualifyingStatutoryTransaction : Prop) (permittedDeferral : Nat) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingStatutoryTransaction → permittedDeferral = 0)

/-- I-3, s. 280.17. Models deemed ordering for identical shares. -/
def identicalSharesFirstInFirstOut (verifiedApplicableVersion : Prop)
    (identicalShares earliestAcquiredDeemedFirstDisposed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (identicalShares → earliestAcquiredDeemedFirstDisposed)

/-- I-3, s. 281. Models equal fair-value proceeds and cost for a verified full change of use. -/
def fullUseChangeFairValueDeeming (verifiedApplicableVersion : Prop)
    (fairValue proceeds newCost : Nat) : Prop :=
  verifiedApplicableVersion ∧ (proceeds = fairValue ∧ newCost = fairValue)

/-- I-3, s. 282. Models the non-income-use proportional allocation of cost or proceeds for verified regular mixed use, before rounding. -/
def allocateMixedUsePropertyCostOrProceeds (verifiedApplicableVersion : Prop)
    (costOrProceeds nonIncomeUseUnits totalUseUnits allocatedPart : Nat) : Prop :=
  verifiedApplicableVersion ∧ (0 < totalUseUnits ∧ allocatedPart * totalUseUnits = costOrProceeds * nonIncomeUseUnits)

/-- I-3, s. 283. Models proportional deemed proceeds and matching cost, before rounding. -/
def deemedPartialUseChangeProceeds (verifiedApplicableVersion : Prop)
    (fairValue useChangeUnits totalUseUnits proceeds newCost : Nat) : Prop :=
  verifiedApplicableVersion ∧ (0 < totalUseUnits ∧ proceeds * totalUseUnits = fairValue * useChangeUnits ∧ newCost = proceeds)

/-- I-3, s. 283.1. Models scope of the special reading for nonresidents. -/
def nonresidentChangeOfUseReading (verifiedApplicableVersion : Prop)
    (nonresident section281Through283Applies readsIncomeUseAsSpecified : Prop) : Prop :=
  verifiedApplicableVersion ∧ (nonresident ∧ section281Through283Applies → readsIncomeUseAsSpecified)

/-- I-3, s. 284. Models the effect of the qualifying election. -/
def qualifyingElectionDefersChangeOfUse (verifiedApplicableVersion : Prop)
    (validFederal45Subsection2Election applicableScope statutoryDeferralApplies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (validFederal45Subsection2Election ∧ applicableScope → statutoryDeferralApplies)

/-- I-3, s. 285. Models the four-preceding-year limit subject to the relocation exception. -/
def principalResidenceYearLimit (verifiedApplicableVersion : Prop)
    (onlyOtherwiseEligibleThroughSpecifiedParagraphB section286Exception countedForCurrentYear : Prop) (precedingQualifyingYears : Nat) : Prop :=
  verifiedApplicableVersion ∧ (onlyOtherwiseEligibleThroughSpecifiedParagraphB ∧ ¬ section286Exception ∧ 4 ≤ precedingQualifyingYears → ¬ countedForCurrentYear)

/-- I-3, s. 286. Models the employment relocation entry criterion. -/
def relocationPrincipalResidenceExceptionScope (verifiedApplicableVersion : Prop)
    (notInhabitedBecauseOfQualifyingRelocation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (notInhabitedBecauseOfQualifyingRelocation)

/-- I-3, s. 286.1. Models the change-of-use threshold for the election inquiry. -/
def incomeUseCeasesElectionScope (verifiedApplicableVersion : Prop)
    (propertyCeasesFullOrPartialIncomeUse : Prop) : Prop :=
  verifiedApplicableVersion ∧ (propertyCeasesFullOrPartialIncomeUse)

/-- I-3, s. 287. Models one direct ownership and use branch. -/
def personalUsePropertyPrimaryPersonalUse (verifiedApplicableVersion : Prop)
    (taxpayerOwnedInWholeOrPart primarilyUsedPersonallyByTaxpayer : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxpayerOwnedInWholeOrPart ∧ primarilyUsedPersonallyByTaxpayer)

/-- I-3, s. 287.1. Models acquisition actor scope for the exclusion definition. -/
def personalUseExcludedPropertyScope (verifiedApplicableVersion : Prop)
    (acquiredByTaxpayerOrNonArmLengthPerson qualifyingAcquisition : Prop) : Prop :=
  verifiedApplicableVersion ∧ (acquiredByTaxpayerOrNonArmLengthPerson ∧ qualifyingAcquisition)

/-- I-3, s. 288. Models the default personal-use loss bar and named exceptions. -/
def ordinaryPersonalUseLossBar (verifiedApplicableVersion : Prop)
    (lossOnPersonalUseDisposition preciousPropertyOrSection300Debt allowable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (lossOnPersonalUseDisposition ∧ ¬ preciousPropertyOrSection300Debt → ¬ allowable)

/-- I-3, s. 289. Models the $1,000 ordinary floor on the verified cost base. -/
def ordinaryPersonalUseCostBaseFloor (verifiedApplicableVersion : Prop)
    (ordinaryACB deemedACB : Nat) : Prop :=
  verifiedApplicableVersion ∧ (deemedACB = max 1000 ordinaryACB)

/-- I-3, s. 290. Models the greater-of structure for an eligible partial disposition. -/
def partialPersonalUseCostBaseFloor (verifiedApplicableVersion : Prop)
    (ordinaryPartACB allocatedStatutoryFloor deemedACB : Nat) : Prop :=
  verifiedApplicableVersion ∧ (deemedACB = max ordinaryPartACB allocatedStatutoryFloor)

/-- I-3, s. 291. Models entry fact pattern for the set aggregation rule. -/
def ordinarySetOfPersonalPropertiesScope (verifiedApplicableVersion : Prop)
    (normallyDisposedOfAsSet separateTransactions singleBuyer : Prop) : Prop :=
  verifiedApplicableVersion ∧ (normallyDisposedOfAsSet ∧ separateTransactions ∧ singleBuyer)

/-- I-3, s. 292. Models valuation and causal gateway. -/
def entityPersonalPropertyValueReductionScope (verifiedApplicableVersion : Prop)
    (propertyOfCorporationPartnershipOrTrust lossOfValueReasonablyReducesOrChangesBenefit : Prop) : Prop :=
  verifiedApplicableVersion ∧ (propertyOfCorporationPartnershipOrTrust ∧ lossOfValueReasonablyReducesOrChangesBenefit)

/-- I-3, s. 293. Models disregarded gain and loss on covered rights. -/
def lotteryChanceDispositionGainAndLossNil (verifiedApplicableVersion : Prop)
    (qualifyingLotteryChanceOrPrizeRight : Prop) (gain loss : Nat) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingLotteryChanceOrPrizeRight → gain = 0 ∧ loss = 0)

/-- I-3, s. 294. Models cost base before an ordinary option grant. -/
def ordinaryOptionGrantNilCostBase (verifiedApplicableVersion : Prop)
    (optionGrant excludedOption exerciseRuleApplies : Prop) (adjustedCostBase : Nat) : Prop :=
  verifiedApplicableVersion ∧ (optionGrant ∧ ¬ excludedOption ∧ ¬ exerciseRuleApplies → adjustedCostBase = 0)

/-- I-3, s. 295. Models timing trigger and option class. -/
def corporateOptionExpiryScope (verifiedApplicableVersion : Prop)
    (expires specifiedCorporateOption : Prop) : Prop :=
  verifiedApplicableVersion ∧ (expires ∧ specifiedCorporateOption)

/-- I-3, s. 295.1. Models expiry of a qualifying trust option. -/
def trustOptionExpiryScope (verifiedApplicableVersion : Prop)
    (expires qualifyingTrustOption : Prop) : Prop :=
  verifiedApplicableVersion ∧ (expires ∧ qualifyingTrustOption)

/-- I-3, s. 296. Models single-transaction treatment. -/
def optionExerciseMergedTransaction (verifiedApplicableVersion : Prop)
    (coveredPurchaseOrSaleOption exercised grantAndExerciseTreatedAsOne : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredPurchaseOrSaleOption ∧ exercised → grantAndExerciseTreatedAsOne)

/-- I-3, s. 296.1. Models the addition and deduction in the exercise case. -/
def specifiedOptionPropertyBasisAccounting (verifiedApplicableVersion : Prop)
    (basisBefore previousOptionDeduction requiredAddition basisAfter : Int) : Prop :=
  verifiedApplicableVersion ∧ (basisAfter = basisBefore - previousOptionDeduction + requiredAddition)

/-- I-3, s. 296.2. Models taxpayer and option date in YYYYMMDD form. -/
def legacyOptionExerciseCutoff (verifiedApplicableVersion : Prop)
    (individualNotTrust : Prop) (grantDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (individualNotTrust ∧ grantDate < 19940223)

/-- I-3, s. 297. Models the amended return route. -/
def amendPriorReturnAfterOptionExercise (verifiedApplicableVersion : Prop)
    (grantedPriorTaxYear exercisedInLaterTaxYear amendmentAvailable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (grantedPriorTaxYear ∧ exercisedInLaterTaxYear → amendmentAvailable)

/-- I-3, s. 298. Models event and option categories for the rule. -/
def optionRenewalExtensionScope (verifiedApplicableVersion : Prop)
    (renewedOrExtended coveredOption : Prop) : Prop :=
  verifiedApplicableVersion ∧ (renewedOrExtended ∧ coveredOption)

/-- I-3, s. 298.1. Models the delivery and obligation gateway. -/
def contractualPropertyDeliveryScope (verifiedApplicableVersion : Prop)
    (propertyAcquired obligationSatisfied underCoveredContract : Prop) : Prop :=
  verifiedApplicableVersion ∧ (propertyAcquired ∧ obligationSatisfied ∧ underCoveredContract)

/-- I-3, s. 299. Models ordinary bad debt election result. -/
def badDebtElectionDeemedNil (verifiedApplicableVersion : Prop)
    (establishedEligibleYearEndBadDebt electedOnReturn : Prop) (proceeds reacquisitionCost : Nat) : Prop :=
  verifiedApplicableVersion ∧ (establishedEligibleYearEndBadDebt ∧ electedOnReturn → proceeds = 0 ∧ reacquisitionCost = 0)

/-- I-3, s. 299.1. Models the linked corporate-share trigger. -/
def corporateShareDeemedDispositionScope (verifiedApplicableVersion : Prop)
    (deemedDisposedUnderSection299SecondParagraphC : Prop) : Prop :=
  verifiedApplicableVersion ∧ (deemedDisposedUnderSection299SecondParagraphC)

/-- I-3, s. 300. Models key personal-use debt gateway conditions. -/
def personalUseDebtBadDebtScope (verifiedApplicableVersion : Prop)
    (personalUseDebt owingAtYearEnd armLengthDebtor : Prop) : Prop :=
  verifiedApplicableVersion ∧ (personalUseDebt ∧ owingAtYearEnd ∧ armLengthDebtor)

/-- I-3, s. 301. Models the ordinary non-disposition rule subject to express exceptions. -/
def sameCorporationShareExchangeNonDisposition (verifiedApplicableVersion : Prop)
    (qualifyingOldShareOrConvertibleDebt onlyNewCorporateSharesReceived listedException deemedDisposition : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingOldShareOrConvertibleDebt ∧ onlyNewCorporateSharesReceived ∧ ¬ listedException → ¬ deemedDisposition)

/-- I-3, s. 301.1. Models entry scope of the override. -/
def legacyShareExchangeSpecialScope (verifiedApplicableVersion : Prop)
    (sharesAcquiredForPropertySpecifiedIn301 specialStatutoryCondition : Prop) : Prop :=
  verifiedApplicableVersion ∧ (sharesAcquiredForPropertySpecifiedIn301 ∧ specialStatutoryCondition)

/-- I-3, s. 301.2. Models express competing-rollover exclusions. -/
def excludedExchangeRollovers (verifiedApplicableVersion : Prop)
    (section518Or529Or541Applies sections301Or301point1Apply : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section518Or529Or541Applies → ¬ sections301Or301point1Apply)

/-- I-3, s. 301.3. Models equal principal and adjusted-cost-base continuity. -/
def equalPrincipalConvertibleDebtExchange (verifiedApplicableVersion : Prop)
    (sameDebtor andConvertible : Prop) (oldPrincipal newPrincipal oldACB replacementCost proceeds : Nat) : Prop :=
  verifiedApplicableVersion ∧ (sameDebtor ∧ andConvertible ∧ oldPrincipal = newPrincipal → replacementCost = oldACB ∧ proceeds = oldACB)

/-- I-3, s. 302. Models acquisition date, inclusion and exclusion gateways. -/
def acquiredPropertyAmountIncludedScope (verifiedApplicableVersion : Prop)
    (acquiredAfter1971 notExcludedProperty amountIncludedAsSpecified : Prop) : Prop :=
  verifiedApplicableVersion ∧ (acquiredAfter1971 ∧ notExcludedProperty ∧ amountIncludedAsSpecified)

/-- I-3, s. 304. Models receipt and class gateway. -/
def inKindDividendCostScope (verifiedApplicableVersion : Prop)
    (shareholderReceivedAfter1971 dividendInKindNotStock : Prop) : Prop :=
  verifiedApplicableVersion ∧ (shareholderReceivedAfter1971 ∧ dividendInKindNotStock)

/-- I-3, s. 305. Models shareholder receipt and date conditions. -/
def stockDividendCostScope (verifiedApplicableVersion : Prop)
    (corporateShareholderOrOtherHolder receivedStockDividendAfter1971 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporateShareholderOrOtherHolder ∧ receivedStockDividendAfter1971)

/-- I-3, s. 306.1. Models lesser-of cost in a verified federal transaction. -/
def crossCorporateExchangeShareCostMinimum (verifiedApplicableVersion : Prop)
    (otherwiseCost paidUpCapitalIncrease deemedCost : Nat) : Prop :=
  verifiedApplicableVersion ∧ (deemedCost = min otherwiseCost paidUpCapitalIncrease)

/-- I-3, s. 306.2. Models the corporate residence event for the special cost rule. -/
def incomingResidentCorporateShareCostScope (verifiedApplicableVersion : Prop)
    (shareOfCorporationThatBecomesCanadianResident : Prop) : Prop :=
  verifiedApplicableVersion ∧ (shareOfCorporationThatBecomesCanadianResident)

/-- I-3, s. 307. Models fair market value cost at lottery-prize acquisition. -/
def lotteryPrizePropertyFairValueCost (verifiedApplicableVersion : Prop)
    (propertyAcquiredAsLotteryPrizeAfter1971 : Prop) (fairValue deemedCost : Nat) : Prop :=
  verifiedApplicableVersion ∧ (propertyAcquiredAsLotteryPrizeAfter1971 → deemedCost = fairValue)

/-- I-3, s. 308.0.1. Models the basic transfer class for the distribution definition. -/
def distributionDefinitionTransferScope (verifiedApplicableVersion : Prop)
    (directOrIndirectPropertyTransfer ofDistributingCorporation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (directOrIndirectPropertyTransfer ∧ ofDistributingCorporation)

/-- I-3, s. 308.1. Models the first recipient and receipt gates. -/
def residentDividendRecipientScope (verifiedApplicableVersion : Prop)
    (corporationResidentInCanada receivesCoveredDividend : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporationResidentInCanada ∧ receivesCoveredDividend)

/-- I-3, s. 308.2. Models transaction-level scope of the taxable dividend rule. -/
def dividendTransactionSeriesScope (verifiedApplicableVersion : Prop)
    (receivedTaxableDividend partOfTransactionOrEventOrSeries : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receivedTaxableDividend ∧ partOfTransactionOrEventOrSeries)

/-- I-3, s. 308.2.0.1. Models amount and deduction scope. -/
def stockDividendDeductionScope (verifiedApplicableVersion : Prop)
    (stockDividend assessesAmountAndDeductionForSpecifiedSections : Prop) : Prop :=
  verifiedApplicableVersion ∧ (stockDividend ∧ assessesAmountAndDeductionForSpecifiedSections)

/-- I-3, s. 308.2.0.2. Models split of the verified safe-income portion for section 308.1. -/
def safeIncomeStockDividendPortion (verifiedApplicableVersion : Prop)
    (verifiedQualifyingStockDividend : Prop) (totalStockDividend relevantSafeIncome separateTaxablePortion : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedQualifyingStockDividend → separateTaxablePortion = min totalStockDividend relevantSafeIncome)

/-- I-3, s. 308.2.0.3. Models the adjustment of prepayment fair value by any dividend value excess. -/
def dividendEffectFairValueAdjustment (verifiedApplicableVersion : Prop)
    (shareFairValue dividendFairValue adjustedShareValue : Nat) : Prop :=
  verifiedApplicableVersion ∧ (adjustedShareValue = shareFairValue + (dividendFairValue - shareFairValue))

/-- I-3, s. 308.2.1. Models effect of a verified redemption-related exception. -/
def corporateRedemptionDividendException (verifiedApplicableVersion : Prop)
    (receivedOnRedemptionAcquisitionOrCancellation verifiedExceptionConditions section308point1Applies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receivedOnRedemptionAcquisitionOrCancellation ∧ verifiedExceptionConditions → ¬ section308point1Applies)

/-- I-3, s. 308.2.2. Models one exclusion in the unrelated-person definition. -/
def unrelatedPersonExcludesDividendRecipient (verifiedApplicableVersion : Prop)
    (particularDividendRecipient classifiedUnrelated : Prop) : Prop :=
  verifiedApplicableVersion ∧ (particularDividendRecipient → ¬ classifiedUnrelated)

/-- I-3, s. 308.3. Models consequence of a qualifying reorganization dividend. -/
def reorganizationDividendException (verifiedApplicableVersion : Prop)
    (verifiedQualifyingReorganizationDividend section308point1Applies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedQualifyingReorganizationDividend → ¬ section308point1Applies)

/-- I-3, s. 308.3.1. Models timing and exclusion gateway to one disqualification. -/
def preDistributionDisqualificationScope (verifiedApplicableVersion : Prop)
    (beforeAndInContemplationOfDistribution excludedSpecifiedDistribution : Prop) : Prop :=
  verifiedApplicableVersion ∧ (beforeAndInContemplationOfDistribution ∧ ¬ excludedSpecifiedDistribution)

/-- I-3, s. 308.3.2. Models the scoped relationship determination. -/
def vendorRelationshipDeterminationScope (verifiedApplicableVersion : Prop)
    (vendorRelationshipUnder308point3point1ParagraphB : Prop) : Prop :=
  verifiedApplicableVersion ∧ (vendorRelationshipUnder308point3point1ParagraphB)

/-- I-3, s. 308.3.3. Models reference scope for modified determination. -/
def specifiedShareholderSpecialDeterminationScope (verifiedApplicableVersion : Prop)
    (specifiedShareholderQuestionUnderListedProvisions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (specifiedShareholderQuestionUnderListedProvisions)

/-- I-3, s. 308.3.4. Models definition-scope gateway. -/
def qualifiedPersonSpecifiedShareholderScope (verifiedApplicableVersion : Prop)
    (determinesSpecifiedShareholderForQualifiedPersonDefinition : Prop) : Prop :=
  verifiedApplicableVersion ∧ (determinesSpecifiedShareholderForQualifiedPersonDefinition)

/-- I-3, s. 308.3.5. Models core gateway of the special amalgamation rule. -/
def relatedAmalgamationScope (verifiedApplicableVersion : Prop)
    (amalgamatedAtLeastTwoPreviouslyRelatedCorporations : Prop) : Prop :=
  verifiedApplicableVersion ∧ (amalgamatedAtLeastTwoPreviouslyRelatedCorporations)

/-- I-3, s. 308.3.6. Models deemed listed status for listed statutory purposes. -/
def reorganizationShareDeemedListed (verifiedApplicableVersion : Prop)
    (verifiedQualifyingReorganizationShare deemedListedForEnumeratedSections : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedQualifyingReorganizationShare → deemedListedForEnumeratedSections)

/-- I-3, s. 308.5. Models the purpose-based gateway. -/
def relationshipManufacturingPurposeScope (verifiedApplicableVersion : Prop)
    (reasonableMainPurposeToCauseRelationship : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reasonableMainPurposeToCauseRelationship)

/-- I-3, s. 308.6. Models one scope condition of division-specific interpretation rules. -/
def dividendSeriesInterpretationScope (verifiedApplicableVersion : Prop)
    (coveredDividend receivedAsPartOfSeries : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredDividend ∧ receivedAsPartOfSeries)

/-- I-3, s. 309. Models chapter’s general inclusion principle. -/
def enumeratedAmountsIncludedInIncome (verifiedApplicableVersion : Prop)
    (receivedOrDeemedReceived enumeratedAmount includedInYearIncome : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receivedOrDeemedReceived ∧ enumeratedAmount → includedInYearIncome)

/-- I-3, s. 310. Models one plan class within section 309. -/
def registeredRetirementPlanIncomeScope (verifiedApplicableVersion : Prop)
    (amountForRegisteredRetirementSavingsPlan meetsStatutoryInclusionConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (amountForRegisteredRetirementSavingsPlan ∧ meetsStatutoryInclusionConditions)

/-- I-3, s. 311. Models one retiring allowance inclusion route. -/
def retiringAllowanceIncome (verifiedApplicableVersion : Prop)
    (retiringAllowance excludedEmployeePlanPayment includedInIncome : Prop) : Prop :=
  verifiedApplicableVersion ∧ (retiringAllowance ∧ ¬ excludedEmployeePlanPayment → includedInIncome)

/-- I-3, s. 311.1. Models inclusion for qualifying social assistance absent a prescribed exception. -/
def meansTestedSocialAssistanceInclusion (verifiedApplicableVersion : Prop)
    (socialAssistanceBasedOnSpecifiedTest prescribedException includedInIncome : Prop) : Prop :=
  verifiedApplicableVersion ∧ (socialAssistanceBasedOnSpecifiedTest ∧ ¬ prescribedException → includedInIncome)

/-- I-3, s. 312. Models one covered annuity branch. -/
def ordinaryAnnuityPaymentIncome (verifiedApplicableVersion : Prop)
    (annuityPayment statutoryException includedInIncome : Prop) : Prop :=
  verifiedApplicableVersion ∧ (annuityPayment ∧ ¬ statutoryException → includedInIncome)

/-- I-3, s. 312.3. Models definition of child support component. -/
def childSupportNotSoleRecipientSupport (verifiedApplicableVersion : Prop)
    (supportAmount identifiedSolelyForRecipient childSupportAmount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (supportAmount ∧ ¬ identifiedSolelyForRecipient → childSupportAmount)

/-- I-3, s. 312.4. Models statutory component A−(B+C). -/
def supportIncomeComponent (verifiedApplicableVersion : Prop)
    (verifiedA verifiedB verifiedC includedComponent : Nat) : Prop :=
  verifiedApplicableVersion ∧ (includedComponent = verifiedA - (verifiedB + verifiedC))

/-- I-3, s. 312.5. Models inclusion of covered reimbursements. -/
def courtOrderedReimbursementIncome (verifiedApplicableVersion : Prop)
    (receivedUnderCompetentTribunalOrder reimbursementOfQualifyingDeduction includedInIncome : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receivedUnderCompetentTribunalOrder ∧ reimbursementOfQualifyingDeduction → includedInIncome)

/-- I-3, s. 313. Models the scope of the section 312.4 interpretive rule. -/
def recipientSupportDirectionsScope (verifiedApplicableVersion : Prop)
    (orderAgreementOrVariation providesPaymentForTaxpayerOrCoveredChild : Prop) : Prop :=
  verifiedApplicableVersion ∧ (orderAgreementOrVariation ∧ providesPaymentForTaxpayerOrCoveredChild)

/-- I-3, s. 313.0.0.1. Models treatment of qualifying ministerial support payments. -/
def ministerSupportAdvanceDeemedReceivable (verifiedApplicableVersion : Prop)
    (coveredOrder paidByMinisterNotFromDebtorCollections deemedReceivableUnderOrder : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredOrder ∧ paidByMinisterNotFromDebtorCollections → deemedReceivableUnderOrder)

/-- I-3, s. 313.0.1. Models scope for treating qualifying payments as support. -/
def substituteExpenseSupportScope (verifiedApplicableVersion : Prop)
    (payableInYear notOtherwiseSupportAmount meetsVerifiedExpenseRequirements : Prop) : Prop :=
  verifiedApplicableVersion ∧ (payableInYear ∧ notOtherwiseSupportAmount ∧ meetsVerifiedExpenseRequirements)

/-- I-3, s. 313.0.2. Models the specific exclusion in computing eligible expense. -/
def domesticEstablishmentExpenseExclusion (verifiedApplicableVersion : Prop)
    (coveredSelfContainedEstablishmentExpenditure includedAsExpense : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredSelfContainedEstablishmentExpenditure → ¬ includedAsExpense)

/-- I-3, s. 313.0.3. Models excess over statutory reduction. -/
def domesticEstablishmentAmountExcess (verifiedApplicableVersion : Prop)
    (verifiedAggregate verifiedReduction amount : Nat) : Prop :=
  verifiedApplicableVersion ∧ (amount = verifiedAggregate - verifiedReduction)

/-- I-3, s. 313.0.5. Models entry gates to payment deeming. -/
def priorPaymentUnderLaterAgreementScope (verifiedApplicableVersion : Prop)
    (writtenAgreementOrCourtOrder qualifyingPriorReceipt : Prop) : Prop :=
  verifiedApplicableVersion ∧ (writtenAgreementOrCourtOrder ∧ qualifyingPriorReceipt)

/-- I-3, s. 313.1. Models receipt of covered home insulation or conversion grants. -/
def prescribedHomeGrantIncome (verifiedApplicableVersion : Prop)
    (receivedInYear grantUnderPrescribedHomeProgram includedInIncome : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receivedInYear ∧ grantUnderPrescribedHomeProgram → includedInIncome)

/-- I-3, s. 313.4. Models one rule for benefits received under another person’s arrangement. -/
def thirdPersonSalaryDeferralBenefitIncome (verifiedApplicableVersion : Prop)
    (receivedBenefitInYear outOfSalaryDeferralForAnother statutoryException includedInIncome : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receivedBenefitInYear ∧ outOfSalaryDeferralForAnother ∧ ¬ statutoryException → includedInIncome)

/-- I-3, s. 313.5. Models linkage to specified inclusion provisions. -/
def retirementCompensationInclusion (verifiedApplicableVersion : Prop)
    (qualifyingRetirementCompensationAmount includedUnderSections890point9Or890point10 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingRetirementCompensationAmount → includedUnderSections890point9Or890point10)

/-- I-3, s. 313.6. Models event and benefit gateway. -/
def trainingBenefitIncomeScope (verifiedApplicableVersion : Prop)
    (benefitReceivedOrEnjoyedInYear qualifyingWorkshopSeminarTrainingOrSimilarProgramme : Prop) : Prop :=
  verifiedApplicableVersion ∧ (benefitReceivedOrEnjoyedInYear ∧ qualifyingWorkshopSeminarTrainingOrSimilarProgramme)

/-- I-3, s. 313.7. Models non-bankruptcy and deduction gates. -/
def nonbankruptIndividualRecaptureScope (verifiedApplicableVersion : Prop)
    (individualNotBankruptInYear priorSpecifiedDeduction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (individualNotBankruptInYear ∧ priorSpecifiedDeduction)

/-- I-3, s. 313.8. Models non-bankruptcy and deduction gates for taxpayer recapture. -/
def nonbankruptTaxpayerRecaptureScope (verifiedApplicableVersion : Prop)
    (taxpayerNotBankruptInYear priorSpecifiedDeduction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxpayerNotBankruptInYear ∧ priorSpecifiedDeduction)

/-- I-3, s. 313.9. Models scope of amounts received on dispositions. -/
def qualifyingPropertyDispositionReceipts (verifiedApplicableVersion : Prop)
    (considerationReceivedInYear dispositionOfNonexcludedProperty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (considerationReceivedInYear ∧ dispositionOfNonexcludedProperty)

/-- I-3, s. 313.10. Models the ordinary positive difference for an eligible individual. -/
def ordinaryInvestmentExpenseExcess (verifiedApplicableVersion : Prop)
    (investmentExpense investmentIncome included : Nat) : Prop :=
  verifiedApplicableVersion ∧ (included = investmentExpense - investmentIncome)

/-- I-3, s. 313.11. Models transferee’s split-retirement inclusion. -/
def splitRetirementIncomeInclusion (verifiedApplicableVersion : Prop)
    (qualifiedTransferee hasQualifyingSplitRetirementAmount includedInIncome : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifiedTransferee ∧ hasQualifyingSplitRetirementAmount → includedInIncome)

/-- I-3, s. 313.12. Models receipt and federal inclusion gateway. -/
def requiredFederalPaymentIncome (verifiedApplicableVersion : Prop)
    (receivedDuringYear requiredFederalInclusion underSpecifiedProvision : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receivedDuringYear ∧ requiredFederalInclusion ∧ underSpecifiedProvision)

/-- I-3, s. 313.13. Models the referenced inclusion subject to exclusion. -/
def specifiedTitleIncomeInclusion (verifiedApplicableVersion : Prop)
    (titleVIpoint0point2Includes exclusionApplies includedInIncome : Prop) : Prop :=
  verifiedApplicableVersion ∧ (titleVIpoint0point2Includes ∧ ¬ exclusionApplies → includedInIncome)

/-- I-3, s. 313.14. Models receipts under a covered information contract. -/
def taxInformationContractIncome (verifiedApplicableVersion : Prop)
    (receivedUnderQualifyingTaxInformationContract includedInIncome : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receivedUnderQualifyingTaxInformationContract → includedInIncome)

/-- I-3, s. 313.15. Models the express inclusion cross-reference. -/
def specifiedNewTitleIncomeInclusion (verifiedApplicableVersion : Prop)
    (requiredInclusionUnderTitleVIpoint0point3 includedInIncome : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requiredInclusionUnderTitleVIpoint0point3 → includedInIncome)

/-- I-3, s. 314. Models the directed-payment gateway. -/
def directedThirdPartyTransferIncomeScope (verifiedApplicableVersion : Prop)
    (paymentOrTransferToOther madeAtTaxpayerDirectionOrConsent qualifyingBenefit : Prop) : Prop :=
  verifiedApplicableVersion ∧ (paymentOrTransferToOther ∧ madeAtTaxpayerDirectionOrConsent ∧ qualifyingBenefit)

end QuebecLaw.TaxationAct.Provisions1371To1510
