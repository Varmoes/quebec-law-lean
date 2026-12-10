import Std

namespace QuebecLaw.TaxationAct.Provisions2091To2240

/-- Applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  verifiedTemporalAndPlanScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.verifiedTemporalAndPlanScope

/-- Section 487.0.2.1. Eligibility gate based on designated farming region and closing stock no more than 85% of opening stock. -/
def breedingBeeStockReductionGate (a : Applicability) (openingStock closingStock : Nat)  (farmingInDesignatedAdverseRegion : Prop) : Prop :=
  a.verified ∧ (farmingInDesignatedAdverseRegion ∧ 100 * closingStock ≤ 85 * openingStock)

/-- Section 487.0.3. Later income inclusion is limited by verified statutory amount and prior deduction balance. -/
def laterFarmingIncomeInclusion (a : Applicability) (deductedBalance statutoryLimit currentInclusion : Nat)  (laterTaxationYear : Prop) : Prop :=
  a.verified ∧ (laterTaxationYear ∧ currentInclusion ≤ deductedBalance ∧ currentInclusion ≤ statutoryLimit)

/-- Section 487.0.4. Disapply farming deferral on death or at year-end nonresidence without Canadian fixed place of business. -/
def excludeFarmingDeferral (a : Applicability) (farmingBusiness diedInYear residentInCanadaAtEnd carriesOnBusinessThroughCanadianFixedPlace : Prop) : Prop :=
  a.verified ∧ (farmingBusiness ∧ (diedInYear ∨ (¬ residentInCanadaAtEnd ∧ ¬ carriesOnBusinessThroughCanadianFixedPlace)))

/-- Section 487.0.5. Use verified consistent units in stock comparison. -/
def sameBeeMeasurementUnit (a : Applicability) (openingAndClosingStock measuredInSamePrescribedUnit : Prop) : Prop :=
  a.verified ∧ (openingAndClosingStock ∧ measuredInSamePrescribedUnit)

/-- Section 487.1. Deemed benefit for qualifying employment or personal services debt. -/
def employeeLoanBenefitScope (a : Applicability) (individualOrPersonalServicesCorporation debtConnectedToOfficeEmploymentOrServices meetsLoanBenefitConditions : Prop) : Prop :=
  a.verified ∧ (individualOrPersonalServicesCorporation ∧ debtConnectedToOfficeEmploymentOrServices ∧ meetsLoanBenefitConditions)

/-- Section 487.2. Employee loan benefit equals prescribed and covered payor interest less applicable offsets. -/
def employeeLoanBenefitAmount (a : Applicability) (prescribedAndPayorInterest verifiedOffsets benefit : Nat) : Prop :=
  a.verified ∧ (benefit = prescribedAndPayorInterest - verifiedOffsets)

/-- Section 487.2.1. Selected amount offsets for interest paid by thirty-day deadline. -/
def employeeLoanInterestOffset (a : Applicability) (interestForTaxYear paidNoLaterThanThirtyDaysAfterYearEnd : Prop) : Prop :=
  a.verified ∧ (interestForTaxYear ∧ paidNoLaterThanThirtyDaysAfterYearEnd)

/-- Section 487.3. Deemed loan benefit for qualifying shareholder debt and debtor class. -/
def shareholderLoanBenefitScope (a : Applicability) (eligibleDebtor debtDueToShareholding meetsLoanBenefitConditions : Prop) : Prop :=
  a.verified ∧ (eligibleDebtor ∧ debtDueToShareholding ∧ meetsLoanBenefitConditions)

/-- Section 487.4. Prescribed interest less eligible paid and deemed interest. -/
def shareholderLoanBenefitAmount (a : Applicability) (prescribedInterest verifiedOffsets benefit : Nat) : Prop :=
  a.verified ∧ (benefit = prescribedInterest - verifiedOffsets)

/-- Section 487.4.1. Specified interest amount under loan-benefit rules depends on the statutory debt and interest computation. -/
def specifiedInterestAmountScope (a : Applicability) (debtCoveredByBenefitRules verifiedStatutoryInterest : Prop) : Prop :=
  a.verified ∧ (debtCoveredByBenefitRules ∧ verifiedStatutoryInterest)

/-- Section 487.5. Exclude already included debt and other qualifying statutory debt portions. -/
def loanBenefitExclusions (a : Applicability) (debtIncludedInIncome qualifyingStatutoryException : Prop) : Prop :=
  a.verified ∧ (debtIncludedInIncome ∨ qualifyingStatutoryException)

/-- Section 487.5.1. Special home purchase loan rate treatment. -/
def homePurchaseLoanInterestScope (a : Applicability) (homePurchaseLoan computesBenefitUnder4871 verifiedSpecialPrescribedRate : Prop) : Prop :=
  a.verified ∧ (homePurchaseLoan ∧ computesBenefitUnder4871 ∧ verifiedSpecialPrescribedRate)

/-- Section 487.5.2. Special timing rule for non-prescribed home purchase debt. -/
def homePurchaseLoanRenewalScope (a : Applicability) (homePurchaseLoan nonPrescribedDebt coveredTimeEvent : Prop) : Prop :=
  a.verified ∧ (homePurchaseLoan ∧ nonPrescribedDebt ∧ coveredTimeEvent)

/-- Section 487.5.3. Qualifying debt portion funds acquisition or refinancing of eligible home. -/
def homePurchaseLoanDefinition (a : Applicability) (eligibleDebtConnectedToEmployment fundsForQualifyingHome : Prop) : Prop :=
  a.verified ∧ (eligibleDebtConnectedToEmployment ∧ fundsForQualifyingHome)

/-- Section 487.5.4. Eligible individual whose work, specified shareholder’s services or relationship to either gives the statutory link. -/
def eligibleHomePurchasePerson (a : Applicability) (employee specifiedShareholderOrServiceConnection relatedToEmployeeOrShareholder : Prop) : Prop :=
  a.verified ∧ (employee ∨ specifiedShareholderOrServiceConnection ∨ relatedToEmployeeOrShareholder)

/-- Section 487.6. Deemed benefit treated as interest for sections 64 and 160. -/
def loanBenefitDeemedInterest (a : Applicability) (benefitDeemedUnder4871Or4873 forSection64Or160 : Prop) : Prop :=
  a.verified ∧ (benefitDeemedUnder4871Or4873 ∧ forSection64Or160)

/-- Section 487.7. Arrangement of at least one year entails disposition and reacquisition using beginning FMV. -/
def syntheticDispositionValues (a : Applicability) (periodYears marketValue deemedProceeds reacquisitionCost : Nat)  (syntheticDispositionOfOwnedProperty : Prop) : Prop :=
  a.verified ∧ (syntheticDispositionOfOwnedProperty ∧ 1 ≤ periodYears ∧ deemedProceeds = marketValue ∧ reacquisitionCost = marketValue)

/-- Section 488. Exclude amounts identified by statute or regulation. -/
def statutoryExclusionFromIncome (a : Applicability) (amountExcludedByTitleOrRegulation : Prop) : Prop :=
  a.verified ∧ (amountExcludedByTitleOrRegulation)

/-- Section 489. Exclusion for covered Canadian War Savings Certificate receipt. -/
def warSavingsIncomeExclusion (a : Applicability) (paymentUnderCoveredCanadianWarSavingsCertificate : Prop) : Prop :=
  a.verified ∧ (paymentUnderCoveredCanadianWarSavingsCertificate)

/-- Section 490. Public utility and eligible historical property conditions limit section 489(d). -/
def publicUtilityScopeOf489D (a : Applicability) (publicUtility meetsHistoricalPropertyCondition : Prop) : Prop :=
  a.verified ∧ (publicUtility ∧ meetsHistoricalPropertyCondition)

/-- Section 491. Specified war disability or death pension excluded from income. -/
def warPensionExclusion (a : Applicability) (pensionForWarDisabilityOrDeath eligibleCountryAndConditions : Prop) : Prop :=
  a.verified ∧ (pensionForWarDisabilityOrDeath ∧ eligibleCountryAndConditions)

/-- Section 494. Qualifying property income or gain excluded within statutory injury and age period. -/
def injuryIndemnityPropertyIncomeExclusion (a : Applicability) (qualifyingIndemnityPropertyOrSubstitute incomeOrCapitalGainWithinAge21TaxYearCutoff : Prop) : Prop :=
  a.verified ∧ (qualifyingIndemnityPropertyOrSubstitute ∧ incomeOrCapitalGainWithinAge21TaxYearCutoff)

/-- Section 495. Exclude reinvestment income only before or through end of year beneficiary reaches 21. -/
def incomeOnExemptInjuryIncome (a : Applicability) (incomeFromPreviouslyExcludedInjuryIncome afterEndOfAge21TaxYear : Prop) : Prop :=
  a.verified ∧ (incomeFromPreviouslyExcludedInjuryIncome ∧ ¬ afterEndOfAge21TaxYear)

/-- Section 496. Special election for year injured person reaches 21. -/
def age21InjuryPropertyElection (a : Applicability) (individualUnder494 qualifyingElectionForAge21Year : Prop) : Prop :=
  a.verified ∧ (individualUnder494 ∧ qualifyingElectionForAge21Year)

/-- Section 497(a) and (b). Include eligible and other covered taxable dividends
from Canadian resident corporations after verified individual attribution offsets. -/
def taxableCanadianDividendIncome (a : Applicability)
    (otherTaxable eligible otherAttributed eligibleAttributed aggregate : Nat) : Prop :=
  a.verified ∧ aggregate = (otherTaxable - otherAttributed) + (eligible - eligibleAttributed)

/-- Section 498. Attribute another person’s dividend receipt to taxpayer required to include it under listed rules. -/
def referencedDividendDeemedReceipt (a : Applicability) (incomeInclusionUnderEnumeratedProvisions dividendReceivedByAnotherPerson : Prop) : Prop :=
  a.verified ∧ (incomeInclusionUnderEnumeratedProvisions ∧ dividendReceivedByAnotherPerson)

/-- Section 498.1(a). Coordinate eligible dividends following a valid federal election. -/
def federalCorporateElectionConsequence (a : Applicability)
    (paymentDate originalQuebecDividend eligibleFederalAmount eligibleQuebecAmount : Nat)
    (validElectionUnder185_1_2 : Prop) : Prop :=
  a.verified ∧ 20060323 < paymentDate ∧ validElectionUnder185_1_2 ∧
    eligibleQuebecAmount = min originalQuebecDividend eligibleFederalAmount

/-- Section 500. Special separate share class treatment for covered dividend calculations. -/
def multipleShareClassDividendScope (a : Applicability) (dividendPayableMoreThanOneShareClass coveredChapterProvisions : Prop) : Prop :=
  a.verified ∧ (dividendPayableMoreThanOneShareClass ∧ coveredChapterProvisions)

/-- Section 501. Ordinary recipient exclusion for qualifying tax-deferred preferred dividend. -/
def taxDeferredPreferredDividendExclusion (a : Applicability) (paidDividendUnder5011 : Prop) : Prop :=
  a.verified ∧ (paidDividendUnder5011)

/-- Section 501.1. Dividend on historically outstanding share of prescribed tax-deferred preferred series. -/
def historicalTaxDeferredPreferredShare (a : Applicability) (shareOutstandingMarch31_1977 prescribedTaxDeferredPreferredSeries : Prop) : Prop :=
  a.verified ∧ (shareOutstandingMarch31_1977 ∧ prescribedTaxDeferredPreferredSeries)

/-- Section 501.2. Deem dividend outside preferred-share provision when disqualified at payable date. -/
def preferredDividendException (a : Applicability) (otherwiseUnder5011 disqualifyingStatusWhenPayable : Prop) : Prop :=
  a.verified ∧ (otherwiseUnder5011 ∧ disqualifyingStatusWhenPayable)

/-- Section 501.3. Preserve qualifying preferred-share treatment on covered amalgamation. -/
def historicPreferredShareAmalgamation (a : Applicability) (dateKey : Nat)  (amalgamationUnder544 successorSharesMeetConditions : Prop) : Prop :=
  a.verified ∧ (19770331 < dateKey ∧ amalgamationUnder544 ∧ successorSharesMeetConditions)

/-- Section 502. Capital dividend extent under a valid timely private-corporation election. -/
def capitalDividendElection (a : Applicability)
    (dividend capitalDividendAccount deemedCapitalDividend : Nat)
    (privateCorporation becomesPayableAfter1971 validElectionOnTotal : Prop) : Prop :=
  a.verified ∧ privateCorporation ∧ becomesPayableAfter1971 ∧ validElectionOnTotal ∧
    deemedCapitalDividend = min dividend capitalDividendAccount

/-- Section 502.0.1. Recharacterize capital dividend on specified dividend-directed share acquisition. -/
def capitalDividendAntiAvoidance (a : Applicability) (otherwiseCapitalDividend shareAcquiredUnderCoveredPurposeTest : Prop) : Prop :=
  a.verified ∧ (otherwiseCapitalDividend ∧ shareAcquiredUnderCoveredPurposeTest)

/-- Section 502.0.2. Individual recipient exception where all or substantially all account amounts derive from permitted other sources. -/
def capitalDividendRecipientException (a : Applicability) (electionUnder502 paidToIndividual capitalDividendAccountMostlyFromOtherSources : Prop) : Prop :=
  a.verified ∧ (electionUnder502 ∧ paidToIndividual ∧ capitalDividendAccountMostlyFromOtherSources)

/-- Section 502.0.3. Exception for dividend intended to distribute qualifying federal account paragraph (d) receipt. -/
def capitalDividendProceedsDistributionException (a : Applicability) (electionUnder502 purposeToDistributeFederal89AccountParagraphDAmount : Prop) : Prop :=
  a.verified ∧ (electionUnder502 ∧ purposeToDistributeFederal89AccountParagraphDAmount)

/-- Section 502.0.4. Related corporate recipient exception subject to account composition and relationship restrictions. -/
def capitalDividendCorporateException (a : Applicability) (electionUnder502 paidToRelatedCorporation relationshipIndependentOfSection20B capitalDividendAccountMostlyFromOtherSources : Prop) : Prop :=
  a.verified ∧ (electionUnder502 ∧ paidToRelatedCorporation ∧ relationshipIndependentOfSection20B ∧ capitalDividendAccountMostlyFromOtherSources)

/-- Section 503. Election must cover whole dividend and comply with prescribed form and manner. -/
def capitalDividendElectionForm (a : Applicability) (prescribedForm prescribedManner entireDividend : Prop) : Prop :=
  a.verified ∧ (prescribedForm ∧ prescribedManner ∧ entireDividend)

/-- Section 503.0.0.1. Late election deemed timely if stated filing and penalty conditions met. -/
def lateCapitalDividendElectionGate (a : Applicability) (filedAfterOrdinaryTime acceptedPrescribedFiling paidEstimatedPenalty : Prop) : Prop :=
  a.verified ∧ (filedAfterOrdinaryTime ∧ acceptedPrescribedFiling ∧ paidEstimatedPenalty)

/-- Section 503.0.0.2. Penalty is lesser of dividend-based and flat-based verified amounts. -/
def lateCapitalDividendPenalty (a : Applicability) (verifiedDividendBased verifiedFlatBased payablePenalty : Nat) : Prop :=
  a.verified ∧ (payablePenalty = min verifiedDividendBased verifiedFlatBased)

/-- Section 503.0.0.3. Minister promptly examines and assesses late election penalty and sends notice. -/
def assessLateDividendPenalty (a : Applicability) (lateElectionApplies examined assessedPenalty noticeSent : Prop) : Prop :=
  a.verified ∧ (lateElectionApplies → examined ∧ assessedPenalty ∧ noticeSent)

/-- Section 503.0.1. Special excess dividend election scope. -/
def excessDividendElectionScope (a : Applicability) (electionOnTotalAmount enumeratedElectionSection excessOverAvailableAmount : Prop) : Prop :=
  a.verified ∧ (electionOnTotalAmount ∧ enumeratedElectionSection ∧ excessOverAvailableAmount)

/-- Section 504. Paid-up capital increase gives deemed dividend over verified offsets. -/
def paidUpCapitalIncreaseDividend (a : Applicability) (paidUpCapitalIncrease qualifyingOffsets deemedDividend : Nat)  (canadianResidentCorporation after1971 : Prop) : Prop :=
  a.verified ∧ (canadianResidentCorporation ∧ after1971 ∧ deemedDividend = paidUpCapitalIncrease - qualifyingOffsets)

/-- Section 504.1. Deduct verified reductions in contributed surplus under section 504(2)(f). -/
def contributedSurplusReduction (a : Applicability) (ordinarySurplus qualifyingReductions adjustedSurplus : Nat) : Prop :=
  a.verified ∧ (adjustedSurplus = ordinarySurplus - qualifyingReductions)

/-- Section 504.2. Special contributed surplus treatment when acquired property consists of shares. -/
def acquiredSharesSurplusScope (a : Applicability) (acquiredPropertyIsShares subdivision5042Fii : Prop) : Prop :=
  a.verified ∧ (acquiredPropertyIsShares ∧ subdivision5042Fii)

/-- Section 505. Deemed dividend scope for covered corporate distribution or appropriation. -/
def windUpOrReorganizationDistributionScope (a : Applicability) (canadianResidentCorporation fundsOrPropertyDistributed afterMarch31_1977 distributionOnCoveredEvent : Prop) : Prop :=
  a.verified ∧ (canadianResidentCorporation ∧ fundsOrPropertyDistributed ∧ afterMarch31_1977 ∧ distributionOnCoveredEvent)

/-- Section 506. Qualifying redemption, acquisition or cancellation yields excess over prior paid-up capital. -/
def shareRedemptionDividend (a : Applicability) (paid paidUpCapital deemedDividend : Nat)  (canadianResidentCorporation after1977 excludedSection505 : Prop) : Prop :=
  a.verified ∧ (canadianResidentCorporation ∧ after1977 ∧ ¬ excludedSection505 ∧ deemedDividend = paid - paidUpCapital)

/-- Section 506.1. Special public-corporation capital reduction dividend treatment. -/
def publicCorporationCapitalReductionSpecialScope (a : Applicability) (publicCorporation amountPaidOnCapitalReduction excludedEvent : Prop) : Prop :=
  a.verified ∧ (publicCorporation ∧ amountPaidOnCapitalReduction ∧ ¬ excludedEvent)

/-- Section 507. Ordinary capital reduction dividend equals excess of payment over reduction. -/
def ordinaryCapitalReductionDividend (a : Applicability) (amountPaid capitalReduction deemedDividend : Nat)  (canadianResidentCorporation afterMarch31_1977 sections505To5061Apply : Prop) : Prop :=
  a.verified ∧ (canadianResidentCorporation ∧ afterMarch31_1977 ∧ ¬ sections505To5061Apply ∧ deemedDividend = amountPaid - capitalReduction)

/-- Section 508. Special deemed dividend on reduction of term preferred share capital. -/
def termPreferredShareReductionScope (a : Applicability) (dateKey : Nat)  (termPreferredShare shareholderSpecifiedFinancialInstitution capitalReduced : Prop) : Prop :=
  a.verified ∧ (19781116 < dateKey ∧ termPreferredShare ∧ shareholderSpecifiedFinancialInstitution ∧ capitalReduced)

/-- Section 508.1. Special rule for qualifying paid-up capital reductions after 1987. -/
def pairedCapitalReductionScope (a : Applicability) (dateKey : Nat)  (qualifyingCapitalReduction linkedTransactionMeetsConditions : Prop) : Prop :=
  a.verified ∧ (19871231 < dateKey ∧ qualifyingCapitalReduction ∧ linkedTransactionMeetsConditions)

/-- Section 509. Use specified valuation for covered corporate distribution. -/
def distributionPropertyValuation (a : Applicability) (forSections505To508 coveredPropertyOrPayment verifiedStatutoryValue : Prop) : Prop :=
  a.verified ∧ (forSections505To508 ∧ coveredPropertyOrPayment ∧ verifiedStatutoryValue)

/-- Section 510. Exclude sections 505 and 506 to extent section 504 applies to same event. -/
def capitalIncreaseDisplacesDistribution (a : Applicability) (section504Applies sameTransactionOrEvent : Prop) : Prop :=
  a.verified ∧ (section504Applies ∧ sameTransactionOrEvent)

/-- Section 510.0.1. Qualifying share disposition proceeds adjusted for deemed dividend. -/
def redemptionProceedsAdjustment (a : Applicability) (shareDisposedByRedemptionAcquisitionOrCancellation deemedDividendVerified : Prop) : Prop :=
  a.verified ∧ (shareDisposedByRedemptionAcquisitionOrCancellation ∧ deemedDividendVerified)

/-- Section 510.1. Disapply section 508 in covered public corporation case. -/
def publicShareholderDividendException (a : Applicability) (shareholderOfPublicCorporation otherwiseSection508 qualifyingException : Prop) : Prop :=
  a.verified ∧ (shareholderOfPublicCorporation ∧ otherwiseSection508 ∧ qualifyingException)

/-- Section 511. Historic debt cost base reduced after March 31, 1977 by prescribed amount. -/
def historicDebtCostBaseReduction (a : Applicability) (otherwiseCost verifiedDeduction adjustedCost : Nat)  (individualCreditor debtOwedOnMarch31_1977 : Prop) : Prop :=
  a.verified ∧ (individualCreditor ∧ debtOwedOnMarch31_1977 ∧ adjustedCost = otherwiseCost - verifiedDeduction)

/-- Section 517. Treat dividend deemed under listed chapters as paid for specified purposes. -/
def deemedDividendPaidForOtherRules (a : Applicability) (dividendDeemedPaidUnderListedChapters : Prop) : Prop :=
  a.verified ∧ (dividendDeemedPaidUnderListedChapters)

/-- Section 517.1. Chapter triggers on qualifying Canadian resident noncorporate share disposition after May 22, 1985. -/
def shareSaleToRelatedCorporationScope (a : Applicability) (dispositionDate : Nat)  (canadianResidentNonCorporation shareOfCanadianCorporation purchaserCorporationVerified : Prop) : Prop :=
  a.verified ∧ (19850522 < dispositionDate ∧ canadianResidentNonCorporation ∧ shareOfCanadianCorporation ∧ purchaserCorporationVerified)

/-- Section 517.2. Deem dividend equal to excess of section 517.3 aggregate over section 517.3.1 amount. -/
def shareSaleDeemedDividend (a : Applicability) (firstAggregate secondAggregate dividend : Nat)  (notExcludedBy51755 : Prop) : Prop :=
  a.verified ∧ (notExcludedBy51755 ∧ dividend = firstAggregate - secondAggregate)

/-- Section 517.3. Compute first deemed-dividend aggregate from verified statutory components. -/
def firstShareSaleAggregate (a : Applicability) (paidUpCapitalIncrease otherQualifyingConsideration total : Nat) : Prop :=
  a.verified ∧ (total = paidUpCapitalIncrease + otherQualifyingConsideration)

/-- Section 517.3.1. Second aggregate uses greater of verified paid-up capital and adjusted cost base with additional verified amount. -/
def secondShareSaleAggregate (a : Applicability) (paidUpCapital adjustedCostBase otherVerifiedAmount total : Nat) : Prop :=
  a.verified ∧ (total = max paidUpCapital adjustedCostBase + otherVerifiedAmount)

/-- Section 517.4. Special adjusted cost determination for shares acquired before 1972. -/
def pre1972ShareBasisRule (a : Applicability) (acquisitionDate : Nat)  (disposedShare eligibleHistoricBasis : Prop) : Prop :=
  a.verified ∧ (acquisitionDate < 19720101 ∧ disposedShare ∧ eligibleHistoricBasis)

/-- Section 517.4.1. Reduce cost base of covered non-arm’s-length share acquisition after 1971. -/
def nonArmLengthShareBasisReduction (a : Applicability) (acquisitionDate ordinaryBasis verifiedDeduction adjustedBasis : Nat)  (acquiredNotAtArmLength : Prop) : Prop :=
  a.verified ∧ (19711231 < acquisitionDate ∧ acquiredNotAtArmLength ∧ adjustedBasis = ordinaryBasis - verifiedDeduction)

/-- Section 517.4.2. Combine verified components of statutory adjusted basis reduction. -/
def shareBasisDeductionAggregate (a : Applicability) (historicIncrement exemptionAmounts total : Nat) : Prop :=
  a.verified ∧ (total = historicIncrement + exemptionAmounts)

/-- Section 517.4.3. Special predecessor-share tracking for basis reduction. -/
def substitutedShareContinuity (a : Applicability) (corporationIssuedShare toTaxpayer linkedToPredecessorShare : Prop) : Prop :=
  a.verified ∧ (corporationIssuedShare ∧ toTaxpayer ∧ linkedToPredecessorShare)

/-- Section 517.4.4. Allocate relevant capital gains deductions to shares for basis adjustment. -/
def capitalGainsDeductionAllocation (a : Applicability) (capitalGainsDeductionClaimed eligibleRelatedClaimant relatesToDisposedShares : Prop) : Prop :=
  a.verified ∧ (capitalGainsDeductionClaimed ∧ eligibleRelatedClaimant ∧ relatesToDisposedShares)

/-- Section 517.4.5. Apply prescribed ordering if multiple covered shares disposed of. -/
def multipleShareDeductionOrdering (a : Applicability) (sharesDisposed : Nat)  (sharesSubjectTo51744 applyStatutoryOrder : Prop) : Prop :=
  a.verified ∧ (1 < sharesDisposed ∧ sharesSubjectTo51744 → applyStatutoryOrder)

/-- Section 517.5. Deem purchaser corporation non-arm’s-length in covered group or control case. -/
def deemedNonArmLengthPurchaser (a : Applicability) (qualifyingDisposition purchaserCorporation connectedUnderStatutoryGroupRule : Prop) : Prop :=
  a.verified ∧ (qualifyingDisposition ∧ purchaserCorporation ∧ connectedUnderStatutoryGroupRule)

/-- Section 517.5.0.1. Group requires two or more persons holding specified shares. -/
def shareholderGroupMinimum (a : Applicability) (shareholders : Nat)  (allOwnRelevantShares : Prop) : Prop :=
  a.verified ∧ (2 ≤ shareholders ∧ allOwnRelevantShares)

/-- Section 517.5.1. Special determining rules for membership of specified corporate group. -/
def groupMembershipControlDeeming (a : Applicability) (taxpayerReferredToIn5175 qualifyingGroupMembershipDeeming : Prop) : Prop :=
  a.verified ∧ (taxpayerReferredToIn5175 ∧ qualifyingGroupMembershipDeeming)

/-- Section 517.5.2. Trust and beneficiary or beneficiary’s related person deemed non-arm’s-length. -/
def trustBeneficiaryDeemedRelationship (a : Applicability) (trust counterpartyBeneficiaryOrRelatedToBeneficiary : Prop) : Prop :=
  a.verified ∧ (trust ∧ counterpartyBeneficiaryOrRelatedToBeneficiary)

/-- Section 517.5.2.1. Special disposition treatment if either intergenerational business transfer route applies. -/
def qualifiedBusinessTransferSpecialRule (a : Applicability) (section517513Applies section517514Applies : Prop) : Prop :=
  a.verified ∧ (section517513Applies ∨ section517514Applies)

/-- Section 517.5.3. Eligible business transfer involves disposition of verified eligible shares in qualifying series. -/
def eligibleBusinessTransferScope (a : Applicability) (seriesIncludesEligibleShareDisposition qualifyingRecipientAndBusinessConditions : Prop) : Prop :=
  a.verified ∧ (seriesIncludesEligibleShareDisposition ∧ qualifyingRecipientAndBusinessConditions)

/-- Section 517.5.5. Special former eligible business transfer rule for dispositions before 2024. -/
def historicBusinessTransferDividendException (a : Applicability) (dateKey : Nat)  (eligibleShares individualNotTrust eligibleBusinessTransfer : Prop) : Prop :=
  a.verified ∧ (dateKey < 20240101 ∧ eligibleShares ∧ individualNotTrust ∧ eligibleBusinessTransfer)

/-- Section 517.5.6. Eligibility scope for primary and manufacturing sector shares within qualifying series. -/
def primaryManufacturingSectorTransfer (a : Applicability) (eligiblePrimaryOrManufacturingShares individualDisposes inQualifyingSeries : Prop) : Prop :=
  a.verified ∧ (eligiblePrimaryOrManufacturingShares ∧ individualDisposes ∧ inQualifyingSeries)

/-- Section 517.5.7. Continued seller or spouse engagement consistent with eligible transfer only under transitional knowledge transfer exception. -/
def transitionalBusinessEngagement (a : Applicability) (sellerOrSpouseContinuesActiveEngagement coveredKnowledgeTransferException : Prop) : Prop :=
  a.verified ∧ (sellerOrSpouseContinuesActiveEngagement → coveredKnowledgeTransferException)

/-- Section 517.5.8. Control by seller or spouse during prescribed post-disposition period disqualifies transfer absent exception. -/
def eligibleTransferControlRestriction (a : Applicability) (withinPostThirtyDayWindow sellerOrSpouseControlsOrInControllingGroup statutoryBusinessException : Prop) : Prop :=
  a.verified ∧ (withinPostThirtyDayWindow ∧ sellerOrSpouseControlsOrInControllingGroup ∧ ¬ statutoryBusinessException)

/-- Section 517.5.9. Holding specified common shares in relevant window disqualifies transfer absent statutory exception. -/
def eligibleTransferCommonShareRestriction (a : Applicability) (withinPostThirtyDayWindow sellerOrSpouseHoldsRelevantCommonShares statutoryBusinessException : Prop) : Prop :=
  a.verified ∧ (withinPostThirtyDayWindow ∧ sellerOrSpouseHoldsRelevantCommonShares ∧ ¬ statutoryBusinessException)

/-- Section 517.5.10. Aggregate residual financial interests do not exceed applicable cap throughout post-disposition test period. -/
def eligibleTransferResidualInterestCap (a : Applicability) (aggregateResidualInterest verifiedCap : Nat)  (eachTimeInPostThirtyDayWindow : Prop) : Prop :=
  a.verified ∧ (eachTimeInPostThirtyDayWindow → aggregateResidualInterest ≤ verifiedCap)

/-- Section 517.5.11. At least one qualifying purchaser shareholder or spouse actively engaged after disposition unless exception. -/
def eligibleTransferRequiredActiveParticipant (a : Applicability) (duringRelevantPostSalePeriod activePurchaserShareholderOrSpouse statutoryInabilityException : Prop) : Prop :=
  a.verified ∧ (duringRelevantPostSalePeriod ∧ ¬ statutoryInabilityException → activePurchaserShareholderOrSpouse)

/-- Section 517.5.12. Apply incorporated child definition for this division. -/
def eligibleTransferChildMeaning (a : Applicability) (consideringChildOfTaxpayer appliesSpecifiedDefinition : Prop) : Prop :=
  a.verified ∧ (consideringChildOfTaxpayer ∧ appliesSpecifiedDefinition)

/-- Section 517.5.13. Immediate intergenerational route includes no covered prior claim, individual seller, adult child control, eligible shares and joint federal election. -/
def firstQualifiedTransferGate (a : Applicability) (noPriorQualifyingDisposition individualNotTrust adultChildrenControlPurchaser eligibleShares validFederalJointElection : Prop) : Prop :=
  a.verified ∧ (noPriorQualifyingDisposition ∧ individualNotTrust ∧ adultChildrenControlPurchaser ∧ eligibleShares ∧ validFederalJointElection)

/-- Section 517.5.14. Gradual intergenerational route includes adult child control, qualifying shares, financial divestment within ten years and joint federal election. -/
def secondQualifiedTransferGate (a : Applicability) (noPriorQualifyingDisposition individualNotTrust adultChildrenControlPurchaser eligibleShares financialLimitsMetWithinTenYears validFederalJointElection : Prop) : Prop :=
  a.verified ∧ (noPriorQualifyingDisposition ∧ individualNotTrust ∧ adultChildrenControlPurchaser ∧ eligibleShares ∧ financialLimitsMetWithinTenYears ∧ validFederalJointElection)

/-- Section 518. Rollover applies on eligible property transfer to taxable Canadian corporation with share consideration and election. -/
def corporateTransferElectionScope (a : Applicability) (dispositionToTaxableCanadianCorporation eligibleProperty qualifyingShareConsideration validElection : Prop) : Prop :=
  a.verified ∧ (dispositionToTaxableCanadianCorporation ∧ eligibleProperty ∧ qualifyingShareConsideration ∧ validElection)

/-- Section 520.1. Submit prescribed documents for section 518 election under applicable deadline. -/
def transferElectionFiling (a : Applicability) (section518Applies prescribedForm otherRequiredElectionCopy filedByApplicableDeadline : Prop) : Prop :=
  a.verified ∧ (section518Applies → prescribedForm ∧ otherRequiredElectionCopy ∧ filedByApplicableDeadline)

/-- Section 520.2. Minister may assess amounts needed to give transfer election effect despite normal limits. -/
def transferElectionReassessment (a : Applicability) (reassessmentNecessaryToGiveElectionEffect : Prop) : Prop :=
  a.verified ∧ (reassessmentNecessaryToGiveElectionEffect)

/-- Section 521. Received share inherits applicable taxable property status in eligible rollover. -/
def rolloverShareTaxableProperty (a : Applicability) (formerPropertyTaxableQuebecOrCanadian newShareConsideration section518Applies : Prop) : Prop :=
  a.verified ∧ (formerPropertyTaxableQuebecOrCanadian ∧ newShareConsideration ∧ section518Applies)

/-- Section 521.2. Use federal elected amount for proceeds and acquirer’s cost, subject to statutory variations. -/
def rolloverDeemedProceedsAndCost (a : Applicability) (federal85Amount taxpayerProceeds corporationCost : Nat)  (firstElection518 section522Overrides : Prop) : Prop :=
  a.verified ∧ (firstElection518 ∧ ¬ section522Overrides ∧ taxpayerProceeds = federal85Amount ∧ corporationCost = federal85Amount)

/-- Section 522. Distinct Québec agreed amount route overriding section 521.2. -/
def quebecAgreedTransferAmount (a : Applicability) (electionUnder518 qualifyingStatutoryCircumstances prescribedJointAmount : Prop) : Prop :=
  a.verified ∧ (electionUnder518 ∧ qualifyingStatutoryCircumstances ∧ prescribedJointAmount)

/-- Section 523. Deem qualifying amount to statutory least amount subject to applicable floor. -/
def depreciableAgreedAmountConstraint (a : Applicability) (verifiedLeast statutoryFloor deemed : Nat)  (eligiblePropertyUnder524 : Prop) : Prop :=
  a.verified ∧ (eligiblePropertyUnder524 ∧ deemed = max verifiedLeast statutoryFloor)

/-- Section 524. Determine property eligibility under retained categories of section 524. -/
def propertyEligibleForSection523 (a : Applicability) (coveredPrescribedClassDepreciableProperty otherRetainedEligibleProperty : Prop) : Prop :=
  a.verified ∧ (coveredPrescribedClassDepreciableProperty ∨ otherRetainedEligibleProperty)

/-- Section 524.1. Special transfer amount for qualifying cash-basis farmer. -/
def cashBasisFarmRolloverScope (a : Applicability) (taxpayerUnder518 farmingIncomeComputedCashMethod eligibleFarmAsset : Prop) : Prop :=
  a.verified ∧ (taxpayerUnder518 ∧ farmingIncomeComputedCashMethod ∧ eligibleFarmAsset)

/-- Section 525. Apply statutory ordering for simultaneous transfers of multiple covered depreciable properties. -/
def multiplePropertyOrdering (a : Applicability) (properties : Nat)  (eligibleUnder524B disposedAtSameTime statutoryOrderingApplied : Prop) : Prop :=
  a.verified ∧ (2 ≤ properties ∧ eligibleUnder524B ∧ disposedAtSameTime → statutoryOrderingApplied)

/-- Section 525.1. Covered related transfer uses passenger vehicle undepreciated capital cost. -/
def relatedPassengerVehicleTransferValue (a : Applicability) (undepreciatedCapitalCost deemedAgreedAmount : Nat)  (section518 applies99D3 nonArmLength : Prop) : Prop :=
  a.verified ∧ (section518 ∧ applies99D3 ∧ nonArmLength ∧ deemedAgreedAmount = undepreciatedCapitalCost)

/-- Section 525.2. Covered related transfer uses zero-emission passenger vehicle cost amount. -/
def relatedZeroEmissionVehicleTransferValue (a : Applicability) (vehicleCostAmount deemedAgreedAmount : Nat)  (section518 applies99D5 nonArmLength : Prop) : Prop :=
  a.verified ∧ (section518 ∧ applies99D5 ∧ nonArmLength ∧ deemedAgreedAmount = vehicleCostAmount)

/-- Section 526. Special agreed-amount treatment for qualifying related-person benefit. -/
def rolloverBenefitToRelatedPerson (a : Applicability) (section522 appliesFmvExcessTest qualifyingBenefitConferred : Prop) : Prop :=
  a.verified ∧ (section522 ∧ appliesFmvExcessTest ∧ qualifyingBenefitConferred)

/-- Section 526.1. Wholly owned corporation classification based on ownership of issued shares. -/
def whollyOwnedCorporationDefinition (a : Applicability) (allIssuedOutstandingSharesOwnedByTaxpayerOrEligibleRelatedOwners : Prop) : Prop :=
  a.verified ∧ (allIssuedOutstandingSharesOwnedByTaxpayerOrEligibleRelatedOwners)

/-- Section 527. Special continuation of prescribed class amounts after qualifying transfer. -/
def depreciationContinuityOnTransfer (a : Applicability) (divisionsIAndIIApply relevantDepreciableProperty statutoryContinuityConditions : Prop) : Prop :=
  a.verified ∧ (divisionsIAndIIApply ∧ relevantDepreciableProperty ∧ statutoryContinuityConditions)

/-- Section 527.3. Special basis adjustment on eligible individual-to-corporation transfer. -/
def individualToCorporationTransferCost (a : Applicability) (applicableDivisionsIAndII individualDisposesToCorporation verifiedCostAdjustment : Prop) : Prop :=
  a.verified ∧ (applicableDivisionsIAndII ∧ individualDisposesToCorporation ∧ verifiedCostAdjustment)

/-- Section 528. Determine cost of each consideration property received under statutory allocation. -/
def costOfTransferConsideration (a : Applicability) (validSection518Election considerationReceived qualifyingAllocationApplied : Prop) : Prop :=
  a.verified ∧ (validSection518Election ∧ considerationReceived ∧ qualifyingAllocationApplied)

/-- Section 529. Qualified partnership transfer uses corporate rollover deviations and exceptions. -/
def partnershipCorporateRollover (a : Applicability) (partnershipDisposesEligibleProperty transfereeCorporation qualifyingElection eligibilityException : Prop) : Prop :=
  a.verified ∧ (partnershipDisposesEligibleProperty ∧ transfereeCorporation ∧ qualifyingElection ∧ ¬ eligibilityException)

/-- Section 529.1. Special historic deeming for covered transfers before March 26, 1997. -/
def historicCorporateTransferDeeming (a : Applicability) (dispositionDate : Nat)  (transferByPersonOrPartnership qualifyingHistoricConditions : Prop) : Prop :=
  a.verified ∧ (dispositionDate < 19970326 ∧ transferByPersonOrPartnership ∧ qualifyingHistoricConditions)

/-- Section 530. Sections 531–533 apply upon qualifying partnership winding-up. -/
def partnershipWindingUpScope (a : Applicability) (section529Applies partnershipWoundUp meetsStatutoryConditions : Prop) : Prop :=
  a.verified ∧ (section529Applies ∧ partnershipWoundUp ∧ meetsStatutoryConditions)

/-- Section 531. Deem partnership proceeds equal adjusted statutory cost amount before distribution. -/
def partnershipDeemedDistributionProceeds (a : Applicability) (partnershipCost deemedProceeds : Nat)  (section530Property distributedOnWindingUp : Prop) : Prop :=
  a.verified ∧ (section530Property ∧ distributedOnWindingUp ∧ deemedProceeds = partnershipCost)

/-- Section 532. Calculate qualifying distributed property cost under winding-up rule. -/
def partnerCostOfDistributedProperty (a : Applicability) (propertyReceivedForInterestDisposal qualifiesUnderWindingUpRules : Prop) : Prop :=
  a.verified ∧ (propertyReceivedForInterestDisposal ∧ qualifiesUnderWindingUpRules)

/-- Section 533. Partner’s deemed interest proceeds equal distributed property and share costs plus cash. -/
def partnerPartnershipInterestProceeds (a : Applicability) (costOfPropertyAndShares moneyReceived deemedProceeds : Nat)  (disposedInterestOnWindingUp : Prop) : Prop :=
  a.verified ∧ (disposedInterestOnWindingUp ∧ deemedProceeds = costOfPropertyAndShares + moneyReceived)

/-- Section 536. Share-for-share rollover gate for eligible Canadian corporate issuance. -/
def shareExchangeRolloverGate (a : Applicability) (canadianCorporationIssuesShare qualifyingStockExchange considerationMeetsStatutoryTest : Prop) : Prop :=
  a.verified ∧ (canadianCorporationIssuesShare ∧ qualifyingStockExchange ∧ considerationMeetsStatutoryTest)

/-- Section 537. Rollover applies where taxpayer did not recognize any otherwise determined gain or loss. -/
def shareExchangeNoGainRecognitionGate (a : Applicability) (eligibleShareExchange includedAnyGainOrLoss : Prop) : Prop :=
  a.verified ∧ (eligibleShareExchange ∧ ¬ includedAnyGainOrLoss)

/-- Section 538. Share issued in exchange retains verified taxable property characterization. -/
def exchangedShareTaxablePropertyContinuation (a : Applicability) (oldShareTaxableQuebecOrCanadian shareIssuedInExchange : Prop) : Prop :=
  a.verified ∧ (oldShareTaxableQuebecOrCanadian ∧ shareIssuedInExchange)

/-- Section 539. Corporate cost of exchanged share equals lesser of pre-exchange FMV and paid-up capital. -/
def corporationCostOfExchangedShare (a : Applicability) (priorFmv priorPaidUpCapital deemedCost : Nat) : Prop :=
  a.verified ∧ (deemedCost = min priorFmv priorPaidUpCapital)

/-- Section 539.1. Allocation rule for multiple shares in covered exchange. -/
def multipleSharesIssuanceExchangeRule (a : Applicability) (corporationIssuedMultipleShares linkedShareExchange : Prop) : Prop :=
  a.verified ∧ (corporationIssuedMultipleShares ∧ linkedShareExchange)

/-- Section 540. Rollover scope for qualifying foreign affiliate share transfer. -/
def foreignAffiliateShareTransfer (a : Applicability) (capitalShareOfForeignAffiliate transfereeIsQualifyingAffiliateImmediatelyAfter : Prop) : Prop :=
  a.verified ∧ (capitalShareOfForeignAffiliate ∧ transfereeIsQualifyingAffiliateImmediatelyAfter)

/-- Section 540.1. Disapply section 540 if excluded property predominates and series targets qualifying arm’s-length disposition. -/
def foreignAffiliateTransferException (a : Applicability) (otherwiseUnder540 substantiallyAllAssetsExcluded laterDisposedToQualifyingArmLengthRecipient : Prop) : Prop :=
  a.verified ∧ (otherwiseUnder540 ∧ substantiallyAllAssetsExcluded ∧ laterDisposedToQualifyingArmLengthRecipient)

end QuebecLaw.TaxationAct.Provisions2091To2240
