namespace QuebecLaw.MunicipalTaxation.CompensationsRegulation

/-- Supply independently verified applicability of this archived provision to the fiscal period and facts. -/
abbrev ArchivedVersionApplies := Prop

/-- F-2.1, r. 2, s. 1. Exclusion and exception structure for listed immovables. -/
def section255Exclusion (archiveApplies : ArchivedVersionApplies) (listedImmovable statutoryExceptionApplies : Prop) : Prop :=
  archiveApplies ∧ (listedImmovable ∧ ¬ statutoryExceptionApplies)

/-- F-2.1, r. 2, s. 3. Division 2 scope for specified payments. -/
def aggregateTaxRateDivisionScope (archiveApplies : ArchivedVersionApplies) (localMunicipality coveredPaymentUnderSection210Or255 : Prop) : Prop :=
  archiveApplies ∧ (localMunicipality ∧ coveredPaymentUnderSection210Or255)

/-- F-2.1, r. 2, s. 4. Prior-year numerator and denominator with nearest millionth, half up. -/
def aggregateRateRoundedToSixDecimals (archiveApplies : ArchivedVersionApplies) (revenues taxableValues millionthsOfRate : Nat) : Prop :=
  archiveApplies ∧ (0 < taxableValues ∧ millionthsOfRate = (2 * revenues * 1000000 + taxableValues) / (2 * taxableValues))

/-- F-2.1, r. 2, s. 5. Principal roll-input branch for revenue. -/
def revenueRollInputSelection (archiveApplies : ArchivedVersionApplies) (averagingInEffect summaryValuesUsed adjustedValuesAtDepositUsed : Prop) : Prop :=
  archiveApplies ∧ (((¬ averagingInEffect) ∧ summaryValuesUsed) ∨ (averagingInEffect ∧ adjustedValuesAtDepositUsed))

/-- F-2.1, r. 2, s. 5.1. Adapted F-2.1 §261.5.6.1 cross-reference. -/
def revenueAdjustmentRuleApplies (archiveApplies : ArchivedVersionApplies) (establishingRevenueUnderSection5 : Prop) : Prop :=
  archiveApplies ∧ (establishingRevenueUnderSection5)

/-- F-2.1, r. 2, s. 5.2. Roll summary or averaging alternative. -/
def taxableValueInputSelection (archiveApplies : ArchivedVersionApplies) (averagingInEffect summaryRollValuesUsed valuesAtCollectionRollDepositUsed : Prop) : Prop :=
  archiveApplies ∧ (((¬ averagingInEffect) ∧ summaryRollValuesUsed) ∨ (averagingInEffect ∧ valuesAtCollectionRollDepositUsed))

/-- F-2.1, r. 2, s. 6. Ministerial payment subject to I-8.3 §57 and defined payment classes. -/
def ministerPaysCoveredCompensation (archiveApplies : ArchivedVersionApplies) (enumeratedPayment publicInfrastructureActExceptionApplies : Prop) : Prop :=
  archiveApplies ∧ (enumeratedPayment ∧ ¬ publicInfrastructureActExceptionApplies)

/-- F-2.1, r. 2, s. 7. Receipt cutoff following compensation period or roll alteration period. -/
def compensationDemandTimely (archiveApplies : ArchivedVersionApplies) (compliesWithActAndRegulation receivedByApplicableDecember31 : Prop) : Prop :=
  archiveApplies ∧ (compliesWithActAndRegulation ∧ receivedByApplicableDecember31)

/-- F-2.1, r. 2, s. 7.1. Summary stands in lieu of demand for covered immovables. -/
def rollSummarySubstitutesForPaymentDemand (archiveApplies : ArchivedVersionApplies) (precedingFiscalRollSummary compliesWithR13Section12 coveredImmovable : Prop) : Prop :=
  archiveApplies ∧ (precedingFiscalRollSummary ∧ compliesWithR13Section12 ∧ coveredImmovable)

/-- F-2.1, r. 2, s. 8. Later of June 10 and compliant-report deadline. -/
def section8PaymentDeadlineSelected (archiveApplies : ArchivedVersionApplies) (june10 sixtyDaysAfterCompliantReport chosenDate : Nat) : Prop :=
  archiveApplies ∧ (chosenDate = max june10 sixtyDaysAfterCompliantReport)

/-- F-2.1, r. 2, s. 13. Residual payment subdivision scope subject to alteration rules. -/
def otherCompensationSubdivisionApplies (archiveApplies : ArchivedVersionApplies) (notSubdivision1 subjectToSubdivision3 : Prop) : Prop :=
  archiveApplies ∧ (notSubdivision1 ∧ subjectToSubdivision3)

/-- F-2.1, r. 2, s. 14. Late receipt after March 2 branch, 90 or 100 days. -/
def laterDemandPaymentDeadlineDays (archiveApplies : ArchivedVersionApplies) (demandDollars daysAllowed : Nat) : Prop :=
  archiveApplies ∧ (daysAllowed = (if demandDollars < 3000 then 90 else 100))

/-- F-2.1, r. 2, s. 15. Annual payment minimum; single payee/payment grouping exceptions remain open. -/
def annualPaymentMeetsMinimum (archiveApplies : ArchivedVersionApplies) (dollars : Nat) : Prop :=
  archiveApplies ∧ (100 ≤ dollars)

/-- F-2.1, r. 2, s. 16. Minimum for adjustment across all covered other immovables. -/
def otherImmovableAdjustmentMeetsMinimum (archiveApplies : ArchivedVersionApplies) (aggregateDollars : Nat) : Prop :=
  archiveApplies ∧ (100 ≤ aggregateDollars)

/-- F-2.1, r. 2, s. 17. 150-day payment deadline after demand receipt. -/
def additionalCompensationPaidTimely (archiveApplies : ArchivedVersionApplies) (daysAfterReceipt : Nat) : Prop :=
  archiveApplies ∧ (daysAfterReceipt ≤ 150)

/-- F-2.1, r. 2, s. 18. 150-day refund deadline after sending demand. -/
def excessCompensationRefundedTimely (archiveApplies : ArchivedVersionApplies) (daysAfterSendingDemand : Nat) : Prop :=
  archiveApplies ∧ (daysAfterSendingDemand ≤ 150)

/-- F-2.1, r. 2, s. 19. Offset route and notice; full offset deadline, quantification and accrued interest remain open. -/
def paymentMayBeAdjustedForCompensation (archiveApplies : ArchivedVersionApplies) (eligiblePaymentAfterTrigger noticeSentTimely : Prop) : Prop :=
  archiveApplies ∧ (eligiblePaymentAfterTrigger ∧ noticeSentTimely)

/-- F-2.1, r. 2, s. 20. Direct settlement before the intended adjustment. -/
def directSettlementStillAllowed (archiveApplies : ArchivedVersionApplies) (section19AdjustmentDecision paymentNotYetAdjusted : Prop) : Prop :=
  archiveApplies ∧ (section19AdjustmentDecision ∧ paymentNotYetAdjusted)

/-- F-2.1, r. 2, s. 21. Interest from ordinary late payment deadline. -/
def lateOrdinaryPaymentBearsInterest (archiveApplies : ArchivedVersionApplies) (coveredSubdivisionOneOrTwoPayment unpaidAtPrescribedDeadline : Prop) : Prop :=
  archiveApplies ∧ (coveredSubdivisionOneOrTwoPayment ∧ unpaidAtPrescribedDeadline)

/-- F-2.1, r. 2, s. 22. Default adjustment interest timing. -/
def defaultAdjustmentInterestBeginsAtExpiry (archiveApplies : ArchivedVersionApplies) (coveredSubdivisionThreeAdjustment lateUnderSection17Or18 specialExceptionApplies : Prop) : Prop :=
  archiveApplies ∧ (coveredSubdivisionThreeAdjustment ∧ lateUnderSection17Or18 ∧ ¬ specialExceptionApplies)

/-- F-2.1, r. 2, s. 23. A-6.002 §28 rate cross-reference. -/
def interestRateSourceApplies (archiveApplies : ArchivedVersionApplies) (compensationInterest : Prop) : Prop :=
  archiveApplies ∧ (compensationInterest)

/-- F-2.1, r. 2, s. 24. Interest stops on issue of cheque discharging principal. -/
def interestStopsAtChequeIssue (archiveApplies : ArchivedVersionApplies) (coveredPayment principalPaidOffByCheque : Prop) : Prop :=
  archiveApplies ∧ (coveredPayment ∧ principalPaidOffByCheque)

/-- F-2.1, r. 2, s. 25. Continuing interest between offsets. -/
def interestContinuesOnPrincipalBetweenAdjustments (archiveApplies : ArchivedVersionApplies) (multipleSection19Adjustments principalRemains interestApplicable : Prop) : Prop :=
  archiveApplies ∧ (multipleSection19Adjustments ∧ principalRemains ∧ interestApplicable)

/-- F-2.1, r. 2, s. 26. No interest payable below $5. -/
def interestMeetsMinimum (archiveApplies : ArchivedVersionApplies) (dollars : Nat) : Prop :=
  archiveApplies ∧ (5 ≤ dollars)

/-- F-2.1, r. 2, s. 27. Rounds to whole dollars with the first decimal of at least five rounding up. -/
def wholeDollarRounding (archiveApplies : ArchivedVersionApplies) (amountCents roundedDollars : Nat) : Prop :=
  archiveApplies ∧ (roundedDollars = (amountCents + 50) / 100)

/-- F-2.1, r. 2, s. 28. 135% of supplied aggregate rate on prior-year non-taxable value. -/
def stateImmovableCompensationUsesRate (archiveApplies : ArchivedVersionApplies) (priorNonTaxableValue rateMillionths outputMillionthsOfDollar : Nat) : Prop :=
  archiveApplies ∧ (100 * outputMillionthsOfDollar = 135 * priorNonTaxableValue * rateMillionths)

/-- F-2.1, r. 2, s. 31. Ordinary application from fiscal year 1992. -/
def regulationOrdinaryFiscalYearScope (archiveApplies : ArchivedVersionApplies) (fiscalYear : Nat) : Prop :=
  archiveApplies ∧ (1992 ≤ fiscalYear)

/-- F-2.1, r. 2, s. 32. Revenue exclusion for 1992 rate. -/
def revenueExcludedFrom1992Rate (archiveApplies : ArchivedVersionApplies) (rateFor1992 revenueDerivedFromRewrittenProvisionUnderAct584 : Prop) : Prop :=
  archiveApplies ∧ (rateFor1992 ∧ revenueDerivedFromRewrittenProvisionUnderAct584)

/-- F-2.1, r. 2, s. 32.1. Ordinary 2009–2021 roll cohort and exception. -/
def weightedRateDivision2Transition (archiveApplies : ArchivedVersionApplies) (rollStartsWithFiscalYear : Prop) (fiscalYear : Nat) (section32_1SecondParagraphApplies : Prop) : Prop :=
  archiveApplies ∧ (rollStartsWithFiscalYear ∧ 2009 ≤ fiscalYear ∧ fiscalYear ≤ 2021 ∧ ¬ section32_1SecondParagraphApplies)

/-- F-2.1, r. 2, s. 32.2. Minister-set-rate branch. -/
def weightedRateMinisterRuleApplies (archiveApplies : ArchivedVersionApplies) (rollCohort2006To2008 ministerSetRateUnder2006Chapter31Section136 : Prop) : Prop :=
  archiveApplies ∧ (rollCohort2006To2008 ∧ ministerSetRateUnder2006Chapter31Section136)

/-- F-2.1, r. 2, s. 32.3. Quarter, half and three-quarter fractions for three eligible historical years. -/
def historicalWeightedRateFraction (archiveApplies : ArchivedVersionApplies) (yearOfApplicableRoll numerator denominator : Nat) : Prop :=
  archiveApplies ∧ (1 ≤ yearOfApplicableRoll ∧ yearOfApplicableRoll ≤ 3 ∧ numerator = yearOfApplicableRoll ∧ denominator = 4)

/-- F-2.1, r. 2, s. 32.4. Dates for 135% historical rule. -/
def stateHistoricalCompensationFiscalYear (archiveApplies : ArchivedVersionApplies) (fiscalYear : Nat) : Prop :=
  archiveApplies ∧ (2022 ≤ fiscalYear ∧ fiscalYear ≤ 2024)

/-- F-2.1, r. 2, s. 32.5. 2022–2024 100% and 82% substitutions for the listed paragraphs. -/
def historicalSection255Multiplier (archiveApplies : ArchivedVersionApplies) (fiscalYear paragraph multiplierPercent : Nat) : Prop :=
  archiveApplies ∧ (2022 ≤ fiscalYear ∧ fiscalYear ≤ 2024 ∧ (((paragraph = 2 ∨ paragraph = 3) ∧ multiplierPercent = 100) ∨ (paragraph = 4 ∧ multiplierPercent = 82)))

/-- F-2.1, r. 2, s. 32.6. §7.1 special commencement in 2024 for affected immovable or part. -/
def expandedRollSummaryDeemingApplies (archiveApplies : ArchivedVersionApplies) (taxabilityChangedUnderListedSection208Paragraph : Prop) (fiscalYear : Nat) : Prop :=
  archiveApplies ∧ (taxabilityChangedUnderListedSection208Paragraph ∧ 2024 ≤ fiscalYear)

end QuebecLaw.MunicipalTaxation.CompensationsRegulation
