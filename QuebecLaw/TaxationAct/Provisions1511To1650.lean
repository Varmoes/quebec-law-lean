namespace QuebecLaw.TaxationAct.Provisions1511To1650

/-- Verify the applicable pension plan, statutory edition, regulations and savings independently. -/
def inApplicableEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- I-3, s. 316. Non-arm’s-length income-right assignment attribution with exclusions. -/
def assignedIncomeAttributionGate (assignedBeforeYearEnd nonArmLength transfereeIncomeOtherwiseTaxpayerIncome propertyAlsoTransferred pensionPartition : Prop) : Prop :=
  assignedBeforeYearEnd ∧ nonArmLength ∧ transfereeIncomeOtherwiseTaxpayerIncome ∧ ¬ propertyAlsoTransferred ∧ ¬ pensionPartition

/-- I-3, s. 316.1. Threshold for income attribution from covered loans. -/
def relatedLoanAttributionThreshold (qualifyingIndividualOrBeneficiaryTrust loanOrIndebtedness coveredCreditor : Prop) : Prop :=
  qualifyingIndividualOrBeneficiaryTrust ∧ loanOrIndebtedness ∧ coveredCreditor

/-- I-3, s. 316.2. Interest-rate floor and timely interest payment in current and previous years. -/
def prescribedInterestAttributionException (actualRate prescribedRate armLengthRate : Nat) (currentYearPaidWithin30 allEarlierYearsPaidWithin30 : Prop) : Prop :=
  min prescribedRate armLengthRate ≤ actualRate ∧ currentYearPaidWithin30 ∧ allEarlierYearsPaidWithin30

/-- I-3, s. 316.3. Threshold for attribution following repayment using substituted property. -/
def replacementLoanAttributionThreshold (propertyUsedToRepay acquisitionEnabledByCoveredDebt : Prop) : Prop :=
  propertyUsedToRepay ∧ acquisitionEnabledByCoveredDebt

/-- I-3, s. 316.4. Historical qualified investment threshold for special attribution treatment. -/
def qualifiedInvestmentAttributionGate (investmentDate : Nat) (qualifiedInvestment eligibleInvestmentCompany : Prop) : Prop :=
  19900426 < investmentDate ∧ qualifiedInvestment ∧ eligibleInvestmentCompany

/-- I-3, s. 316.5. Attribution chapter excludes split-income amounts. -/
def splitIncomeChapterExcluded (includedInIndividualSplitIncome : Prop) : Prop :=
  includedInIndividualSplitIncome

/-- I-3, s. 317. Ordinary pension benefit included in income. -/
def pensionIncomeInclusionGate (amountReceivedAsPensionBenefit : Prop) : Prop :=
  amountReceivedAsPensionBenefit

/-- I-3, s. 317.1. Section 317 exclusion where federal section 146(21) applies. -/
def pensionIncomeFederalExclusion (federal146_21PreventsIncomeInclusion : Prop) : Prop :=
  federal146_21PreventsIncomeInclusion

/-- I-3, s. 317.2. Includes amount in contributor’s succession in payment year. -/
def pensionAmountIncludedInSuccession (coveredAmountUnder317SecondParagraphC : Prop) : Prop :=
  coveredAmountUnder317SecondParagraphC

/-- I-3, s. 317.3. Foreign retirement deemed distribution threshold. -/
def foreignRetirementDeemedDistributionThreshold (deemedDistributedUnderEstablishmentCountryTaxLaw : Prop) : Prop :=
  deemedDistributedUnderEstablishmentCountryTaxLaw

/-- I-3, s. 318. Threshold for historical plan payment treatment. -/
def legacyRetirementPaymentThreshold (taxpayerContributed investmentIncomePreviouslyExemptUnderWarTaxAct : Prop) : Prop :=
  taxpayerContributed ∧ investmentIncomePreviouslyExemptUnderWarTaxAct

/-- I-3, s. 319. Limits section 318 to reasonably allocable contributory part. -/
def partialContributionPaymentThreshold (section318Applies partlyContributedForPaymentPeriod : Prop) : Prop :=
  section318Applies ∧ partlyContributedForPaymentPeriod

/-- I-3, s. 320. Historical section 320 allowance threshold above $300. -/
def historicRetirementContributionThreshold (contributionDollars : Nat) (withinStatutoryDates servicesWhileNoncontributor : Prop) : Prop :=
  300 < contributionDollars ∧ withinStatutoryDates ∧ servicesWhileNoncontributor

/-- I-3, s. 321. Survivor income inclusion limited to portion deceased would have included. -/
def deathPaymentIncomeParity (deceasedWouldIncludeAmountUnderChapter : Prop) : Prop :=
  deceasedWouldIncludeAmountUnderChapter

/-- I-3, s. 322. Separate historical annuity caps before coordination. -/
def historicAnnuityDeductionCap (qualifiedPre1932Reserve laterQualifiedReserve : Nat) : Nat × Nat :=
  (min 5000 qualifiedPre1932Reserve, min 1200 laterQualifiedReserve)

/-- I-3, s. 323. Second historical deduction unavailable if first reaches $1,200. -/
def secondAnnuityDeductionGate (bothDeductionsAvailable : Prop) (firstDeduction : Nat) : Prop :=
  bothDeductionsAvailable ∧ firstDeduction < 1200

/-- I-3, s. 324. Net payment base before computing capital element. -/
def annuityNetForCapitalElement (grossPayments allowableDeductions : Nat) : Nat :=
  grossPayments - allowableDeductions

/-- I-3, s. 325. Spouses may compute and allocate as a single annuity holder. -/
def spousesCombinedAnnuityOption (bothReceivedQualifyingDeductibleAnnuities : Prop) : Prop :=
  bothReceivedQualifyingDeductibleAnnuities

/-- I-3, s. 326. Registered pension receipts excluded from annuity chapter. -/
def registeredPensionAnnuityChapterExcluded (receivedFromRegisteredPensionPlan : Prop) : Prop :=
  receivedFromRegisteredPensionPlan

/-- I-3, s. 327. Deems annuity increased after specified date for chapter. -/
def historicAnnuityIncreaseDeeming (increasedContractAmountAfterJune24_1940 : Prop) : Prop :=
  increasedContractAmountAfterJune24_1940

/-- I-3, s. 330. Net excess component of foreign resource income inclusion. -/
def foreignResourceProceedsNet (receivablePortion statutoryDeductions : Int) : Int :=
  receivablePortion - statutoryDeductions

/-- I-3, s. 330.1. Threshold for allocation of foreign resource disposition amount to member. -/
def foreignResourcePartnershipShareThreshold (memberOfCoveredPartnership disposedForeignResourceProperty : Prop) : Prop :=
  memberOfCoveredPartnership ∧ disposedForeignResourceProperty

/-- I-3, s. 332.1. Exact paragraph (a) inclusion ratio of one-third times stated percentage. -/
def historicalReceivableInclusionRatio (inclusion receivable statedPercent : Nat) : Prop :=
  300 * inclusion = receivable * statedPercent

/-- I-3, s. 332.1.1. Temporal threshold for paragraph (a) category of qualifying receivables. -/
def historicalResourceReceivableDateGate (date : Nat) : Prop :=
  19831231 < date

/-- I-3, s. 332.2. Lesser-of cap for covered dispositions. -/
def resourceDispositionInclusionCap (capitalCost statutoryOtherAmount : Nat) : Nat :=
  min capitalCost statutoryOtherAmount

/-- I-3, s. 332.3. Ordinary 100/50/0 percentage schedule. -/
def ordinaryHistoricResourcePercentage (eventDate : Nat) : Nat :=
  if eventDate < 19880701 then 100 else if eventDate < 19900101 then 50 else 0

/-- I-3, s. 332.4. Threshold for transitional stated percentage exception. -/
def special1989PercentageTransitionGate (within60DaysAfterDec31_1989 qualifyingEarlierPropertyConsideration : Prop) : Prop :=
  within60DaysAfterDec31_1989 ∧ qualifyingEarlierPropertyConsideration

/-- I-3, s. 333. Uses cross-referenced meanings for resource chapter. -/
def resourceDefinitionsIncorporated (proceedsOfDispositionTerm otherImportedResourceTerm : Prop) : Prop :=
  proceedsOfDispositionTerm ∨ otherImportedResourceTerm

/-- I-3, s. 333.1. Threshold for elected resource proceeds deduction. -/
def resourceInsuranceProceedsElectionGate (deemedProceedsUnder280 qualifyingCanadianResourceProperty statutoryElection : Prop) : Prop :=
  deemedProceedsUnder280 ∧ qualifyingCanadianResourceProperty ∧ statutoryElection

/-- I-3, s. 333.2. Excess of earlier deduction over qualifying expense aggregate included in election year. -/
def electedResourceDeductionRecapture (deducted determinedExpenseAggregate : Int) : Int :=
  deducted - determinedExpenseAggregate

/-- I-3, s. 333.3. Deems specified expenses not to be resource expenses apart from exceptions. -/
def resourceExpenseDeemedExcluded (expensesReferredToIn333_2 exceptionApplies : Prop) : Prop :=
  expensesReferredToIn333_2 ∧ ¬ exceptionApplies

/-- I-3, s. 333.4. Defines eligible corporation of taxpayer for restrictive covenants. -/
def eligibleCovenantCorporationDefinition (taxableCanadianCorporation taxpayerHoldsDirectOrIndirectShares : Prop) : Prop :=
  taxableCanadianCorporation ∧ taxpayerHoldsDirectOrIndirectShares

/-- I-3, s. 333.5. Aggregate qualified restrictive covenant amounts in income. -/
def covenantAmountsIncomeAggregate (coveredReceivedOrReceivableAmounts : List Nat) : Nat :=
  coveredReceivedOrReceivableAmounts.sum

/-- I-3, s. 333.6. Section 333.5 disapplied for statutory exception routes. -/
def restrictiveCovenantIncomeException (coveredRestrictiveCovenant qualifyingException : Prop) : Prop :=
  coveredRestrictiveCovenant ∧ qualifyingException

/-- I-3, s. 333.7. Purchaser covenant amount treated as wages in employment inclusion branch. -/
def purchaserCovenantWagesDeeming (employeeIncomeRequiredUnder32To47_17 : Prop) : Prop :=
  employeeIncomeRequiredUnder32To47_17

/-- I-3, s. 333.8. Section 421 deeming exception for qualifying individual covenant. -/
def individualCovenantSection421Exception (individualVendor eligiblePurchaser allSection333_8Conditions : Prop) : Prop :=
  individualVendor ∧ eligiblePurchaser ∧ allSection333_8Conditions

/-- I-3, s. 333.9. Section 421 exception for qualifying vendor covenant subject to section 333.12. -/
def vendorCovenantSection421Exception (coveredVendor eligiblePurchaser allSection333_9Conditions exclusion333_12 : Prop) : Prop :=
  coveredVendor ∧ eligiblePurchaser ∧ allSection333_9Conditions ∧ ¬ exclusion333_12

/-- I-3, s. 333.10. Additional restriction on specified branches of section 333.9. -/
def covenantConsiderationCondition (qualifying333_9Branch properlyAttributedConsideration : Prop) : Prop :=
  qualifying333_9Branch ∧ properlyAttributedConsideration

/-- I-3, s. 333.11. Disapplies section 333.6(c) for otherwise sourced income. -/
def covenantSourceIncomeCarveout (otherwiseOfficeEmploymentBusinessOrPropertyIncome : Prop) : Prop :=
  otherwiseOfficeEmploymentBusinessOrPropertyIncome

/-- I-3, s. 333.12. Section 333.9 unavailable where nonapplication of section 421 produces specified result. -/
def section333_9RecaptureException (nonapplication421CausesListedStatutoryResult : Prop) : Prop :=
  nonapplication421CausesListedStatutoryResult

/-- I-3, s. 333.13. Adds section 333.8(f) amount to qualifying vendor proceeds. -/
def covenantVendorProceedsAdjustment (ordinaryProceeds deemedAddedAmount : Nat) : Nat :=
  ordinaryProceeds + deemedAddedAmount

/-- I-3, s. 333.14. Section 270 disapplied to restrictive covenant consideration. -/
def restrictiveCovenantSection270Excluded (considerationForRestrictiveCovenant : Prop) : Prop :=
  considerationForRestrictiveCovenant

/-- I-3, s. 334. Allows statutory title deductions in computing annual income. -/
def titleDeductionAuthority (amountProvidedInTitle : Prop) : Prop :=
  amountProvidedInTitle

/-- I-3, s. 335. Threshold for modified section 358.0.1 reading. -/
def absenceFromCanadaDeductionModification (absentFromCanada residentQuebec chapterIX_0_1Applies : Prop) : Prop :=
  absentFromCanada ∧ residentQuebec ∧ chapterIX_0_1Applies

/-- I-3, s. 336. Identifies amounts in enumerated general deductions. -/
def listedGeneralDeductionThreshold (qualifyingAmountUnderAnOperativeParagraph : Prop) : Prop :=
  qualifyingAmountUnderAnOperativeParagraph

/-- I-3, s. 336.0.2. Child support classification excludes identified solely adult support. -/
def childSupportDefinitionGate (supportAmount expresslyOnlyEligibleAdultSupport : Prop) : Prop :=
  supportAmount ∧ ¬ expresslyOnlyEligibleAdultSupport

/-- I-3, s. 336.0.3. Exact support deduction formula for qualified per-person amounts. -/
def supportDeductionDifference (eligiblePaid childSupportPayable priorDeductions : Int) : Int :=
  eligiblePaid - (childSupportPayable + priorDeductions)

/-- I-3, s. 336.0.4. Timing and legal-order threshold for repayment deduction. -/
def repaymentDeductionThreshold (competentTribunalOrderedRepayment paidInCurrentOrPreviousTwoYears : Prop) : Prop :=
  competentTribunalOrderedRepayment ∧ paidInCurrentOrPreviousTwoYears

/-- I-3, s. 336.0.5. Qualified unreimbursed legal expense deduction threshold. -/
def supportExpensesDeductionThreshold (paidQualifyingJudicialOrExtrajudicialExpenses reimbursedOrEntitledToReimbursement : Prop) : Prop :=
  paidQualifyingJudicialOrExtrajudicialExpenses ∧ ¬ reimbursedOrEntitledToReimbursement

/-- I-3, s. 336.0.6. Payment through statutory support order or agreement considered for section 336.0.3. -/
def supportOrderThirdPartyPaymentThreshold (orderOrAgreement paymentToOrForCoveredPerson : Prop) : Prop :=
  orderOrAgreement ∧ paymentToOrForCoveredPerson

/-- I-3, s. 336.0.7. Reimbursed amount deemed payable, paid and received in reimbursement year. -/
def ministerSupportReimbursementDeeming (qualifyingCourtOrder ministerPaidOtherwiseThanCollectedFunds taxpayerReimbursedMinisterInYear : Prop) : Prop :=
  qualifyingCourtOrder ∧ ministerPaidOtherwiseThanCollectedFunds ∧ taxpayerReimbursedMinisterInYear

/-- I-3, s. 336.0.8. Order or agreement threshold for third-party payment deeming. -/
def agreementRelatedDeemingThreshold (orderAgreementOrVariation qualifyingBeneficiaryPayment : Prop) : Prop :=
  orderAgreementOrVariation ∧ qualifyingBeneficiaryPayment

/-- I-3, s. 336.1. Threshold for qualifying expenses deemed support. -/
def expenseDeemedSupportThreshold (notAlreadySupport competentOrderOrWrittenAgreement qualifiesByExpenseYear : Prop) : Prop :=
  notAlreadySupport ∧ (competentOrderOrWrittenAgreement ∧ qualifiesByExpenseYear)

/-- I-3, s. 336.2. Excludes expenditure on household where taxpayer resides. -/
def domesticEstablishmentExpenseExcluded (expenditureForEstablishmentWhereTaxpayerResides : Prop) : Prop :=
  expenditureForEstablishmentWhereTaxpayerResides

/-- I-3, s. 336.3. Net statutory amount for acquisition/improvement-related expenses. -/
def qualifyingAcquisitionExpenseExcess (statutoryAcquisitionAggregate statutoryReduction : Int) : Int :=
  statutoryAcquisitionAggregate - statutoryReduction

/-- I-3, s. 336.4. Qualifying previously paid amount treated as paid under later instrument. -/
def priorPaymentDeemedUnderNewOrder (newAgreementOrTribunalOrder priorPaymentCurrentOrPreviousYear expresslyRecognized : Prop) : Prop :=
  newAgreementOrTribunalOrder ∧ priorPaymentCurrentOrPreviousYear ∧ expresslyRecognized

/-- I-3, s. 336.5. Scope threshold for loss and investment-expense limitation definitions. -/
def investmentExpenseClassification (listedInvestmentExpense componentQualifies : Prop) : Prop :=
  listedInvestmentExpense ∧ componentQualifies

/-- I-3, s. 336.5.1. Includes specified Canadian exploration expenses in computational reference. -/
def specifiedExplorationExpenseThreshold (canadianExplorationExpense qualifiesReferenced395 : Prop) : Prop :=
  canadianExplorationExpense ∧ qualifiesReferenced395

/-- I-3, s. 336.6. Ordinary positive cap on deduction of qualifying unused amounts. -/
def ordinaryInvestmentExpenseCarryCap (investmentIncome currentTotalInvestmentExpense : Nat) : Nat :=
  investmentIncome - currentTotalInvestmentExpense

/-- I-3, s. 336.7. Earlier unused portions used first and later claim needs remaining amount. -/
def unusedInvestmentExpenseOrdering (earlierUnusedPortionsDeducted remainingUnused priorDeductionsQualified : Prop) : Prop :=
  earlierUnusedPortionsDeducted ∧ remainingUnused ∧ priorDeductionsQualified

/-- I-3, s. 336.8. Aggregate eligible retirement income from qualified amounts. -/
def retirementIncomeEligibleTotal (qualifyingIncomeAmounts : List Nat) : Nat :=
  qualifyingIncomeAmounts.sum

/-- I-3, s. 336.9. Interprovincial residence threshold for modified splitting provisions. -/
def outOfQuebecRetirementSplitModification (eligibleTransferorTransferee eitherCanadianResidentOutsideQuebecAtYearEnd : Prop) : Prop :=
  eligibleTransferorTransferee ∧ eitherCanadianResidentOutsideQuebecAtYearEnd

/-- I-3, s. 336.10. Deems tax-exempt individual ineligible spouse for splitting. -/
def taxExemptSpouseExcluded (exemptUnderCoveredProvisions : Prop) : Prop :=
  exemptUnderCoveredProvisions

/-- I-3, s. 336.11. Transferor deduction limited to ordinary required return in death year. -/
def transferorDeductionGate (transferor eligibleSplitAmount diedInYear ordinaryReturn : Prop) : Prop :=
  transferor ∧ eligibleSplitAmount ∧ (diedInYear → ordinaryReturn)

/-- I-3, s. 336.12. Applies credit coordination rules on joint retirement income election. -/
def retirementSplitCreditCoordination (validJointElection : Prop) : Prop :=
  validJointElection

/-- I-3, s. 336.13. False-declaration invalidity, except specified cross-border election. -/
def jointRetirementElectionInvalid (ministerEstablishesFalseDeclaration knowinglyOrGrossNegligence excludedCrossBorderElection : Prop) : Prop :=
  ministerEstablishesFalseDeclaration ∧ knowinglyOrGrossNegligence ∧ ¬ excludedCrossBorderElection

/-- I-3, s. 339. Other deductions include amounts authorized under cross-referenced rules. -/
def listedOtherDeductionGate (deductibleUnderListedTitleOrSection : Prop) : Prop :=
  deductibleUnderListedTitleOrSection

/-- I-3, s. 339.0.1. Business-related contribution excluded from section 339(j) aggregate where listed. -/
def businessContributionExcludedFromAggregate (coveredContribution payableInRelationToBusiness : Prop) : Prop :=
  coveredContribution ∧ payableInRelationToBusiness

/-- I-3, s. 339.5. Pre-1991 year-end threshold for first voluntary-contribution annuity branch. -/
def historicAnnuityDeductionBefore1991 (taxationYearEndDate : Nat) : Prop :=
  taxationYearEndDate < 19910101

/-- I-3, s. 339.6. Net balance of annuitized voluntary contributions. -/
def annuitizedVoluntaryBalance (statutoryContributionAggregate statutoryReductions : Int) : Int :=
  statutoryContributionAggregate - statutoryReductions

/-- I-3, s. 342. Income-averaging annuity deduction timing and residence threshold. -/
def incomeAveragingAnnuityTiming (individualResidentCanada paysInYearOrWithin60Days appliesContractConditions : Prop) : Prop :=
  individualResidentCanada ∧ paysInYearOrWithin60Days ∧ appliesContractConditions

/-- I-3, s. 343. Single-payment and contract conditions for section 342. -/
def incomeAveragingContractGate (singleQualifyingPayment compliantContract : Prop) : Prop :=
  singleQualifyingPayment ∧ compliantContract

/-- I-3, s. 344. Computes paragraph (a) component of deduction ceiling. -/
def ordinaryIncomeAveragingCapComponents (qualifying345Amount deductions339 excessOtherAmount : Int) : Int :=
  qualifying345Amount - deductions339 + excessOtherAmount

/-- I-3, s. 345. Threshold for pension-plan payment category used in annuity limit. -/
def qualifyingPensionSinglePaymentThreshold (singlePaymentDuringYear receivedUnderPensionOnDeathWithdrawalOrRetirement : Prop) : Prop :=
  singlePaymentDuringYear ∧ receivedUnderPensionOnDeathWithdrawalOrRetirement

/-- I-3, s. 346. Triggers deemed proceeds on cessation outside an actual contract disposition. -/
def incomeAveragingContractLosesQualification (ceasesToQualify changeNotActualDispositionOrCancellation : Prop) : Prop :=
  ceasesToQualify ∧ changeNotActualDispositionOrCancellation

/-- I-3, s. 346.0.1. Recognized artist annuity purchase deduction available only before 2026 under section 346.0.1. -/
def artistAnnuityDeductionSunset (recognizedArtist paysInYearOrWithin60Days : Prop) (taxYear : Nat) : Prop :=
  recognizedArtist ∧ paysInYearOrWithin60Days ∧ taxYear < 2026

/-- I-3, s. 346.0.2. Minister-approved standard contract consistency required. -/
def artistAnnuityContractStandardGate (consistentWithApprovedStandardContract : Prop) : Prop :=
  consistentWithApprovedStandardContract

/-- I-3, s. 346.0.3. Issuer authorization threshold requiring submitted standard contract. -/
def artistAnnuityIssuerAuthorizationThreshold (submittedStandardContractForApproval otherRequiredConditions : Prop) : Prop :=
  submittedStandardContractForApproval ∧ otherRequiredConditions

/-- I-3, s. 346.0.4. Threshold for treatment of post-death payment of already-entitled annuity amount. -/
def artistAnnuityPostDeathPaymentGate (entitledBeforeDeath paidAfterDeathUnderArtistContract : Prop) : Prop :=
  entitledBeforeDeath ∧ paidAfterDeathUnderArtistContract

/-- I-3, s. 346.1. Five times the statutory individual deduction ceiling. -/
def debtForgivenessIndividualDeductionScaledCap (aAmount bAmount statutoryIncome : Int) : Int :=
  5 * (aAmount + bAmount) - (max statutoryIncome 40000 - 40000)

/-- I-3, s. 346.2. Lesser-of form for corporate deduction. -/
def corporateDebtForgivenessDeductionCap (firstAmount secondAmount : Nat) : Nat :=
  min firstAmount secondAmount

/-- I-3, s. 346.3. Integrity rule excludes section 346.2 in qualifying transaction or debt case. -/
def corporateDeductionIntegrityThreshold (transferOrDebtInFinalTwelveMonths proscribedPurposeReasonablyInferred : Prop) : Prop :=
  transferOrDebtInFinalTwelveMonths ∧ proscribedPurposeReasonablyInferred

/-- I-3, s. 346.4. Taxpayer categories for debt-forgiveness reserve. -/
def nonindividualDebtForgivenessReserveThreshold (residentCorporationOrTrust qualifyingNonresidentFixedBusinessPlace : Prop) : Prop :=
  residentCorporationOrTrust ∨ qualifyingNonresidentFixedBusinessPlace

/-- I-3, s. 348. Individual deduction of eligible moving expenses not paid on own behalf. -/
def movingExpenseDeductionThreshold (paidByIndividual qualifyingRelocation notPaidOnBehalf : Prop) : Prop :=
  paidByIndividual ∧ qualifyingRelocation ∧ notPaidOnBehalf

/-- I-3, s. 349. Section 348 can apply using modified eligible-relocation definition. -/
def specialRelocationDeductionGate (wouldQualifyAfterModifiedRelocationDefinition : Prop) : Prop :=
  wouldQualifyAfterModifiedRelocationDefinition

/-- I-3, s. 349.1. Minimum 40 kilometre improvement in distance to new work location. -/
def relocationDistanceGate (oldDistanceKm newDistanceKm : Nat) : Prop :=
  newDistanceKm + 40 ≤ oldDistanceKm

/-- I-3, s. 350. Eligible travel includes reasonable meals and lodging during household move. -/
def movingTravelCostCategory (qualifyingHouseholdMoveTravelCosts : Prop) : Prop :=
  qualifyingHouseholdMoveTravelCosts

/-- I-3, s. 350.0.1. Aggregates employer travel benefit components for trip. -/
def employerProvidedTravelBenefitTotal (assistance otherQualifiedComponents : Nat) : Nat :=
  assistance + otherQualifiedComponents

/-- I-3, s. 350.1. At least six consecutive months’ residence in covered area. -/
def northernQualifyingResidenceThreshold (inCoveredArea : Prop) (consecutiveMonths : Nat) : Prop :=
  inCoveredArea ∧ 6 ≤ consecutiveMonths

/-- I-3, s. 350.2. Residence component applies a 20% income cap. -/
def northernResidenceIncomeCapRatio (allowedResidenceDeduction taxpayerIncome : Nat) : Prop :=
  100 * allowedResidenceDeduction ≤ 20 * taxpayerIncome

/-- I-3, s. 350.3. Two-trip aggregate cap excluding qualifying medically necessary travel outside locality. -/
def nonmedicalTravelLimit (nonmedicalQualifyingTrips : Nat) : Prop :=
  nonmedicalQualifyingTrips ≤ 2

/-- I-3, s. 350.3.1. Threshold for including eligible trip amount in component B. -/
def northernTravelBenefitComponentGate (eligibleTripAmountForArea : Prop) : Prop :=
  eligibleTripAmountForArea

/-- I-3, s. 350.3.2. Special rule if all referenced employer-benefit trip amounts are nil. -/
def nilEmployerTravelClaimsRuleThreshold (allRelevantRegulatoryEmployerBenefitValuesNil : Prop) : Prop :=
  allRelevantRegulatoryEmployerBenefitValuesNil

/-- I-3, s. 350.3.3. Coordinates travel amounts already claimed in respect of trip. -/
def claimedEmployerTravelBenefitCoordination (amountPreviouslyClaimedUnder350_2R4 forSameTripAndIndividual : Prop) : Prop :=
  amountPreviouslyClaimedUnder350_2R4 ∧ forSameTripAndIndividual

/-- I-3, s. 350.4. Net statutory ceiling component for residence deduction. -/
def northernResidenceRemainingLivingCosts (eligibleAggregate relevantExcludedAmounts : Int) : Int :=
  eligibleAggregate - relevantExcludedAmounts

/-- I-3, s. 350.5. One-area-per-day residence deeming. -/
def oneNorthernAreaPerDay (countsOfAreasForDay : Nat) : Prop :=
  countsOfAreasForDay ≤ 1

/-- I-3, s. 350.6. Covered-worker threshold for adjustment to northern deduction. -/
def foreignWorkerNorthernAdjustmentThreshold (qualifyingForeignResearcherExpertOrOtherCoveredWorker : Prop) : Prop :=
  qualifyingForeignResearcherExpertOrOtherCoveredWorker

/-- I-3, s. 358.0.1. Special student deduction form and return requirements. -/
def studentDeductionReturnThreshold (prescribedFormWithApplicableReturn excludedReturn : Prop) : Prop :=
  prescribedFormWithApplicableReturn ∧ ¬ excludedReturn

/-- I-3, s. 358.0.1.1. Temporary modified student rule for taxation years 2020 and 2021. -/
def pandemicStudentRuleYears (year : Nat) : Prop :=
  year = 2020 ∨ year = 2021

/-- I-3, s. 358.0.2. Eligibility threshold for educational institution under section 358.0.1. -/
def qualifyingEducationalInstitutionThreshold (designatedDomesticInstitution qualifyingForeignInstitution : Prop) : Prop :=
  designatedDomesticInstitution ∨ qualifyingForeignInstitution

/-- I-3, s. 358.0.3. Exact dual cap of $1,000 and 6% of qualifying income. -/
def specifiedIncomeDeductionCapRatio (deduction qualifyingIncomeAggregate : Nat) : Prop :=
  deduction ≤ 1000 ∧ 100 * deduction ≤ 6 * qualifyingIncomeAggregate

/-- I-3, s. 358.0.4. Deduction cap for eligible included indemnity. -/
def clinicalTrialIndemnityDeduction (qualifyingIndemnityIncludedInIncome : Nat) : Nat :=
  min 1500 qualifyingIndemnityIncludedInIncome

end QuebecLaw.TaxationAct.Provisions1511To1650
