import Std.Internal.Rat

namespace QuebecLaw.TaxationAct.Provisions3011To3210

open Std.Internal

/-- The caller verifies the edition and any governing transitional rules for the facts. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

private def smaller (a b : Rat) : Rat := if a < b then a else b

/-- I-3, s. 726.17. Identifies purpose-based restriction on eligible gain deductions. -/
def capitalDeductionPurposeRestriction (law : Applicability)
    (coveredShareActivity primaryStatutoryPurpose : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredShareActivity ∧ primaryStatutoryPurpose)

/-- I-3, s. 726.19.1. Identifies later-year inclusion under section 234. -/
def priorGainIncomeInclusionGateway (law : Applicability)
    (incomeInclusionUnder234Paragraph2 relatesToCoveredAmount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (incomeInclusionUnder234Paragraph2 ∧ relatesToCoveredAmount)

/-- I-3, s. 726.20. Classifies an income excess attributable to a residence period. -/
def residencePeriodExcess (law : Applicability)
    (periodResidentThroughout section28bExcess : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (periodResidentThroughout ∧ section28bExcess)

/-- I-3, s. 726.20.1. Identifies resource disposition gain covered by definition. -/
def eligibleResourceGainGateway (law : Applicability)
    (individual taxableCapitalGainFromResourceProperty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ taxableCapitalGainFromResourceProperty)

/-- I-3, s. 726.20.2. Ordinary claimant and residency conditions. -/
def residentResourceGainDeduction (law : Applicability)
    (individual trust residentCanadaThroughoutYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ ¬ trust ∧ residentCanadaThroughoutYear)

/-- I-3, s. 726.20.3. Identifies incorporated provisions by section 726 suffix. -/
def applicableModifiedCapitalGainRules (law : Applicability)
    (suffix : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (suffix = 10 ∨ suffix = 11 ∨ suffix = 12 ∨ suffix = 13 ∨ suffix = 17 ∨ suffix = 20)

/-- I-3, s. 726.20.4. Deems specified references to include this title. -/
def expandedTitleReferenceGate (law : Applicability)
    (sourceSectionIncludesTitleVI5Or7266To72620 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (sourceSectionIncludesTitleVI5Or7266To72620)

/-- I-3, s. 726.26. Identifies qualifying artist under incorporated law. -/
def professionalArtistDeductionGateway (law : Applicability)
    (artistUnderProfessionalStatusAct : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (artistUnderProfessionalStatusAct)

/-- I-3, s. 726.27. Requires certificate for cooperative or federation status. -/
def qualifiedCooperativeCertificationGate (law : Applicability)
    (cooperativeOrFederation qualificationCertificateForYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (cooperativeOrFederation ∧ qualificationCertificateForYear)

/-- I-3, s. 726.27.1. Allocates pre-2026 preferred-share patronage dividend by agreed proportion. -/
def partnershipPatronageDividendAllocation (law : Applicability)
    (memberAtFiscalEnd preferredShareDividend : Prop)
    (date : Nat)
    (share dividend allocated : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (memberAtFiscalEnd ∧ preferredShareDividend ∧ date < 20260101 ∧ allocated = share * dividend)

/-- I-3, s. 726.28. Deducts eligible patronage dividends with prescribed return attachment. -/
def qualifiedPatronageDividendDeduction (law : Applicability)
    (prescribedFormEnclosed : Prop)
    (qualifiedDividends deduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (prescribedFormEnclosed ∧ deduction = qualifiedDividends)

/-- I-3, s. 726.29. Includes previously deducted dividend on covered disposal of related shares. -/
def patronageDividendRecapture (law : Applicability)
    (coveredPreferredShareDisposed : Prop)
    (priorDeduction incomeInclusion : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredPreferredShareDisposed ∧ incomeInclusion = priorDeduction)

/-- I-3, s. 726.38. Identifies eligible individual by Québec year-end residence. -/
def eligibleIndividualQuebecResidence (law : Applicability)
    (individual quebecResidentAtYearEnd : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ quebecResidentAtYearEnd)

/-- I-3, s. 726.39. Identifies nonassociated corporation branch. -/
def standaloneCorporatePaidUpCapitalGate (law : Applicability)
    (corporation associatedWithOtherCorporation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ ¬ associatedWithOtherCorporation)

/-- I-3, s. 726.40. Identifies interposed partnership structures. -/
def interposedPartnershipGateway (law : Applicability)
    (oneOrMorePartnershipsInterposed : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (oneOrMorePartnershipsInterposed)

/-- I-3, s. 726.41. Disapplies section 726.40 where the Minister finds the statutory condition. -/
def interposedPartnershipException (law : Applicability)
    (ministerOpinionMeetsException : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerOpinionMeetsException)

/-- I-3, s. 726.42. Models pre-2026 deduction, eligibility and lesser of $170,000 and 85 percent of classified net amount. -/
def forestProducerDeductionLimit (law : Applicability)
    (eligible certifiedPrivateForestProducerOrPartner filedRequiredDocuments : Prop)
    (yearEnd : Nat)
    (netStatutoryAmount deduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligible ∧ certifiedPrivateForestProducerOrPartner ∧ filedRequiredDocuments ∧ yearEnd < 20260101 ∧ deduction ≤ smaller 170000 (85/100 * netStatutoryAmount))

/-- I-3, s. 726.43. Identifies deduction subject to ordinary recapture. -/
def forestProducerOrdinaryRecaptureGate (law : Applicability)
    (deductedUnder72642 attributableToCoveredIncome : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deductedUnder72642 ∧ attributableToCoveredIncome)

/-- I-3, s. 726.43.1. Identifies deduction subject to alternate recapture. -/
def forestProducerAlternateRecaptureGate (law : Applicability)
    (deductedUnder72642 attributableToAlternateCoveredIncome : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deductedUnder72642 ∧ attributableToAlternateCoveredIncome)

/-- I-3, s. 726.43.2. Identifies amount subject to special recapture adjustment. -/
def forestRecaptureAdjustmentGate (law : Applicability)
    (amountUnder72643Or726431 relatedToTaxationYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (amountUnder72643Or726431 ∧ relatedToTaxationYear)

/-- I-3, s. 726.44. Identifies individual leaving Québec's residence class. -/
def forestProducerRelocationGate (law : Applicability)
    (individual claimedForestDeduction nonQuebecCanadianResidence : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ claimedForestDeduction ∧ nonQuebecCanadianResidence)

/-- I-3, s. 727. Models ordinary 7, 10 or 20 prior years and three following years for classified loss periods. -/
def ordinaryNonCapitalLossWindow (law : Applicability)
    (lossEndDate yearsEarlierLoss yearsLaterLoss : Nat)
    (ordinaryBand : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ordinaryBand ∧ ((yearsEarlierLoss ≤ (if lossEndDate < 20040323 then 7 else if lossEndDate < 20060101 then 10 else 20) ∧ yearsLaterLoss = 0) ∨ (yearsEarlierLoss = 0 ∧ yearsLaterLoss ≤ 3)))

/-- I-3, s. 727.1. Identifies relevant employee life and health trust loss class. -/
def employeeLifeHealthTrustLossRestriction (law : Applicability)
    (trustWasEmployeeLifeAndHealthTrust taxYearLoss : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustWasEmployeeLifeAndHealthTrust ∧ taxYearLoss)

/-- I-3, s. 728. Computes loss as excess of defined amount over offsets. -/
def nonCapitalLossDifference (law : Applicability)
    (gross offsets loss : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (loss = gross - offsets)

/-- I-3, s. 728.0.1. Models difference of classified loss aggregate and statutory offset. -/
def nonCapitalLossComponentDifference (law : Applicability)
    (incomeSourceLosses otherOffset lossAmount : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (lossAmount = incomeSourceLosses - otherOffset)

/-- I-3, s. 728.0.2. Identifies special corporate loss definition after June 1988. -/
def postJune1988CorporateLossRule (law : Applicability)
    (corporation : Prop)
    (yearEndDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ 19880630 < yearEndDate)

/-- I-3, s. 728.0.3. Identifies historic pre-July corporate loss branch. -/
def preJuly1988CorporateLossRule (law : Applicability)
    (corporation : Prop)
    (yearEndDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ yearEndDate < 19880701)

/-- I-3, s. 728.0.4. Identifies deductions governed by historical priority rules. -/
def preJuly1988DeductionPriorityGate (law : Applicability)
    (corporation deductibleLoss : Prop)
    (yearEndDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ deductibleLoss ∧ yearEndDate < 19880701)

/-- I-3, s. 728.0.5. Caps deduction by earlier expenses and statutory limit. -/
def restrictedFinancingDeductionLimit (law : Applicability)
    (priorRestrictedExpenses computedAnnualLimit deduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (deduction ≤ smaller priorRestrictedExpenses computedAnnualLimit)

/-- I-3, s. 728.0.6. Sums statutory restricted financing expense components. -/
def restrictedFinancingExpenseFormula (law : Applicability)
    (a b c amount : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (amount = a + b + c)

/-- I-3, s. 728.1. Models ordinary 10 or 20 previous years and three following years. -/
def ordinaryFarmLossWindow (law : Applicability)
    (ordinaryBand : Prop)
    (lossEndDate previousYears followingYears : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (ordinaryBand ∧ ((previousYears ≤ (if lossEndDate < 20060101 then 10 else 20) ∧ followingYears = 0) ∨ (previousYears = 0 ∧ followingYears ≤ 3)))

/-- I-3, s. 728.2. Models lesser statutory amount less offset. -/
def farmLossDifference (law : Applicability)
    (first second offset loss : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (loss = smaller first second - offset)

/-- I-3, s. 729. All preceding years and up to three subsequent years are within ordinary window. -/
def capitalLossCarryWindow (law : Applicability)
    (laterLossYear : Prop)
    (yearsSinceTarget : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ laterLossYear ∨ yearsSinceTarget ≤ 3)

/-- I-3, s. 729.1. Identifies deduction subject to adjusted limit. -/
def capitalLossDeductionLimitGate (law : Applicability)
    (deductionUnder729 subjectToAdjustedLimit : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deductionUnder729 ∧ subjectToAdjustedLimit)

/-- I-3, s. 730. Computes net capital loss from classified aggregates. -/
def netCapitalLossDifference (law : Applicability)
    (aggregateLoss offsets result : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (result = aggregateLoss - offsets)

/-- I-3, s. 730.1. Models difference for pre-1986 capital loss balance. -/
def historicCapitalLossBalance (law : Applicability)
    (pre1986Base amountsUsed balance : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (balance = pre1986Base - amountsUsed)

/-- I-3, s. 730.2. Aggregates classified components for pre-1986 loss base. -/
def historicCapitalLossSum (law : Applicability)
    (classifiedAmounts : List Rat)
    (total : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (total = classifiedAmounts.foldl (· + ·) 0)

/-- I-3, s. 731. Caps restricted farm loss deduction at all farming business income for target year. -/
def restrictedFarmLossIncomeCap (law : Applicability)
    (farmIncome claimed : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (claimed ≤ farmIncome)

/-- I-3, s. 732. Identifies loss deemed restricted to covered extent. -/
def restrictedFarmLossDeemingGate (law : Applicability)
    (farmBusinessLoss statutoryExtentIncluded : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (farmBusinessLoss ∧ statutoryExtentIncluded)

/-- I-3, s. 733. Identifies property disposition case restricting deduction. -/
def farmDispositionLossDeductionBar (law : Applicability)
    (farmBusinessLoss disposedOfCoveredProperty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (farmBusinessLoss ∧ disposedOfCoveredProperty)

/-- I-3, s. 733.0.0.1. Identifies preceding-year limited partnership loss eligible in principle. -/
def limitedPartnershipLossCarryGateway (law : Applicability)
    (limitedPartnershipLoss precedingTaxYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (limitedPartnershipLoss ∧ precedingTaxYear)

/-- I-3, s. 733.0.1. Identifies adjustments across specified loss types. -/
def lossCalculationAdjustmentGate (law : Applicability)
    (coveredLossType statutoryAdjustmentApplies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredLossType ∧ statutoryAdjustmentApplies)

/-- I-3, s. 733.0.3. Identifies different rule for losses in covered tax year. -/
def specialLossCalculationGate (law : Applicability)
    (coveredLossForYear specialStatutoryCase : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredLossForYear ∧ specialStatutoryCase)

/-- I-3, s. 733.0.5. Identifies corporate loss subject to special calculation. -/
def corporateLossAdjustmentGateway (law : Applicability)
    (corporation coveredLossForYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ coveredLossForYear)

/-- I-3, s. 733.0.5.1. Identifies separate corporate adjustment branch. -/
def additionalCorporateLossAdjustmentGateway (law : Applicability)
    (corporation coveredLossForYear specialAdjustment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ coveredLossForYear ∧ specialAdjustment)

/-- I-3, s. 733.1. Identifies covered loss and expense classes for title. -/
def lossTitleClassificationGateway (law : Applicability)
    (classifiedLossOrRestrictedFinancingExpense : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (classifiedLossOrRestrictedFinancingExpense)

/-- I-3, s. 734. Identifies application of statutory ordering requirements. -/
def coveredLossDeductionOrderingGate (law : Applicability)
    (classifiedDeductibleLossOrExpense satisfiesOrderingRule : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (classifiedDeductibleLossOrExpense ∧ satisfiesOrderingRule)

/-- I-3, s. 735. Bars deduction while corresponding deductible earlier loss or expense remains. -/
def oldestLossUsedFirst (law : Applicability)
    (attemptsLaterLossDeduction earlierCorrespondingDeductibleLossRemains : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (attemptsLaterLossDeduction → ¬ earlierCorrespondingDeductibleLossRemains)

/-- I-3, s. 735.1. Identifies corporate restricted deduction notwithstanding ordinary rules. -/
def corporateNonCapitalDeductionRestriction (law : Applicability)
    (corporation nonCapitalLossDeduction statutoryBar : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ nonCapitalLossDeduction ∧ statutoryBar)

/-- I-3, s. 736. Identifies restriction event affecting capital loss deduction. -/
def capitalLossRestrictionEventGateway (law : Applicability)
    (lossRestrictionEvent exceptionUnder73605 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (lossRestrictionEvent ∧ ¬ exceptionUnder73605)

/-- I-3, s. 736.0.0.1. Identifies debt carrying a hypothetical exchange loss. -/
def foreignCurrencyDebtLossRestrictionGate (law : Applicability)
    (foreignCurrencyDebt owedAtRelevantTime wouldGenerateTaxLoss : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (foreignCurrencyDebt ∧ owedAtRelevantTime ∧ wouldGenerateTaxLoss)

/-- I-3, s. 736.0.0.2. Identifies statutory Canadian exchange quotation. -/
def exchangeRateDefinitionGateway (law : Applicability)
    (foreignCurrency conversionToCanadianCurrency quotedAsPrescribed : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (foreignCurrency ∧ conversionToCanadianCurrency ∧ quotedAsPrescribed)

/-- I-3, s. 736.0.1. Identifies pre-event loss within restriction. -/
def preEventLossRestrictionGateway (law : Applicability)
    (lossRestrictionEvent preEventLossOrRestrictedExpense : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (lossRestrictionEvent ∧ preEventLossOrRestrictedExpense)

/-- I-3, s. 736.0.1.1. Identifies post-event losses subject to backward deduction restraint. -/
def postEventLossRestrictionGateway (law : Applicability)
    (lossRestrictionEvent postEventNonCapitalOrFarmLoss : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (lossRestrictionEvent ∧ postEventNonCapitalOrFarmLoss)

/-- I-3, s. 736.0.1.2. Identifies business subject to trade adventure deeming. -/
def tradeAdventureTreatmentGateway (law : Applicability)
    (businessIsAdventureInNatureOfTrade : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (businessIsAdventureInNatureOfTrade)

/-- I-3, s. 736.0.2. Identifies ordinary special property rule where exempt status did not change. -/
def lossEventSpecialPropertyGate (law : Applicability)
    (lossRestrictionEvent taxExemptStatusChanged exceptionUnder73605 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (lossRestrictionEvent ∧ ¬ taxExemptStatusChanged ∧ ¬ exceptionUnder73605)

/-- I-3, s. 736.0.3.1. Identifies alternate property rule under loss restriction event. -/
def alternateLossEventPropertyGateway (law : Applicability)
    (lossRestrictionEvent taxExemptStatusChanged exceptionUnder73605 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (lossRestrictionEvent ∧ ¬ taxExemptStatusChanged ∧ ¬ exceptionUnder73605)

/-- I-3, s. 736.0.4. Identifies corporate losses relevant after control change. -/
def controlAcquisitionLossComponentGate (law : Applicability)
    (controlAcquired corporateNonCapitalLoss : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (controlAcquired ∧ corporateNonCapitalLoss)

/-- I-3, s. 736.0.5. Identifies main-reason condition for special treatment. -/
def lossRestrictionPurposeExceptionGate (law : Applicability)
    (lossRestrictionEvent statutoryMainReason : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (lossRestrictionEvent ∧ statutoryMainReason)

/-- I-3, s. 736.3. Requires authorization for special individual deduction. -/
def ministerApprovedLossCarryback (law : Applicability)
    (individual ministerAuthorizedAfterApplication : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ ministerAuthorizedAfterApplication)

/-- I-3, s. 736.4. Identifies later year gateway for special deduction. -/
def laterYearSpecialIndividualDeduction (law : Applicability)
    (individual subsequentYear qualifiedLoss : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ subsequentYear ∧ qualifiedLoss)

/-- I-3, s. 737. Limits special death treatment to death year and preceding year. -/
def lossDeductionAtDeathYears (law : Applicability)
    (deathYear evaluatedYear : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (evaluatedYear = deathYear ∨ evaluatedYear + 1 = deathYear)

/-- I-3, s. 737.0.1. Identifies taxpayers subject to taxable income inclusion. -/
def specifiedIndividualTaxableIncomeInclusion (law : Applicability)
    (individual nonPersonalTrust : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ ¬ nonPersonalTrust)

/-- I-3, s. 737.16. Identifies eligible international financial centre employee. -/
def internationalFinancialCentreEmployeeGate (law : Applicability)
    (eligibleUnderSection66 employedByCoveredCorporation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleUnderSection66 ∧ employedByCoveredCorporation)

/-- I-3, s. 737.18. Identifies claimant subject to targeted taxable income rules. -/
def internationalFinancialCentreTaxableIncomeGate (law : Applicability)
    (individualUnder73716 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualUnder73716)

/-- I-3, s. 737.18.6. Identifies activities for base-period definition. -/
def recognizedBusinessBasePeriodScope (law : Applicability)
    (corporationOrPartnership recognizedBusiness eligibleActivities : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporationOrPartnership ∧ recognizedBusiness ∧ eligibleActivities)

/-- I-3, s. 737.18.6.1. Classifies business within particular fiscal or tax period. -/
def partYearBusinessRuleGate (law : Applicability)
    (corporationOrPartnership carriedOnCoveredBusiness : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporationOrPartnership ∧ carriedOnCoveredBusiness)

/-- I-3, s. 737.18.6.2. Identifies preceding employment period affecting exemption. -/
def precedingEmploymentExemptionPeriodGate (law : Applicability)
    (qualifyingPrecedingPeriod sameExemptionPurpose : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingPrecedingPeriod ∧ sameExemptionPurpose)

/-- I-3, s. 737.18.6.3. Identifies qualifying absence for deeming purposes. -/
def eligibleEmploymentAbsence (law : Applicability)
    (absentFromEligibleEmployer wouldOtherwiseQualify : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (absentFromEligibleEmployer ∧ wouldOtherwiseQualify)

/-- I-3, s. 737.18.7. Identifies deemed non-residence for foreign specialist qualification. -/
def foreignSpecialistResidenceDeemingGateway (law : Applicability)
    (meetsStatutoryNonResidenceDeemingConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (meetsStatutoryNonResidenceDeemingConditions)

/-- I-3, s. 737.18.7.1. Identifies employee deemed to take up covered employment. -/
def deemedForeignSpecialistEmploymentStart (law : Applicability)
    (withinFourthParagraph eligibleEmployer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (withinFourthParagraph ∧ eligibleEmployer)

/-- I-3, s. 737.18.7.2. Identifies replacement covered by special contract rule. -/
def replacementEmploymentContractContinuityGateway (law : Applicability)
    (originalEligibleEmployerContract qualifyingReplacement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (originalEligibleEmployerContract ∧ qualifyingReplacement)

/-- I-3, s. 737.18.7.3. Identifies renewal of qualifying contract after June 12 2003. -/
def postJune2003RenewalGate (law : Applicability)
    (qualifyingForeignSpecialistContract : Prop)
    (renewalDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingForeignSpecialistContract ∧ 20030612 < renewalDate)

/-- I-3, s. 737.18.8. Identifies business income or loss subject to separate determination. -/
def recognizedBusinessIncomeMeasurementGateway (law : Applicability)
    (corporationOrPartnership qualifyingIncomeOrLoss : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporationOrPartnership ∧ qualifyingIncomeOrLoss)

/-- I-3, s. 737.18.9. Identifies certificate used to qualify eligible employer. -/
def eligibleEmployerCertificateGateway (law : Applicability)
    (certificateForEmployerQualification : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (certificateForEmployerQualification)

/-- I-3, s. 737.18.9.1. Identifies corporation or partnership subject to transaction rule. -/
def recognizedEmployerTransactionGateway (law : Applicability)
    (corporationOrPartnership specialEventAtRelevantTime : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporationOrPartnership ∧ specialEventAtRelevantTime)

/-- I-3, s. 737.18.9.2. Identifies post-June 11 2003 control acquisition. -/
def recognizedBusinessControlAcquisitionDate (law : Applicability)
    (qualifyingControlAcquisition recognizedBusiness : Prop)
    (date : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingControlAcquisition ∧ recognizedBusiness ∧ 20030611 < date)

/-- I-3, s. 737.18.10. Identifies specialist employment deduction class. -/
def foreignSpecialistDeductionGateway (law : Applicability)
    (foreignSpecialist employedByEligibleEmployer duringPartOrAllYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (foreignSpecialist ∧ employedByEligibleEmployer ∧ duringPartOrAllYear)

/-- I-3, s. 737.18.10.1. Identifies event within exemption period triggering special adjustment. -/
def specialistLeaveWithinExemptionGateway (law : Applicability)
    (employmentWithEligibleEmployer eventWithinExemptionPeriod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employmentWithEligibleEmployer ∧ eventWithinExemptionPeriod)

/-- I-3, s. 737.18.11. Identifies recognized business corporate deduction branches. -/
def recognizedBusinessCorporateDeductionGateway (law : Applicability)
    (corporation carriesRecognizedBusiness orQualifyingPartnershipMember : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ (carriesRecognizedBusiness ∨ orQualifyingPartnershipMember))

/-- I-3, s. 737.18.12. Identifies taxpayer within the associated special corporate rule. -/
def recognizedBusinessAdditionalDeductionGateway (law : Applicability)
    (corporation carriesRecognizedBusiness orQualifyingPartnershipMember : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ (carriesRecognizedBusiness ∨ orQualifyingPartnershipMember))

/-- I-3, s. 737.18.13. Identifies specialist taxable income adjustments. -/
def specialistTaxableIncomeAdjustmentGate (law : Applicability)
    (individualUnder7371810 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualUnder7371810)

/-- I-3, s. 737.18.17.1. Identifies adjusted taxable income for project deduction. -/
def largeProjectAdjustedIncomeDefinitionGate (law : Applicability)
    (corporation taxingYear applicableAdjustedIncome : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ taxingYear ∧ applicableAdjustedIncome)

/-- I-3, s. 737.18.17.1.1. Treats two projects under same certificate as one. -/
def commonCertificateCombinesProjects (law : Applicability)
    (sameQualificationCertificate twoLargeInvestmentProjects deemedSingleProject : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((sameQualificationCertificate ∧ twoLargeInvestmentProjects) → deemedSingleProject)

/-- I-3, s. 737.18.17.2. Identifies project income and loss for separate measurement. -/
def separateProjectActivityIncomeGateway (law : Applicability)
    (corporationOrPartnership eligibleActivityIncomeOrLoss : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporationOrPartnership ∧ eligibleActivityIncomeOrLoss)

/-- I-3, s. 737.18.17.3. Identifies project successor acquiring substantially all business. -/
def recognizedBusinessAcquisitionGateway (law : Applicability)
    (corporationOrPartnership acquiredSubstantiallyAllRecognizedBusiness : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporationOrPartnership ∧ acquiredSubstantiallyAllRecognizedBusiness)

/-- I-3, s. 737.18.17.4. Identifies reduction or cessation linked to special rule. -/
def quebecActivityReductionGateway (law : Applicability)
    (activitiesInQuebec diminishedOrCeased statutoryCausalLink : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (activitiesInQuebec ∧ diminishedOrCeased ∧ statutoryCausalLink)

/-- I-3, s. 737.18.17.5. Identifies corporation carrying on project business or qualifying partner. -/
def corporateLargeProjectDeductionGateway (law : Applicability)
    (corporation recognizedLargeProjectBusiness qualifyingPartnershipMember : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ (recognizedLargeProjectBusiness ∨ qualifyingPartnershipMember))

/-- I-3, s. 737.18.17.5.1. Identifies paragraph b statutory input. -/
def largeProjectDeductionParagraphBInput (law : Applicability)
    (relevantCorporation coveredYear amountForParagraphB : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (relevantCorporation ∧ coveredYear ∧ amountForParagraphB)

/-- I-3, s. 737.18.17.6. Identifies paragraph a statutory input. -/
def largeProjectDeductionParagraphAInput (law : Applicability)
    (relevantCorporation coveredYear amountForParagraphA : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (relevantCorporation ∧ coveredYear ∧ amountForParagraphA)

/-- I-3, s. 737.18.17.7. Identifies manufacturing corporation subject to modified calculation. -/
def manufacturingProjectAdjustmentGateway (law : Applicability)
    (corporationUnder73718175 classifiedManufacturingCorporation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporationUnder73718175 ∧ classifiedManufacturingCorporation)

/-- I-3, s. 737.18.17.7.1. Identifies primary and manufacturing sector branch. -/
def primaryManufacturingProjectAdjustmentGateway (law : Applicability)
    (corporationUnder73718175 classifiedPrimaryAndManufacturing : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporationUnder73718175 ∧ classifiedPrimaryAndManufacturing)

/-- I-3, s. 737.18.17.8. Ordinary assistance ceiling at 15 percent of qualifying startup-end investment. -/
def ordinaryLargeProjectLimit (law : Applicability)
    (ordinaryNonAcquisitionBranch : Prop)
    (qualifiedCapitalInvestment limit : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (ordinaryNonAcquisitionBranch ∧ limit = qualifiedCapitalInvestment * (15/100))

/-- I-3, s. 737.18.17.9. Identifies partner-specific assistance limit. -/
def partnerLargeProjectLimitGateway (law : Applicability)
    (corporatePartner largeProjectOfPartnership : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporatePartner ∧ largeProjectOfPartnership)

/-- I-3, s. 737.18.17.10. Identifies partnership allocation agreement for limit. -/
def partnershipLimitAgreementGateway (law : Applicability)
    (agreementUnder73718179 particularPartnershipFiscalPeriod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (agreementUnder73718179 ∧ particularPartnershipFiscalPeriod)

/-- I-3, s. 737.18.17.10.1. Identifies distinct partnership agreement for deduction. -/
def partnershipDeductionAgreementGateway (law : Applicability)
    (agreementUnder737181751 specialPartnershipPeriod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (agreementUnder737181751 ∧ specialPartnershipPeriod)

/-- I-3, s. 737.18.17.11. Identifies agreed amount subject to statutory limit. -/
def partnershipAgreedAmountRestrictionGateway (law : Applicability)
    (agreedAmountUnderCoveredAgreement relevantFiscalPeriod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (agreedAmountUnderCoveredAgreement ∧ relevantFiscalPeriod)

/-- I-3, s. 737.18.17.12. Identifies acquirer entitled to agreed assistance transfer. -/
def largeProjectAcquirerTransferGateway (law : Applicability)
    (corporationOrPartnership qualifiedAcquirer qualifyingAcquisition : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporationOrPartnership ∧ qualifiedAcquirer ∧ qualifyingAcquisition)

/-- I-3, s. 737.18.17.13. Identifies excessive or otherwise adjusted assistance transfer. -/
def excessTransferredAssistanceGate (law : Applicability)
    (receivedAgreedTransfer exceedsApplicableAmount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (receivedAgreedTransfer ∧ exceedsApplicableAmount)

/-- I-3, s. 737.18.17.14. Identifies certificate by fiscal period and project. -/
def largeProjectCertificateDefinition (law : Applicability)
    (certificateForRelevantYearOrPeriod relatesToLargeProject : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (certificateForRelevantYearOrPeriod ∧ relatesToLargeProject)

/-- I-3, s. 737.18.17.15. Identifies successor acquisition subject to statutory project deeming. -/
def successorProjectAcquisitionGateway (law : Applicability)
    (qualifyingAcquirer acquiredFromAnotherCorporationOrPartnership : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingAcquirer ∧ acquiredFromAnotherCorporationOrPartnership)

/-- I-3, s. 737.18.17.16. Identifies ordinary adjusted taxable income rule. -/
def projectAdjustedTaxableIncomeGateway (law : Applicability)
    (corporation ordinarySubparagraph exceptionUnderThirdParagraph : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ ordinarySubparagraph ∧ ¬ exceptionUnderThirdParagraph)

/-- I-3, s. 737.18.17.17. Identifies qualified corporation with project activities directly or through partnership. -/
def qualifiedCorporateProjectDeduction (law : Applicability)
    (qualifiedCorporation carriesProjectActivities partnershipProjectMember : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ (carriesProjectActivities ∨ partnershipProjectMember))

/-- I-3, s. 737.18.17.18. Identifies one of the statutory deduction components. -/
def qualifiedProjectDeductionAmountGateway (law : Applicability)
    (qualifiedCorporation amountUnder737181717AB : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ amountUnder737181717AB)

/-- I-3, s. 737.18.17.19. Models the 25 percent low-economic-vitality project rate. -/
def lowVitalityProjectRate (law : Applicability)
    (substantiallyAllEligiblePropertyMainlyInLowVitalityTerritories : Prop)
    (rate : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (substantiallyAllEligiblePropertyMainlyInLowVitalityTerritories ∧ rate = 25/100)

/-- I-3, s. 737.18.17.20. Identifies applicable partnership allocation agreement. -/
def projectPartnerAllocationAgreementGateway (law : Applicability)
    (agreementUnder737181718PartnershipPeriod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (agreementUnder737181718PartnershipPeriod)

/-- I-3, s. 737.18.17.21. Identifies acquisition within new project assistance rule. -/
def newProjectAssistanceTransferGateway (law : Applicability)
    (corporationOrPartnership qualifyingProjectAcquisition : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporationOrPartnership ∧ qualifyingProjectAcquisition)

/-- I-3, s. 737.18.36. Identifies qualified labor cost for patent deduction. -/
def patentDeductionLaborInputGate (law : Applicability)
    (corporateLaborCost classifiedEligiblePortion : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporateLaborCost ∧ classifiedEligiblePortion)

/-- I-3, s. 737.18.37. Identifies standalone paid-up capital branch. -/
def patentDeductionStandaloneCapitalGate (law : Applicability)
    (corporation associatedCorporation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ ¬ associatedCorporation)

/-- I-3, s. 737.18.38. Identifies prescribed capital computation for section 737.18.37. -/
def patentDeductionAdjustedPaidUpCapital (law : Applicability)
    (taxationYear paidUpCapitalUnderReferencedMethod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxationYear ∧ paidUpCapitalUnderReferencedMethod)

/-- I-3, s. 737.18.39. Identifies substantive corporate contribution for patented-part qualification. -/
def qualifiedPatentedPartContribution (law : Applicability)
    (corporation substantialContributionAsSpecified : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ substantialContributionAsSpecified)

/-- I-3, s. 737.18.40. Identifies manufacturing corporation with year starting before 2021. -/
def historicalManufacturingPatentDeductionGateway (law : Applicability)
    (qualifiedManufacturingCorporation : Prop)
    (taxYearStart : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedManufacturingCorporation ∧ taxYearStart < 20210101)

/-- I-3, s. 737.18.41. Identifies property subject to statutory deduction ceiling. -/
def patentDeductionCeilingGateway (law : Applicability)
    (qualifiedProperty ceilingAppliesUnder7371840 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedProperty ∧ ceilingAppliesUnder7371840)

/-- I-3, s. 737.18.42. Models 66.1 percent weighted component of annual percentage. -/
def manufacturingAnnualPercentageBase (law : Applicability)
    (classifiedProportion rateComponent : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (rateComponent = 661/1000 * classifiedProportion)

/-- I-3, s. 737.18.43. Identifies adjustment to corporate gross revenue. -/
def adjustedGrossRevenueGateway (law : Applicability)
    (corporateGrossRevenue excludesSpecifiedInterest : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporateGrossRevenue ∧ excludesSpecifiedInterest)

/-- I-3, s. 737.18.44. Aggregates amounts deductible by a qualified corporation. -/
def qualifiedCorporationDeductionSum (law : Applicability)
    (qualifiedCorporation : Prop)
    (qualifyingComponents : List Rat)
    (deduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ deduction = qualifyingComponents.foldl (· + ·) 0)

/-- I-3, s. 737.19. Identifies core eligible employer test. -/
def researchEligibleEmployerGateway (law : Applicability)
    (personOrPartnership businessInCanada undertakesOrArrangesResearch : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (personOrPartnership ∧ businessInCanada ∧ undertakesOrArrangesResearch)

/-- I-3, s. 737.19.1. Identifies partnership work subject to research classification. -/
def partnershipResearchClassificationGateway (law : Applicability)
    (workByOrForPartnership meetsResearchCriteria : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (workByOrForPartnership ∧ meetsResearchCriteria)

/-- I-3, s. 737.19.2. Identifies preceding activity for employment research period. -/
def precedingResearchPeriodGateway (law : Applicability)
    (precedingResearchPeriod coveredEmployment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (precedingResearchPeriod ∧ coveredEmployment)

/-- I-3, s. 737.19.3. Identifies qualifying absence for research employment. -/
def researchEmploymentAbsenceGateway (law : Applicability)
    (absentFromEligibleEmployment otherwiseQualifies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (absentFromEligibleEmployment ∧ otherwiseQualifies)

end QuebecLaw.TaxationAct.Provisions3011To3210
