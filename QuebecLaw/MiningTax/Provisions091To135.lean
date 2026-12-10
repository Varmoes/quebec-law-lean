namespace QuebecLaw.MiningTax.Provisions091To135

/-- I-0.4 s. 16.13.6. Section 4.3 floors the final A − B amount at zero. -/
def sustainableCertificationExpenseBalance (qualifiedExpenses assistanceRepaid priorDeductions
    assistanceReceivedOrReceivable balance : Int) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (balance = max 0 (qualifiedExpenses + assistanceRepaid -
    (priorDeductions + assistanceReceivedOrReceivable)))

/-- I-0.4 s. 16.14. Next-year return deadline for reporting listed expense classes. -/
def miningExpenseReportingPreconditionMet (reportedToMinister noLaterThanFollowingYearReturnDeadline :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (reportedToMinister ∧ noLaterThanFollowingYearReturnDeadline)

/-- I-0.4 s. 16.15. Three classes of excluded amount. -/
def miningExpenseExcludedFromCumulativePool (alreadyIncludedCapitalCost
    otherwiseDeductibleGeneralAdministration miningPropertyAcquisitionOrRelatedCharge : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (alreadyIncludedCapitalCost ∨
    otherwiseDeductibleGeneralAdministration ∨ miningPropertyAcquisitionOrRelatedCharge)

/-- I-0.4 s. 16.16. Deeming rule from incurrence and corporate undertaking exception. -/
def shareSubscriptionExpenseDeemedNotIncurred (coveredWrittenFlowThroughArrangement
    coveredAmountNotAboveShareConsideration fulfilledCorporateNonRenunciationUndertaking : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredWrittenFlowThroughArrangement ∧
    coveredAmountNotAboveShareConsideration ∧ ¬ fulfilledCorporateNonRenunciationUndertaking)

/-- I-0.4 s. 16.17. Renounced and attributed portions and legal-person exception. -/
def partnershipShareSubscriptionExpenseDeemedNotIncurred (coveredWrittenPartnershipShareArrangement
    coveredAmountWithinConsideration renouncedExpensePartAttributedToPartner
    fulfilledCorporatePartnerUndertaking : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredWrittenPartnershipShareArrangement ∧
    coveredAmountWithinConsideration ∧ renouncedExpensePartAttributedToPartner ∧ ¬
    fulfilledCorporatePartnerUndertaking)

/-- I-0.4 s. 16.18. Attribution deeming and written undertaking exception. -/
def partnershipExplorationExpenseDeemedNotIncurred (operatorIsPartnership
    coveredTaxationActShareAttributed fulfilledEligibleCorporatePartnerUndertaking : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (operatorIsPartnership ∧ coveredTaxationActShareAttributed ∧ ¬
    fulfilledEligibleCorporatePartnerUndertaking)

/-- I-0.4 s. 19.1. Allowance limited to half the lesser balance, using exact cross multiplication. -/
def legacyExplorationAllowanceWithinCap (cumulativeExplorationExpenses annualCeiling claim : Int)
    (expensesInCurtailedHistoricalWindow : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (expensesInCurtailedHistoricalWindow ∧ 0 ≤ claim ∧ 2 * claim ≤ min
    cumulativeExplorationExpenses annualCeiling)

/-- I-0.4 s. 19.2. A − B balance with doubled prior deductions and the section 4.3 floor. -/
def legacyExplorationExpenseBalance (qualifyingExpenses assistanceRepaid priorDeductions
    assistanceReceivedOrReceivable balance : Int) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (balance = max 0 (qualifyingExpenses + assistanceRepaid - (2 *
    priorDeductions + assistanceReceivedOrReceivable)))

/-- I-0.4 s. 19.3. Selects applicable annual profit basis by YYYYMMDD fiscal start. -/
def legacyExplorationCeiling (fiscalStart : Nat) (profitUnderEarlierDefinition
    profitUnderLaterDefinition annualCeiling : Int) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (annualCeiling = (if fiscalStart < 20100331 then
    profitUnderEarlierDefinition else profitUnderLaterDefinition))

/-- I-0.4 s. 19.4. Three statutory exclusions. -/
def legacyExplorationExpenseExcluded (includedInUndepreciatedCapitalCost
    otherwiseDeductibleCoveredGeneralAdministration miningPropertyAcquisitionOrRelatedCharge : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (includedInUndepreciatedCapitalCost ∨
    otherwiseDeductibleCoveredGeneralAdministration ∨ miningPropertyAcquisitionOrRelatedCharge)

/-- I-0.4 s. 19.5. Deeming and legal-person undertaking exception. -/
def legacyShareSubscriptionExpenseDeemedNotIncurred (coveredWrittenShareAgreement
    coveredAmountWithinConsideration fulfilledCorporateNonRenunciationUndertaking : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredWrittenShareAgreement ∧ coveredAmountWithinConsideration ∧ ¬
    fulfilledCorporateNonRenunciationUndertaking)

/-- I-0.4 s. 19.6. Renounced attributable part and undertaking exception. -/
def legacyPartnershipShareExpenseDeemedNotIncurred (coveredWrittenPartnershipShareAgreement
    coveredAmountWithinConsideration renouncedExpensePartAttributedToPartner
    fulfilledCorporatePartnerUndertaking : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredWrittenPartnershipShareAgreement ∧
    coveredAmountWithinConsideration ∧ renouncedExpensePartAttributedToPartner ∧ ¬
    fulfilledCorporatePartnerUndertaking)

/-- I-0.4 s. 19.7. Partnership attribution and undertaking exception. -/
def legacyPartnershipDirectExpenseDeemedNotIncurred (operatorIsPartnership
    coveredTaxationActShareAttributed fulfilledCorporatePartnerUndertaking : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (operatorIsPartnership ∧ coveredTaxationActShareAttributed ∧ ¬
    fulfilledCorporatePartnerUndertaking)

/-- I-0.4 s. 20.1. Unadjusted lesser-of cap, using greater of 75% earnings and 30% mine-mouth value. -/
def processingAllowancePost2013CeilingCore (fiscalStart : Nat) (weightedEligiblePropertyTotal
    preAllowanceEarnings preAllowanceMineMouthValue claim : Int) (section25AdjustmentNotRequired : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (20131231 < fiscalStart ∧ section25AdjustmentNotRequired ∧ 0 ≤ claim
    ∧ claim ≤ weightedEligiblePropertyTotal ∧ 100 * claim ≤ max (75 * preAllowanceEarnings) (30 *
    preAllowanceMineMouthValue))

/-- I-0.4 s. 21. Unadjusted 55% and property caps. -/
def processingAllowance2010To2013CeilingCore (fiscalStart : Nat) (weightedEligiblePropertyTotal
    preAllowanceEarnings claim : Int) (section25AdjustmentNotRequired : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (20100330 < fiscalStart ∧ fiscalStart < 20140101 ∧
    section25AdjustmentNotRequired ∧ 0 ≤ claim ∧ claim ≤ weightedEligiblePropertyTotal ∧ 100 * claim ≤
    55 * preAllowanceEarnings)

/-- I-0.4 s. 25. Proration of the specific processing component identified by section 25, output divided
    by 365. -/
def shortFiscalYearProcessingComponentProration (fiscalYearDays : Nat) (baseComponent scaledNumerator :
    Int) (fewerThanTwelveMonths : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (fewerThanTwelveMonths ∧ 0 < fiscalYearDays ∧ fiscalYearDays ≤ 365 ∧
    scaledNumerator = baseComponent * Int.ofNat fiscalYearDays)

/-- I-0.4 s. 26.0.1. Least applicable ceiling apportioned by mine-attributable share in nonzero
    qualifying branch. -/
def additionalDepreciationPlantAllowanceCore (eligibleCostsCeiling annualCap allottedCumulativeBalance
    eligibleMineEarnings attributableNumerator attributableDenominator claim : Int)
    (section26Point0Point2AdjustmentNotRequired satisfiesPlantThresholds : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (section26Point0Point2AdjustmentNotRequired ∧
    satisfiesPlantThresholds ∧ 0 < attributableDenominator ∧ 0 ≤ attributableNumerator ∧
    attributableNumerator ≤ attributableDenominator ∧ 0 ≤ claim ∧ claim * attributableDenominator ≤
    attributableNumerator * min eligibleCostsCeiling (min annualCap (min allottedCumulativeBalance
    eligibleMineEarnings)))

/-- I-0.4 s. 26.0.2. Prorates exactly components 1–3 of section 26.0.1, with denominator 365. -/
def shortFiscalYearDepreciationProration (fiscalYearDays : Nat) (firstComponent annualCap
    cumulativeComponent firstScaled capScaled cumulativeScaled : Int) (fewerThanTwelveMonths : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (fewerThanTwelveMonths ∧ 0 < fiscalYearDays ∧ fiscalYearDays ≤ 365 ∧
    firstScaled = firstComponent * Int.ofNat fiscalYearDays ∧ capScaled = annualCap * Int.ofNat
    fiscalYearDays ∧ cumulativeScaled = cumulativeComponent * Int.ofNat fiscalYearDays)

/-- I-0.4 s. 26.0.3. Group aggregates for allocation under an agreement with timely filing. -/
def associatedOperatorsPlantCapAllocationCore (annualAggregate applicableAnnualCap
    firstCumulativeAggregate secondCumulativeAggregate : Int) (associated timelyAgreementCopy
    reasonableAgreementShares : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (associated ∧ timelyAgreementCopy ∧
    reasonableAgreementShares ∧ annualAggregate = applicableAnnualCap ∧
    firstCumulativeAggregate = 350000000 ∧ secondCumulativeAggregate = 200000000)

/-- I-0.4 s. 26.1. Lesser-of cap, pre-2010 processing gate and ninth following fiscal year limit. -/
def legacyNorthernMineAllowanceWithinCap (processingStart fiscalYearsFollowingProcessingStart : Nat)
    (earningsBeforeAllowance attributableExpensePool claim : Int) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (processingStart ≤ 20100330 ∧ fiscalYearsFollowingProcessingStart ≤ 9
    ∧ 0 ≤ claim ∧ claim ≤ min earningsBeforeAllowance attributableExpensePool)

/-- I-0.4 s. 26.2. Exact five-thirds capital-cost factor with a nonnegative excess over prior deductions. -/
def legacyNorthernMineCumulativeExpenseBalance (eligibleCapitalCosts priorDeductions balanceTimesThree :
    Int) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (balanceTimesThree = max 0 (5 * eligibleCapitalCosts - 3 * priorDeductions))

/-- I-0.4 s. 26.3. Capital cost carryover. -/
def legacyNorthernMineAcquiredAssetCapitalCostDeemed (oldCapitalCost deemedNewCapitalCost : Int)
    (coveredAssetAcquisitionAndPriorDeduction : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredAssetAcquisitionAndPriorDeduction ∧ deemedNewCapitalCost =
    oldCapitalCost)

/-- I-0.4 s. 26.4. Near/Far North caps and eligibility. -/
def northernQuebecAllowanceWithinCap (commercialProductionStart : Nat) (priorDeductions eligibleEarnings
    claim : Int) (farNorth : Bool) (coveredNorthernQuebecMine alternativeLegacyAllowanceDeductible :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (20100330 < commercialProductionStart ∧ coveredNorthernQuebecMine ∧ ¬
    alternativeLegacyAllowanceDeductible ∧ 0 ≤ claim ∧ claim ≤ min ((if farNorth then 5000000 else
    2000000) - priorDeductions) eligibleEarnings)

/-- I-0.4 s. 26.5. Eligible earnings numerator over fiscal days. -/
def northernQuebecEligibleEarningsProportion (eligibleDays fiscalDays : Nat) (earningsBeforeAllowance
    scaledEligibleEarnings : Int) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (0 < fiscalDays ∧ eligibleDays ≤ fiscalDays ∧ scaledEligibleEarnings
    = earningsBeforeAllowance * Int.ofNat eligibleDays)

/-- I-0.4 s. 29.0.1. Raw margin basis before deeming rules. -/
def miningProfitMarginBasis (annualProfit combinedGrossOutput numerator denominator : Int)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (numerator = annualProfit ∧ denominator = combinedGrossOutput)

/-- I-0.4 s. 29.0.2. Zero-gross denominator becomes $1; original comparison for 100% trigger modeled
    separately. -/
def miningProfitMarginDeemingRules (annualProfit combinedGrossOutput denominator : Int)
    (marginDeemedOneHundredPercent : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (denominator = (if combinedGrossOutput = 0 then 1 else
    combinedGrossOutput) ∧ (marginDeemedOneHundredPercent ↔ combinedGrossOutput < annualProfit))

/-- I-0.4 s. 29.0.3. Adjusted counterpart. -/
def miningAdjustedProfitMarginDeemingRules (adjustedAnnualProfit combinedGrossOutput denominator : Int)
    (marginDeemedOneHundredPercent : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (denominator = (if combinedGrossOutput = 0 then 1 else
    combinedGrossOutput) ∧ (marginDeemedOneHundredPercent ↔ combinedGrossOutput < adjustedAnnualProfit))

/-- I-0.4 s. 29.1. Exact rational tax amount for positive margin, using the 16%, 22% and 28% rate bands.
    -/
def miningAnnualProfitTaxRatio (fiscalStart annualProfit marginNumerator marginDenominator taxNumerator
    taxDenominator : Nat) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (20131231 < fiscalStart ∧ 0 < marginNumerator ∧ marginNumerator ≤
    marginDenominator ∧ taxDenominator = 10000 * marginNumerator ∧ taxNumerator = annualProfit * (16 *
    min (35 * marginDenominator) (100 * marginNumerator) + 22 * min (15 * marginDenominator) (100 *
    marginNumerator - 35 * marginDenominator) + 28 * (100 * marginNumerator - 50 * marginDenominator)))

/-- I-0.4 s. 29.2. Adjusted margin election when qualifying deemed year ends. -/
def miningFinalFiscalYearAdjustedMarginElectionAvailable (fiscalStart : Nat) (electedInSection36Return
    deemedEndUnder2Point1IndeterminateCessation : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (20131231 < fiscalStart ∧ electedInSection36Return ∧
    deemedEndUnder2Point1IndeterminateCessation)

end QuebecLaw.MiningTax.Provisions091To135
