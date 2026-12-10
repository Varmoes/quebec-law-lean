import Std.Internal.Rat

namespace QuebecLaw.QuebecSalesTax.Provisions1361To1500

open Std.Internal (Rat)

/-- Verify the controlling legal edition, dates and historical or transitional applicability. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 430.3. Captures exclusion from component B of §428. -/
def generalNetTaxDuplicateRecoveryExcluded (context : Context)
    (creditOrDebitNoteBeforePeriodEnd alreadyRecoveredUnderQuebecLawBeforePeriodEnd : Prop)
    : Prop :=
  context.sectionApplies "430.3" ∧
    (creditOrDebitNoteBeforePeriodEnd ∨ alreadyRecoveredUnderQuebecLawBeforePeriodEnd)

/-- Section 431. Captures filing gate. -/
def inputTaxRefundClaimReturnTimely (context : Context)
    (claimedInReturnUnderChapter : Prop)
    (filedDay applicableDeadline : Nat)
    : Prop :=
  context.sectionApplies "431" ∧
    (claimedInReturnUnderChapter ∧ filedDay ≤ applicableDeadline)

/-- Section 431.1. Captures both fiscal-year thresholds in dollars and financial-institution route. -/
def specifiedPersonRevenueThresholdMet (context : Context)
    (specifiedFinancialInstitution exemptCharityOrQualifyingSupplyMix : Prop)
    (currentFiscalThreshold precedingFiscalThreshold : Nat)
    : Prop :=
  context.sectionApplies "431.1" ∧
    (specifiedFinancialInstitution ∨ (¬ exemptCharityOrQualifyingSupplyMix ∧ 6000000 < currentFiscalThreshold ∧ 6000000 < precedingFiscalThreshold))

/-- Section 432. Captures transfer-date filing bar. -/
def exemptComplexRefundClaimBlocked (context : Context)
    (registrantExemptResidentialComplexSale concernedLastAcquisitionOrLaterImprovement : Prop)
    (filingDay transferOfOwnershipOrPossessionDay : Nat)
    : Prop :=
  context.sectionApplies "432" ∧
    (registrantExemptResidentialComplexSale ∧ concernedLastAcquisitionOrLaterImprovement ∧ transferOfOwnershipOrPossessionDay ≤ filingDay)

/-- Section 433.1. Captures statutory exclusions. -/
def specifiedCharitySupplyDefined (context : Context)
    (taxableSupply saleOfImmovableOrCapital deemedUnderListedSections section286Or290 deemedByMandatary : Prop)
    : Prop :=
  context.sectionApplies "433.1" ∧
    (taxableSupply ∧ ¬ saleOfImmovableOrCapital ∧ ¬ deemedUnderListedSections ∧ ¬ section286Or290 ∧ ¬ deemedByMandatary)

/-- Section 433.2. Captures signed net-tax formula. -/
def charityNetTaxFromComponents (context : Context)
    (registeredCharityNoEffectiveOptOut : Prop)
    (totalA totalB netTax : Int)
    : Prop :=
  context.sectionApplies "433.2" ∧
    (registeredCharityNoEffectiveOptOut ∧ netTax = totalA - totalB)

/-- Section 433.3. Captures duplicate addition bar. -/
def charityComponentADuplicateExcluded (context : Context)
    (amountPreviouslyIncludedInA : Prop)
    : Prop :=
  context.sectionApplies "433.3" ∧
    (amountPreviouslyIncludedInA)

/-- Section 433.4. Captures exclusion and documentation exception. -/
def charityComponentBDuplicateExcluded (context : Context)
    (previouslyClaimedOrDeducted priorIneligibilityOnlyBecause201NotMet section433_5Allows : Prop)
    : Prop :=
  context.sectionApplies "433.4" ∧
    (previouslyClaimedOrDeducted ∧ ¬ (priorIneligibilityOnlyBecause201NotMet ∧ section433_5Allows))

/-- Section 433.5. Captures primary notice rule. -/
def charityPriorClaimErrorNoticeTimely (context : Context)
    (amountClaimedCurrentReturn notPreviouslyDisallowed writtenErrorReport : Prop)
    (reportDay returnFiledDay : Nat)
    : Prop :=
  context.sectionApplies "433.5" ∧
    (amountClaimedCurrentReturn ∧ notPreviouslyDisallowed ∧ writtenErrorReport ∧ reportDay ≤ returnFiledDay)

/-- Section 433.6. Captures duplicate recovery exclusion for charities. -/
def charityComponentBRecoveryExcluded (context : Context)
    (creditOrDebitNoteBeforePeriodEnd alreadyRecoveredUnderQuebecLawBeforePeriodEnd : Prop)
    : Prop :=
  context.sectionApplies "433.6" ∧
    (creditOrDebitNoteBeforePeriodEnd ∨ alreadyRecoveredUnderQuebecLawBeforePeriodEnd)

/-- Section 433.7. Captures general exclusion of §§444–457.1. -/
def ordinaryAdjustmentsExcludedForCharityMethod (context : Context)
    (netTaxUnder433_2 exceptionWithin433_1To15 : Prop)
    : Prop :=
  context.sectionApplies "433.7" ∧
    (netTaxUnder433_2 ∧ ¬ exceptionWithin433_1To15)

/-- Section 433.8. Captures both eligibility alternatives. -/
def charityEligibleToOptOut (context : Context)
    (charity suppliesOutsideQuebecOrZeroRatedInOrdinaryBusiness allOrSubstantiallyAllSuppliesTaxable : Prop)
    : Prop :=
  context.sectionApplies "433.8" ∧
    (charity ∧ (suppliesOutsideQuebecOrZeroRatedInOrdinaryBusiness ∨ allOrSubstantiallyAllSuppliesTaxable))

/-- Section 433.9. Captures filing and effective-date gate. -/
def charityOptOutElectionFilingComplies (context : Context)
    (prescribedFormMannerAndInformation firstDayOfPeriodSpecified timelyFilingUnderApplicableBranch : Prop)
    : Prop :=
  context.sectionApplies "433.9" ∧
    (prescribedFormMannerAndInformation ∧ firstDayOfPeriodSpecified ∧ timelyFilingUnderApplicableBranch)

/-- Section 433.10. Captures revocation timing and instrument. -/
def charityOptOutRevocationComplies (context : Context)
    (firstDayOfReportingPeriod atLeastOneYearAfterEffective timelyPrescribedNotice : Prop)
    : Prop :=
  context.sectionApplies "433.10" ∧
    (firstDayOfReportingPeriod ∧ atLeastOneYearAfterEffective ∧ timelyPrescribedNotice)

/-- Section 433.11. Captures carry-over limit. -/
def charityPreElectionAmountClaimLimited (context : Context)
    (unclaimedOlderRefundOrSpecifiedSupplyDeduction claimInPeriodEndingAfterElection amountPreviouslyEligibleForB : Prop)
    : Prop :=
  context.sectionApplies "433.11" ∧
    ((unclaimedOlderRefundOrSpecifiedSupplyDeduction ∧ claimInPeriodEndingAfterElection) → amountPreviouslyEligibleForB)

/-- Section 433.12. Captures prescribed method with hypothetical §434 election. -/
def prescribedCharityMethodPermitted (context : Context)
    (charityPrescribedUnder389 refundOtherwiseClaimable : Prop)
    : Prop :=
  context.sectionApplies "433.12" ∧
    (charityPrescribedUnder389 ∧ refundOtherwiseClaimable)

/-- Section 433.13. Captures automatic provincial election. -/
def federalCharityElectionDeemedQuebecElection (context : Context)
    (registrantElectsUnderFederal225_1_6 : Prop)
    : Prop :=
  context.sectionApplies "433.13" ∧
    (registrantElectsUnderFederal225_1_6)

/-- Section 433.15. Captures exclusion of §§433.1–433.13. -/
def designatedCharityExcluded (context : Context)
    (designatedUnder350_17_1To4 : Prop)
    : Prop :=
  context.sectionApplies "433.15" ∧
    (designatedUnder350_17_1To4)

/-- Section 433.15.1. Captures exchange-traded fund definition. -/
def exchangeTradedFundDefined (context : Context)
    (distributedInvestmentPlan everyUnitListedOrTradedOnPublicMarket : Prop)
    : Prop :=
  context.sectionApplies "433.15.1" ∧
    (distributedInvestmentPlan ∧ everyUnitListedOrTradedOnPublicMarket)

/-- Section 433.15.2. Captures one small-plan route. -/
def continuingSmallInvestmentPlanNotSelectedListed (context : Context)
    (currentlyQualifyingSmallPlan noSpecifiedElectionEffective priorYearQualifyingAndNotSelectedListed : Prop)
    : Prop :=
  context.sectionApplies "433.15.2" ∧
    (currentlyQualifyingSmallPlan ∧ noSpecifiedElectionEffective ∧ priorYearQualifyingAndNotSelectedListed)

/-- Section 433.15.3. Captures deposit route. -/
def bankDepositDeemsProvincialEstablishment (context : Context)
    (bankOrCreditUnion maintainsAccountInNameOfResidentOfProvince : Prop)
    : Prop :=
  context.sectionApplies "433.15.3" ∧
    (bankOrCreditUnion ∧ maintainsAccountInNameOfResidentOfProvince)

/-- Section 433.15.4. Captures establishment gate. -/
def qualifyingPartnershipMultiProvinceGate (context : Context)
    (partnershipOtherThanInvestmentPlan memberQualifyingQuebecEstablishment sameOrOtherMemberQualifyingOtherProvinceEstablishment : Prop)
    : Prop :=
  context.sectionApplies "433.15.4" ∧
    (partnershipOtherThanInvestmentPlan ∧ memberQualifyingQuebecEstablishment ∧ sameOrOtherMemberQualifyingOtherProvinceEstablishment)

/-- Section 433.15.5. Captures eligibility. -/
def smallPlanSelectedListingElectionPermitted (context : Context)
    (qualifiesOrReasonablyExpectsSmallPlan excludedUnder433_15_2Paragraph5 ministerApprovedOptOut federalRegulationSection9aCondition : Prop)
    : Prop :=
  context.sectionApplies "433.15.5" ∧
    (qualifiesOrReasonablyExpectsSmallPlan ∧ ¬ excludedUnder433_15_2Paragraph5 ∧ ¬ ministerApprovedOptOut ∧ ¬ federalRegulationSection9aCondition)

/-- Section 433.15.6. Captures commencement. -/
def smallPlanElectionBeginsAtYearStart (context : Context)
    (electionMadeUnder433_15_5 : Prop)
    (fiscalYearFirstDay effectiveDay : Nat)
    : Prop :=
  context.sectionApplies "433.15.6" ∧
    (electionMadeUnder433_15_5 ∧ effectiveDay = fiscalYearFirstDay)

/-- Section 433.15.7. Captures revocation date options. -/
def smallPlanElectionRevocationEffectiveDatePermitted (context : Context)
    (firstDayOfFiscalYear atLeastThreeYearsAfterElection earlierYearMinisterAuthorized : Prop)
    : Prop :=
  context.sectionApplies "433.15.7" ∧
    (firstDayOfFiscalYear ∧ (atLeastThreeYearsAfterElection ∨ earlierYearMinisterAuthorized))

/-- Section 433.15.8. Captures application gateway. -/
def smallPlanOptOutApplicationTimely (context : Context)
    (federalRegulationSection9aCondition timelyPrescribedApplication90DaysBeforeOrMinisterExtension : Prop)
    : Prop :=
  context.sectionApplies "433.15.8" ∧
    (¬ federalRegulationSection9aCondition ∧ timelyPrescribedApplication90DaysBeforeOrMinisterExtension)

/-- Section 433.15.9. Captures incorporation of applicable federal elections and authorizations. -/
def federalFormulaReferenceAccountsForFederalAuthorizations (context : Context)
    (provincialAndFederalSelectedListedThroughoutPeriod specifiedFormulaReference : Prop)
    : Prop :=
  context.sectionApplies "433.15.9" ∧
    (provincialAndFederalSelectedListedThroughoutPeriod ∧ specifiedFormulaReference)

/-- Section 433.15.10. Captures gate for statutory federal attribution calculation, with federal listing status affecting route. -/
def planQuebecAttributionReferenceApplies (context : Context)
    (investmentPlan referenceToQuebecAttributionPercentageOrDependentValue : Prop)
    : Prop :=
  context.sectionApplies "433.15.10" ∧
    (investmentPlan ∧ referenceToQuebecAttributionPercentageOrDependentValue)

/-- Section 433.15.11. Captures agreed determination. -/
def agreedAttributionPercentageAvailable (context : Context)
    (provincialSelectedListedThroughout notFederalSelectedListedThroughout qualifyingOperations mutualMinisterAgreement : Prop)
    : Prop :=
  context.sectionApplies "433.15.11" ∧
    (provincialSelectedListedThroughout ∧ notFederalSelectedListedThroughout ∧ qualifyingOperations ∧ mutualMinisterAgreement)

/-- Section 433.15.12. Captures preceding fiscal and taxation years as deemed by statute. -/
def firstPlanFiscalYearHasDeemedPriorYears (context : Context)
    (otherwiseFirstInvestmentPlanFiscalYear : Prop)
    : Prop :=
  context.sectionApplies "433.15.12" ∧
    (otherwiseFirstInvestmentPlanFiscalYear)

/-- Section 433.15.13. Captures separation and order of merger-year and prior-year taxation years. -/
def mergedPlanFiscalYearsEndInDifferentTaxYears (context : Context)
    (resultsFromQualifyingPlanMerger selectedListedImmediatelyAfter : Prop)
    : Prop :=
  context.sectionApplies "433.15.13" ∧
    (resultsFromQualifyingPlanMerger ∧ selectedListedImmediatelyAfter)

/-- Section 433.16. Captures signed adjustment formula before rounding. -/
def selectedListedNetTaxAdjustment (context : Context)
    (selectedListedPrescribedClassOutside433_16_2 : Prop)
    (a b c d e f g adjustment : Rat)
    : Prop :=
  context.sectionApplies "433.16" ∧
    (selectedListedPrescribedClassOutside433_16_2 ∧ 0 < e ∧ (adjustment + f - g) * e = (a - b) * c * d)

/-- Section 433.16.1. Captures election to apply federal-formula C method. -/
def nonstratifiedNewUnitAttributionElectionGate (context : Context)
    (provincialSelectedListedNonstratifiedThroughout notFederalSelectedListedThroughout qualifyingUnitIssuanceAndOtherConditions : Prop)
    : Prop :=
  context.sectionApplies "433.16.1" ∧
    (provincialSelectedListedNonstratifiedThroughout ∧ notFederalSelectedListedThroughout ∧ qualifyingUnitIssuanceAndOtherConditions)

/-- Section 433.16.2. Captures signed net-tax adjustment before rounding; verify formula elements and plan type. -/
def stratifiedNetTaxAdjustment (context : Context)
    (selectedListedStratifiedOrCoveredNonstratified : Prop)
    (a b c d e adjustment : Int)
    : Prop :=
  context.sectionApplies "433.16.2" ∧
    (selectedListedStratifiedOrCoveredNonstratified ∧ 0 < c ∧ (adjustment + d - e) * c = a * b)

/-- Section 433.16.3. Captures series-specific election gateway. -/
def stratifiedNewSeriesAttributionElectionGate (context : Context)
    (provincialSelectedListedStratifiedThroughout notFederalSelectedListedThroughout nonExchangeTradedSeries remainingQualifyingConditions : Prop)
    : Prop :=
  context.sectionApplies "433.16.3" ∧
    (provincialSelectedListedStratifiedThroughout ∧ notFederalSelectedListedThroughout ∧ nonExchangeTradedSeries ∧ remainingQualifyingConditions)

/-- Section 433.17. Captures election gateway approximating federal §225.2(4). -/
def adjustmentBaseInterEntityElectionGate (context : Context)
    (provinceSelectedListed notFederalSelectedListed jointElection297_0_2_1 counterpartNeitherPrescribedNorFederalSelectedListed : Prop)
    : Prop :=
  context.sectionApplies "433.17" ∧
    (provinceSelectedListed ∧ notFederalSelectedListed ∧ jointElection297_0_2_1 ∧ counterpartNeitherPrescribedNorFederalSelectedListed)

/-- Section 433.19. Captures commencement. -/
def adjustmentBaseElectionStartsOnSpecifiedDay (context : Context)
    (section433_17Election : Prop)
    (specifiedDay effectiveDay : Nat)
    : Prop :=
  context.sectionApplies "433.19" ∧
    (section433_17Election ∧ effectiveDay = specifiedDay)

/-- Section 433.19.0.1. Captures notice and minimum duration on serial days. -/
def adjustmentBaseElectionRevocationComplies (context : Context)
    (prescribedNotice : Prop)
    (electionEffective revocationEffective : Nat)
    : Prop :=
  context.sectionApplies "433.19.0.1" ∧
    (prescribedNotice ∧ electionEffective + 365 ≤ revocationEffective)

/-- Section 433.19.0.2. Captures notification of commencement and cessation. -/
def otherFinancialInstitutionElectionNoticeTimely (context : Context)
    (section433_17SuppliesByOtherSelectedListedInstitution : Prop)
    (notificationDay applicableEffectiveOrExtendedDay : Nat)
    : Prop :=
  context.sectionApplies "433.19.0.2" ∧
    (section433_17SuppliesByOtherSelectedListedInstitution ∧ notificationDay ≤ applicableEffectiveOrExtendedDay)

/-- Section 433.19.1. Captures stratified route; non-stratified route and full qualifications remain open. -/
def seriesAttributionElectionGate (context : Context)
    (provincialSelectedListed notFederalSelectedListed stratifiedInvestmentPlan nonMortgageInvestmentCorporation nonExchangeTradedSeries : Prop)
    : Prop :=
  context.sectionApplies "433.19.1" ∧
    (provincialSelectedListed ∧ notFederalSelectedListed ∧ stratifiedInvestmentPlan ∧ nonMortgageInvestmentCorporation ∧ nonExchangeTradedSeries)

/-- Section 433.19.2. Captures form, period and allowed basis. -/
def seriesPercentageElectionFormComplies (context : Context)
    (prescribedFormAndInformation firstFiscalYearSpecified dailyWeeklyMonthlyOrQuarterlyBasisSpecified : Prop)
    : Prop :=
  context.sectionApplies "433.19.2" ∧
    (prescribedFormAndInformation ∧ firstFiscalYearSpecified ∧ dailyWeeklyMonthlyOrQuarterlyBasisSpecified)

/-- Section 433.19.3. Captures strict 10% trigger. -/
def electionHighOutsideInvestorShareTrigger (context : Context)
    (eligibleElectionInEffect : Prop)
    (valueHeldByOtherThanIndividualsAndSpecifiedInvestors totalUnitValue : Nat)
    : Prop :=
  context.sectionApplies "433.19.3" ∧
    (eligibleElectionInEffect ∧ totalUnitValue < 10 * valueHeldByOtherThanIndividualsAndSpecifiedInvestors)

/-- Section 433.19.4. Captures stratified route for A. -/
def stratifiedFederalSection50MethodElectionGate (context : Context)
    (provincialSelectedListed notFederalSelectedListed stratifiedInvestmentPlan : Prop)
    : Prop :=
  context.sectionApplies "433.19.4" ∧
    (provincialSelectedListed ∧ notFederalSelectedListed ∧ stratifiedInvestmentPlan)

/-- Section 433.19.5. Captures form and three-year subsequent election gate. -/
def section433_19_4ElectionFormComplies (context : Context)
    (prescribedFormAndInformation firstFiscalYearSpecified previousElectionCeased subsequentFirstYearAtLeastThreeYearsLater : Prop)
    : Prop :=
  context.sectionApplies "433.19.5" ∧
    (prescribedFormAndInformation ∧ firstFiscalYearSpecified ∧ (previousElectionCeased → subsequentFirstYearAtLeastThreeYearsLater))

/-- Section 433.19.6. Captures commencement. -/
def section433_19_4ElectionStartsAtYearBeginning (context : Context)
    (qualifying433_19_4Election : Prop)
    (specifiedYearStart effectiveDay : Nat)
    : Prop :=
  context.sectionApplies "433.19.6" ∧
    (qualifying433_19_4Election ∧ effectiveDay = specifiedYearStart)

/-- Section 433.19.7. Captures stratified route for federal §18 method. -/
def stratifiedAttributionPointElectionGate (context : Context)
    (provincialSelectedListed notFederalSelectedListed stratifiedInvestmentPlan seriesElected : Prop)
    : Prop :=
  context.sectionApplies "433.19.7" ∧
    (provincialSelectedListed ∧ notFederalSelectedListed ∧ stratifiedInvestmentPlan ∧ seriesElected)

/-- Section 433.19.8. Captures form and cadence. -/
def attributionPointElectionFormComplies (context : Context)
    (prescribedFormAndInformation firstFiscalYearSpecified quarterlyMonthlyWeeklyOrDailyPointsSpecified : Prop)
    : Prop :=
  context.sectionApplies "433.19.8" ∧
    (prescribedFormAndInformation ∧ firstFiscalYearSpecified ∧ quarterlyMonthlyWeeklyOrDailyPointsSpecified)

/-- Section 433.19.9. Captures commencement. -/
def section433_19_7ElectionStartsAtYearBeginning (context : Context)
    (qualifying433_19_7Election : Prop)
    (specifiedYearStart effectiveDay : Nat)
    : Prop :=
  context.sectionApplies "433.19.9" ∧
    (qualifying433_19_7Election ∧ effectiveDay = specifiedYearStart)

/-- Section 433.19.10. Captures fiscal-year election for §433.16.2 A. -/
def nonstratifiedYearSpecificAttributionElectionGate (context : Context)
    (provincialSelectedListedNonstratifiedThroughout notFederalSelectedListedThroughout otherRequirementsMet : Prop)
    : Prop :=
  context.sectionApplies "433.19.10" ∧
    (provincialSelectedListedNonstratifiedThroughout ∧ notFederalSelectedListedThroughout ∧ otherRequirementsMet)

/-- Section 433.19.11. Captures series/fiscal-year election for A. -/
def stratifiedYearSpecificAttributionElectionGate (context : Context)
    (provincialSelectedListedStratifiedThroughout notFederalSelectedListedThroughout seriesAndYearRequirementsMet : Prop)
    : Prop :=
  context.sectionApplies "433.19.11" ∧
    (provincialSelectedListedStratifiedThroughout ∧ notFederalSelectedListedThroughout ∧ seriesAndYearRequirementsMet)

/-- Section 433.19.12. Captures application gateway. -/
def exchangeTradedFundMethodsApplicationPermitted (context : Context)
    (provincialSelectedListedExchangeTradedFund notFederalSelectedListedThroughoutPeriod : Prop)
    : Prop :=
  context.sectionApplies "433.19.12" ∧
    (provincialSelectedListedExchangeTradedFund ∧ notFederalSelectedListedThroughoutPeriod)

/-- Section 433.19.13. Captures filing deadline and contents. -/
def exchangeTradedFundMethodsApplicationComplies (context : Context)
    (prescribedFormAndInformation methodsSpecifiedPerPlanOrSeries timelyFiling180DaysBeforeOrMinisterExtension : Prop)
    : Prop :=
  context.sectionApplies "433.19.13" ∧
    (prescribedFormAndInformation ∧ methodsSpecifiedPerPlanOrSeries ∧ timelyFiling180DaysBeforeOrMinisterExtension)

/-- Section 433.19.14. Captures use of authorized percentage method for A. -/
def authorizedSeriesMethodUsedForA (context : Context)
    (ministerAuthorizedFiscalYearMethods stratifiedPlan exchangeTradedSeries : Prop)
    : Prop :=
  context.sectionApplies "433.19.14" ∧
    (ministerAuthorizedFiscalYearMethods ∧ stratifiedPlan ∧ exchangeTradedSeries)

/-- Section 433.19.15. Captures first-paragraph election to disregard federal §225.4(3)(a). -/
def stratifiedSeriesFederalParagraphDisapplicationElectionGate (context : Context)
    (provincialSelectedListedStratified notFederalSelectedListed electedSeries : Prop)
    : Prop :=
  context.sectionApplies "433.19.15" ∧
    (provincialSelectedListedStratified ∧ notFederalSelectedListed ∧ electedSeries)

/-- Section 433.19.16. Captures filing and prescribed year. -/
def seriesDisapplicationElectionFiledCompliantly (context : Context)
    (prescribedFormAndInformation firstFiscalYearSpecified filedByFirstDayOrMinisterExtension : Prop)
    : Prop :=
  context.sectionApplies "433.19.16" ∧
    (prescribedFormAndInformation ∧ firstFiscalYearSpecified ∧ filedByFirstDayOrMinisterExtension)

/-- Section 433.19.17. Captures commencement; verify terminating facts and revocation. -/
def section433_19_15ElectionStartsAtYearBeginning (context : Context)
    (qualifying433_19_15Election : Prop)
    (specifiedYearStart effectiveDay : Nat)
    : Prop :=
  context.sectionApplies "433.19.17" ∧
    (qualifying433_19_15Election ∧ effectiveDay = specifiedYearStart)

/-- Section 433.19.18. Captures 2012 attribution date. -/
def historicalAttributionPointIn2012 (context : Context)
    (seriesAndRelevantTaxationYear conditionsOtherwiseMet : Prop)
    (dateYYYYMMDD : Nat)
    : Prop :=
  context.sectionApplies "433.19.18" ∧
    (seriesAndRelevantTaxationYear ∧ conditionsOtherwiseMet ∧ 20120101 ≤ dateYYYYMMDD ∧ dateYYYYMMDD ≤ 20121231)

/-- Section 433.19.19. Captures historical election gateway. -/
def historical2013SeriesElectionGate (context : Context)
    (provincialSelectedListedStratifiedThroughout fiscalYearEndsIn2013 relevantSeriesElectionsAbsent election433_19_4Absent federalSelectedListed : Prop)
    : Prop :=
  context.sectionApplies "433.19.19" ∧
    (provincialSelectedListedStratifiedThroughout ∧ fiscalYearEndsIn2013 ∧ relevantSeriesElectionsAbsent ∧ election433_19_4Absent ∧ ¬ federalSelectedListed)

/-- Section 433.19.20. Captures limited-purpose investment plan status. -/
def nonListedLimitedPartnershipDeemedDistributedPlan (context : Context)
    (investmentLimitedPartnership outsideListedInstitutionParagraph9 enumeratedPurpose : Prop)
    : Prop :=
  context.sectionApplies "433.19.20" ∧
    (investmentLimitedPartnership ∧ outsideListedInstitutionParagraph9 ∧ enumeratedPurpose)

/-- Section 433.19.21. Captures paragraph 1. -/
def limitedPartnershipDeemedListedFor2018Percentage (context : Context)
    (investmentLimitedPartnership selectedListedThroughoutJanuary1_2019Period notSelectedListedThroughoutPreviousPeriod investorPercentageForDayIn2018 : Prop)
    : Prop :=
  context.sectionApplies "433.19.21" ∧
    (investmentLimitedPartnership ∧ selectedListedThroughoutJanuary1_2019Period ∧ notSelectedListedThroughoutPreviousPeriod ∧ investorPercentageForDayIn2018)

/-- Section 433.20. Captures first exclusion. -/
def deemedTaxExcludedFromAdjustmentDeduction (context : Context)
    (taxDeemedPaidUnderEnumeratedSections relevantDeductionUnder433_16Or433_16_2 : Prop)
    : Prop :=
  context.sectionApplies "433.20" ∧
    (taxDeemedPaidUnderEnumeratedSections ∧ relevantDeductionUnder433_16Or433_16_2)

/-- Section 433.21. Captures application of §§201, 202 and 426 as though an input tax refund. -/
def adjustmentDeductionTreatedAsInputTaxRefund (context : Context)
    (includedInSpecified433_16Or433_16_2DeductionTotal : Prop)
    : Prop :=
  context.sectionApplies "433.21" ∧
    (includedInSpecified433_16Or433_16_2DeductionTotal)

/-- Section 433.22. Captures first-paragraph joint election gateway. -/
def managerPlanElectionPermitted (context : Context)
    (planProvincialSelectedListed underFederalPartIXRegistered notFederalSelectedListed jointElection : Prop)
    : Prop :=
  context.sectionApplies "433.22" ∧
    (planProvincialSelectedListed ∧ underFederalPartIXRegistered ∧ notFederalSelectedListed ∧ jointElection)

/-- Section 433.23. Captures earliest-of rule if all event times supplied. -/
def managerPlanElectionEndsAtEarliest (context : Context)
    (managerEnd statusEnd federalStatusBegin revocationEffective endDay : Nat)
    : Prop :=
  context.sectionApplies "433.23" ∧
    (endDay = min managerEnd (min statusEnd (min federalStatusBegin revocationEffective)))

/-- Section 433.24. Captures solidary liability scope. -/
def managerAndPlanSolidaryLiability (context : Context)
    (jointElectionUnder433_22EffectiveDuringManagerPeriod amountOwingForNetTaxOrInterestOrPenalty : Prop)
    : Prop :=
  context.sectionApplies "433.24" ∧
    (jointElectionUnder433_22EffectiveDuringManagerPeriod ∧ amountOwingForNetTaxOrInterestOrPenalty)

/-- Section 433.25. Captures named definition; investor classifications remain open. -/
def affiliatedInvestmentPlanGroup (context : Context)
    (groupOfInvestmentPlans allMembersPairwiseAffiliated : Prop)
    : Prop :=
  context.sectionApplies "433.25" ∧
    (groupOfInvestmentPlans ∧ allMembersPairwiseAffiliated)

/-- Section 433.26. Captures later deadline and Sept 30 data. -/
def nonSpecifiedInvestorResponseTimely (context : Context)
    (nonindividualCoveredHolder notSpecifiedInvestor writtenCalendarYearRequest suppliesRequiredPercentageAndUnits : Prop)
    (november15 requestReceived dayProvided : Nat)
    : Prop :=
  context.sectionApplies "433.26" ∧
    (nonindividualCoveredHolder ∧ notSpecifiedInvestor ∧ writtenCalendarYearRequest ∧ suppliesRequiredPercentageAndUnits ∧ dayProvided ≤ max november15 (requestReceived + 45))

/-- Section 433.27. Captures selected investor deadline. -/
def selectedInvestorResponseTimely (context : Context)
    (coveredSelectedInvestorHolder writtenCalendarYearRequest suppliesPrescribedInformation : Prop)
    (november15 requestReceived dayProvided : Nat)
    : Prop :=
  context.sectionApplies "433.27" ∧
    (coveredSelectedInvestorHolder ∧ writtenCalendarYearRequest ∧ suppliesPrescribedInformation ∧ dayProvided ≤ max november15 (requestReceived + 45))

/-- Section 433.28. Captures distributor duty to report required units. -/
def unitDistributorMustAnswerRequest (context : Context)
    (sellsOrDistributesCoveredUnits planRequestsInWritingDuringCalendarYear : Prop)
    : Prop :=
  context.sectionApplies "433.28" ∧
    (sellsOrDistributesCoveredUnits ∧ planRequestsInWritingDuringCalendarYear)

/-- Section 433.29. Captures November 15 deadline and contents. -/
def qualifyingInvestorDisclosureTimely (context : Context)
    (qualifyingInvestorCoveredHolder statusNoticeAndSeptember30FiguresProvided : Prop)
    (november15 dayProvided : Nat)
    : Prop :=
  context.sectionApplies "433.29" ∧
    (qualifyingInvestorCoveredHolder ∧ statusNoticeAndSeptember30FiguresProvided ∧ dayProvided ≤ november15)

/-- Section 433.30. Captures historical reporting deadline. -/
def historicalAttributionDataResponseTimely (context : Context)
    (residentInCanadaDuring2012 prescribedPerson qualifyingWrittenRequestAndData : Prop)
    (receivedDay responseDay : Nat)
    : Prop :=
  context.sectionApplies "433.30" ∧
    (residentInCanadaDuring2012 ∧ prescribedPerson ∧ qualifyingWrittenRequestAndData ∧ responseDay ≤ receivedDay + 45)

/-- Section 433.31. Captures lesser of $10,000 and 0.01% of unit value before rounding in dollars. -/
def requestedInvestorDataPenaltyAmount (context : Context)
    (requiredDataLateOrMisstatedUnder433_26To28 : Prop)
    (relevantUnitsValue penaltyDollars : Nat)
    : Prop :=
  context.sectionApplies "433.31" ∧
    (requiredDataLateOrMisstatedUnder433_26To28 ∧ 10000 * penaltyDollars = min 100000000 relevantUnitsValue)

/-- Section 433.32. Captures confidentiality scope and written consent exception. -/
def investorInformationUnauthorizedUseBarred (context : Context)
    (distributedPlanObtainedInformationUnder433_26To30 knowinglyUsedCommunicatedOrAllowed outsideAct writtenConsent : Prop)
    : Prop :=
  context.sectionApplies "433.32" ∧
    (distributedPlanObtainedInformationUnder433_26To30 ∧ knowinglyUsedCommunicatedOrAllowed ∧ outsideAct ∧ ¬ writtenConsent)

/-- Section 434. Captures election eligibility. -/
def prescribedNetTaxElectionGate (context : Context)
    (registrant prescribedOrInPrescribedClass undesignatedCharity : Prop)
    : Prop :=
  context.sectionApplies "434" ∧
    (registrant ∧ prescribedOrInPrescribedClass ∧ ¬ undesignatedCharity)

/-- Section 435. Captures earliest-of rule when both dates exist. -/
def prescribedNetTaxElectionEarliestEnd (context : Context)
    (firstDayOfPeriodLosingPrescribedStatus revocationEffective endDay : Nat)
    : Prop :=
  context.sectionApplies "435" ∧
    (endDay = min firstDayOfPeriodLosingPrescribedStatus revocationEffective)

/-- Section 435.1. Captures authorization to revoke subject to §435.2. -/
def prescribedNetTaxElectionRevocable (context : Context)
    (registrantMadeElectionUnder434 : Prop)
    : Prop :=
  context.sectionApplies "435.1" ∧
    (registrantMadeElectionUnder434)

/-- Section 435.2. Captures ordinary route. -/
def ordinaryPrescribedNetTaxRevocationComplies (context : Context)
    (firstPeriodDay atLeastOneYearAfterElection noticeInPrescribedFormAndTimely : Prop)
    : Prop :=
  context.sectionApplies "435.2" ∧
    (firstPeriodDay ∧ atLeastOneYearAfterElection ∧ noticeInPrescribedFormAndTimely)

/-- Section 435.3. Captures timing exception. -/
def regulatedMethodElectionMadeBeforeReturn (context : Context)
    (netTaxUnderRelevantRegulation : Prop)
    (electionDay firstEffectivePeriodReturnFiledDay : Nat)
    : Prop :=
  context.sectionApplies "435.3" ∧
    (netTaxUnderRelevantRegulation ∧ electionDay < firstEffectivePeriodReturnFiledDay)

/-- Section 436. Captures post-election carry-over bar. -/
def olderInputRefundExcludedAfterNetTaxElection (context : Context)
    (refundForPeriodDuringElection prescribedRefund newClaimPeriodStartsAfterElectionEnded : Prop)
    : Prop :=
  context.sectionApplies "436" ∧
    (refundForPeriodDuringElection ∧ ¬ prescribedRefund ∧ newClaimPeriodStartsAfterElectionEnded)

/-- Section 436.1. Captures §§444–457.1 exclusion. -/
def ordinaryAdjustmentsExcludedDuringPrescribedNetTaxElection (context : Context)
    (section434ElectionInEffect regulatoryException : Prop)
    : Prop :=
  context.sectionApplies "436.1" ∧
    (section434ElectionInEffect ∧ ¬ regulatoryException)

/-- Section 437. Captures positive remittance gate. -/
def ordinaryPositiveNetTaxDue (context : Context)
    (regularReturnRequired section470_1ReturnRequired : Prop)
    (netTax : Int)
    : Prop :=
  context.sectionApplies "437" ∧
    (regularReturnRequired ∧ ¬ section470_1ReturnRequired ∧ 0 < netTax)

/-- Section 437.1. Captures lesser-of input. -/
def interimPercentageIsLesser (context : Context)
    (nonInvestmentPlan requiredInterimReturn ordinaryLesserOfRuleApplies : Prop)
    (current prior interimPercentage : Nat)
    : Prop :=
  context.sectionApplies "437.1" ∧
    (nonInvestmentPlan ∧ requiredInterimReturn ∧ ordinaryLesserOfRuleApplies ∧ interimPercentage = min current prior)

/-- Section 437.1.1. Captures initial units gateway. -/
def firstNewUnitInterimCalculationGate (context : Context)
    (nonstratifiedPlan interimReturnRequired newUnitsIssuedDistributedOrOffered nonePreviouslyOutstanding noListedElectionInEffect : Prop)
    : Prop :=
  context.sectionApplies "437.1.1" ∧
    (nonstratifiedPlan ∧ interimReturnRequired ∧ newUnitsIssuedDistributedOrOffered ∧ nonePreviouslyOutstanding ∧ noListedElectionInEffect)

/-- Section 437.2. Captures positive interim remittance against final tax. -/
def positiveInterimNetTaxDueTimely (context : Context)
    (coveredSelectedListedInstitution : Prop)
    (interimNetTax : Int)
    (paymentDay interimFilingDeadline : Nat)
    : Prop :=
  context.sectionApplies "437.2" ∧
    (coveredSelectedListedInstitution ∧ 0 < interimNetTax ∧ paymentDay ≤ interimFilingDeadline)

/-- Section 437.3. Captures final-return duty. -/
def finalReturnNetTaxCalculationRequired (context : Context)
    (selectedListedFinancialInstitution finalReturnRequiredUnder470_1 : Prop)
    : Prop :=
  context.sectionApplies "437.3" ∧
    (selectedListedFinancialInstitution ∧ finalReturnRequiredUnder470_1)

/-- Section 437.4. Captures strict final-return-day cutoff. -/
def interimRefundClaimPermitted (context : Context)
    (selectedListedFinancialInstitution claimedIn470_1InterimReturn : Prop)
    (interimNetTax : Int)
    (interimFilingDay finalReturnDueDay : Nat)
    : Prop :=
  context.sectionApplies "437.4" ∧
    (selectedListedFinancialInstitution ∧ claimedIn470_1InterimReturn ∧ interimNetTax < 0 ∧ interimFilingDay < finalReturnDueDay)

/-- Section 438. Captures self-remittance gate. -/
def recipientDirectPaymentGate (context : Context)
    (taxUnder16 immovableOrEmissionAllowance supplierRequiredToCollect supplierDeemedCollected : Prop)
    : Prop :=
  context.sectionApplies "438" ∧
    (taxUnder16 ∧ immovableOrEmissionAllowance ∧ ¬ supplierRequiredToCollect ∧ ¬ supplierDeemedCollected)

/-- Section 438.1. Captures return/payment deadline. -/
def section287_1TaxReturnAndPaymentTimely (context : Context)
    (taxUnder16BecauseOf287_1 prescribedReturnFiled amountPaid : Prop)
    (latestPerformanceDay endOfFollowingMonth : Nat)
    : Prop :=
  context.sectionApplies "438.1" ∧
    (taxUnder16BecauseOf287_1 ∧ prescribedReturnFiled ∧ amountPaid ∧ latestPerformanceDay ≤ endOfFollowingMonth)

/-- Section 441. Captures simultaneous deemed offset and payment. -/
def contemporaneousRebateOffset (context : Context)
    (qualifyingRemittanceAndConcurrentValidClaim : Prop)
    (remittance rebate deemedOffset : Nat)
    : Prop :=
  context.sectionApplies "441" ∧
    (qualifyingRemittanceAndConcurrentValidClaim ∧ deemedOffset = min remittance rebate)

/-- Section 442. Captures prescribed third-party offset gate. -/
def otherPersonRebateOffsetPermitted (context : Context)
    (listedTaxPayableAtTime anotherPersonEntitledToRefundOrRebateAtTime prescribedRequirementsMet : Prop)
    : Prop :=
  context.sectionApplies "442" ∧
    (listedTaxPayableAtTime ∧ anotherPersonEntitledToRefundOrRebateAtTime ∧ prescribedRequirementsMet)

/-- Section 443. Captures prompt refund and registrant information condition. -/
def claimedRefundPaymentRequired (context : Context)
    (refundPayableAndClaimedInFiledReturn registrant registrationInfoProvidedAndAccurateToMinister : Prop)
    : Prop :=
  context.sectionApplies "443" ∧
    (refundPayableAndClaimedInFiledReturn ∧ (registrant → registrationInfoProvidedAndAccurateToMinister))

/-- Section 443.1. Captures alternative reporting entity. -/
def electedReportingEntityDefined (context : Context)
    (section41_0_1Election personRequiredToAccountUnderElection personIsSupplier : Prop)
    : Prop :=
  context.sectionApplies "443.1" ∧
    ((section41_0_1Election ∧ personRequiredToAccountUnderElection) ∨ (¬ section41_0_1Election ∧ personIsSupplier))

/-- Section 444. Captures credit formula before rounding. -/
def badDebtDeductionFromProportion (context : Context)
    (nonZeroRatedTaxableSupplyForConsideration armLength badDebtEstablishedAndWrittenOff : Prop)
    (tax writtenOff considerationPlusTax deduction : Nat)
    : Prop :=
  context.sectionApplies "444" ∧
    (nonZeroRatedTaxableSupplyForConsideration ∧ armLength ∧ badDebtEstablishedAndWrittenOff ∧ 0 < considerationPlusTax ∧ deduction * considerationPlusTax = tax * writtenOff)

/-- Section 444.1. Captures prior reporting and remittance. -/
def badDebtDeductionAccountingGate (context : Context)
    (taxIncludedInFiledReturnForCollectiblePeriod allReportedNetTaxRemittedIfAny : Prop)
    : Prop :=
  context.sectionApplies "444.1" ∧
    (taxIncludedInFiledReturnForCollectiblePeriod ∧ allReportedNetTaxRemittedIfAny)

/-- Section 446. Captures proportional addition in recovery period before rounding. -/
def badDebtRecoveryAddition (context : Context)
    (priorDeduction recoveredBadDebt : Prop)
    (recovered originalTax considerationPlusTax requiredAddition : Nat)
    : Prop :=
  context.sectionApplies "446" ∧
    (priorDeduction ∧ recoveredBadDebt ∧ 0 < considerationPlusTax ∧ requiredAddition * considerationPlusTax = recovered * originalTax)

/-- Section 446.1. Captures statutory filing window. -/
def badDebtDeductionFiledTimely (context : Context)
    (claimedInRequiredReturn filedWithinFourYearsAfterWriteoffPeriodReturnWasDue : Prop)
    : Prop :=
  context.sectionApplies "446.1" ∧
    (claimedInRequiredReturn ∧ filedWithinFourYearsAfterWriteoffPeriodReturnWasDue)

/-- Section 447. Captures timing and exclusion. -/
def ordinaryOverchargedTaxCorrectable (context : Context)
    (chargedOrCollectedExcessSection16Tax amountUnder473_1_1 withinTwoYearsAfterChargeOrCollection : Prop)
    : Prop :=
  context.sectionApplies "447" ∧
    (chargedOrCollectedExcessSection16Tax ∧ ¬ amountUnder473_1_1 ∧ withinTwoYearsAfterChargeOrCollection)

/-- Section 447.1. Captures purpose and tax treatment. -/
def registrantMotorVehicleExcessTaxCorrectable (context : Context)
    (motorVehicleSaleBetweenRegistrants excessSection16Tax exclusivelyEligibleResaleOrYearLease timelyCorrection : Prop)
    : Prop :=
  context.sectionApplies "447.1" ∧
    (motorVehicleSaleBetweenRegistrants ∧ excessSection16Tax ∧ exclusivelyEligibleResaleOrYearLease ∧ timelyCorrection)

/-- Section 448. Captures consideration-based adjustment window and gate. -/
def reducedConsiderationTaxCorrectable (context : Context)
    (section16TaxChargedOrCollected laterConsiderationReduced inReductionPeriodOrWithinFourYearsAfterIt : Prop)
    : Prop :=
  context.sectionApplies "448" ∧
    (section16TaxChargedOrCollected ∧ laterConsiderationReduced ∧ inReductionPeriodOrWithinFourYearsAfterIt)

/-- Section 449. Captures credit-note duty within reasonable time. -/
def taxAdjustmentNoteDuty (context : Context)
    (adjustedRefundedOrCreditedUnder447_447_1Or448 debitNoteWithPrescribedInfoIssued : Prop)
    : Prop :=
  context.sectionApplies "449" ∧
    (adjustedRefundedOrCreditedUnder447_447_1Or448 ∧ ¬ debitNoteWithPrescribedInfoIssued)

/-- Section 450. Captures displacement of §§447–449. -/
def standardAdjustmentSectionsExcluded (context : Context)
    (section57Or213Applies : Prop)
    : Prop :=
  context.sectionApplies "450" ∧
    (section57Or213Applies)

/-- Section 450.0.1. Captures incorporation of §402.13 and §289.2 definitions. -/
def pensionResourceDefinitionsApply (context : Context)
    (usedWithin450_0_1To12 : Prop)
    : Prop :=
  context.sectionApplies "450.0.1" ∧
    (usedWithin450_0_1To12)

/-- Section 450.0.2. Captures note issuance gate. -/
def specifiedResourcePensionNotePermitted (context : Context)
    (deemedTaxCollectedByDayUnder289_5Or5_1 pensionEntityAndSpecifiedResource verifiedApplicableConditions : Prop)
    : Prop :=
  context.sectionApplies "450.0.2" ∧
    (deemedTaxCollectedByDayUnder289_5Or5_1 ∧ pensionEntityAndSpecifiedResource ∧ verifiedApplicableConditions)

/-- Section 450.0.3. Captures A minus B maximum. -/
def specifiedResourcePensionNoteWithinCap (context : Context)
    (noteUnder450_0_2 : Prop)
    (a b noteAmount : Int)
    : Prop :=
  context.sectionApplies "450.0.3" ∧
    (noteUnder450_0_2 ∧ noteAmount ≤ a - b)

/-- Section 450.0.4. Captures deemed receipt of covered resource or part. -/
def specifiedResourceDeemedSuppliedToPensionEntity (context : Context)
    (adjustmentNoteUnder450_0_2Issued : Prop)
    : Prop :=
  context.sectionApplies "450.0.4" ∧
    (adjustmentNoteUnder450_0_2Issued)

/-- Section 450.0.5. Captures note gateway for covered actual supply. -/
def employerResourcePensionNotePermitted (context : Context)
    (employerResourcesUsedInActualPensionSupply coveredPensionEntityRecipient deemedTaxAndOtherConditionsMet : Prop)
    : Prop :=
  context.sectionApplies "450.0.5" ∧
    (employerResourcesUsedInActualPensionSupply ∧ coveredPensionEntityRecipient ∧ deemedTaxAndOtherConditionsMet)

/-- Section 450.0.6. Captures upper bound; verify all statutory elements. -/
def employerResourcePensionNoteWithinCap (context : Context)
    (noteUnder450_0_5 : Prop)
    (a b noteAmount : Int)
    : Prop :=
  context.sectionApplies "450.0.6" ∧
    (noteUnder450_0_5 ∧ noteAmount ≤ a - b)

/-- Section 450.0.7. Captures deemed receipt of each resource supply. -/
def employerResourcesDeemedSuppliedToPensionEntity (context : Context)
    (adjustmentNoteUnder450_0_5Issued : Prop)
    : Prop :=
  context.sectionApplies "450.0.7" ∧
    (adjustmentNoteUnder450_0_5Issued)

/-- Section 450.0.8. Captures prescribed presentation rules. -/
def pensionAdjustmentNoteFormComplies (context : Context)
    (ministerialForm informationIncluded satisfactoryManner : Prop)
    : Prop :=
  context.sectionApplies "450.0.8" ∧
    (ministerialForm ∧ informationIncluded ∧ satisfactoryManner)

/-- Section 450.0.9. Captures prompt employer notification gate. -/
def pensionEntityEmployerNoticeRequired (context : Context)
    (pensionNoteIssued employerAdditionUnder450_0_4Or7Applies : Prop)
    : Prop :=
  context.sectionApplies "450.0.9" ∧
    (pensionNoteIssued ∧ employerAdditionUnder450_0_4Or7Applies)

/-- Section 450.0.10. Captures joint liability to pay the Minister. -/
def pensionEntityEmployerSolidaryLiability (context : Context)
    (additionRequiredOfParticipatingEmployerBecauseOfNote : Prop)
    : Prop :=
  context.sectionApplies "450.0.10" ∧
    (additionRequiredOfParticipatingEmployerBecauseOfNote)

/-- Section 450.0.11. Captures entity payment deadline. -/
def pensionEntityPaysForCeasedEmployer (context : Context)
    (employerCeasedByIssueDay otherwiseLiableForAddition paidByEndOfFollowingClaimPeriod : Prop)
    : Prop :=
  context.sectionApplies "450.0.11" ∧
    ((employerCeasedByIssueDay ∧ otherwiseLiableForAddition) → paidByEndOfFollowingClaimPeriod)

/-- Section 450.0.12. Captures retention period and evidence. -/
def pensionNoteEvidenceRetentionComplies (context : Context)
    (section450_0_2Or5NoteIssued evidenceOfEntitlementAndAmountSatisfactory retainedSixYearsFromIssue : Prop)
    : Prop :=
  context.sectionApplies "450.0.12" ∧
    (section450_0_2Or5NoteIssued → evidenceOfEntitlementAndAmountSatisfactory ∧ retainedSixYearsFromIssue)

/-- Section 450.1. Captures commercial resale and seller discount scope. -/
def resaleAllowanceAdjustmentGateway (context : Context)
    (registrantAcquiresExclusivelyForTaxCommercialCashResale allowanceOrDiscountFromPriorRegistrantSeller otherConditionsMet : Prop)
    : Prop :=
  context.sectionApplies "450.1" ∧
    (registrantAcquiresExclusivelyForTaxCommercialCashResale ∧ allowanceOrDiscountFromPriorRegistrantSeller ∧ otherConditionsMet)

/-- Section 451. Captures exact formula before rounding. -/
def patronageSpecifiedAmountFormula (context : Context)
    (a b c d specifiedAmount : Nat)
    : Prop :=
  context.sectionApplies "451" ∧
    (0 < c + d ∧ specifiedAmount * (c + d) = a * (b + d))

/-- Section 453. Captures exact fraction before rounding. -/
def patronageReductionFromStatutoryBase (context : Context)
    (qualifyingPatronageDividend noSection454Election : Prop)
    (baseAmount deemedReduction : Nat)
    : Prop :=
  context.sectionApplies "453" ∧
    (qualifyingPatronageDividend ∧ noSection454Election ∧ 109975 * deemedReduction = 100000 * baseAmount)

/-- Section 454. Captures exclusion from §453 and deeming. -/
def patronageDividendNotReductionUnderElection (context : Context)
    (validElectionInEffectForDividendFiscalYear : Prop)
    : Prop :=
  context.sectionApplies "454" ∧
    (validElectionInEffectForDividendFiscalYear)

/-- Section 454.1. Captures election timing, with deemed declaration date under §454.3. -/
def patronageElectionTimely (context : Context)
    (madeBeforeAnyDividendInEffectiveFiscalYear : Prop)
    : Prop :=
  context.sectionApplies "454.1" ∧
    (madeBeforeAnyDividendInEffectiveFiscalYear)

/-- Section 454.2. Captures revocation limit and declaration-day deeming. -/
def patronageRevocationTimely (context : Context)
    (revokedBeforeAnyDividendInEffectiveFiscalYear : Prop)
    : Prop :=
  context.sectionApplies "454.2" ∧
    (revokedBeforeAnyDividendInEffectiveFiscalYear)

/-- Section 454.3. Captures deeming for subdivision. -/
def patronageDividendDeemedPaidDay (context : Context)
    (declarationDay deemedPaidDay : Nat)
    : Prop :=
  context.sectionApplies "454.3" ∧
    (deemedPaidDay = declarationDay)

/-- Section 455. Captures deduction for relevant reporting period. -/
def rebatePaidOrCreditedDeductible (context : Context)
    (paidOrCreditedUnderEnumeratedProvisions rebateApplicationTransmittedOrRetainedAsRequired : Prop)
    : Prop :=
  context.sectionApplies "455" ∧
    (paidOrCreditedUnderEnumeratedProvisions ∧ rebateApplicationTransmittedOrRetainedAsRequired)

/-- Section 455.0.1. Captures deduction in period of payment or credit. -/
def insurerSegregatedFundRebateDeductible (context : Context)
    (insurerPaidOrCredited402_25RebateToSegregatedFund applicationTransmittedUnder402_26 : Prop)
    : Prop :=
  context.sectionApplies "455.0.1" ∧
    (insurerPaidOrCredited402_25RebateToSegregatedFund ∧ applicationTransmittedUnder402_26)

/-- Section 455.1. Captures initial reporting-period anchor. -/
def rebateDeductionInitialPeriodUsesLaterDate (context : Context)
    (eligibleRebatePaidOrCredited : Prop)
    (lastTaxPayableDay paymentCreditDay anchorDay : Nat)
    : Prop :=
  context.sectionApplies "455.1" ∧
    (eligibleRebatePaidOrCredited ∧ anchorDay = max lastTaxPayableDay paymentCreditDay)

/-- Section 455.2. Captures late-filing branch. -/
def rebateReportingLateFilingBranch (context : Context)
    (prescribedInfoRequiredUnder357_5_0_1 : Prop)
    (deductionPeriodReturnDueDay actualInfoFilingDay : Nat)
    : Prop :=
  context.sectionApplies "455.2" ∧
    (prescribedInfoRequiredUnder357_5_0_1 ∧ deductionPeriodReturnDueDay < actualInfoFilingDay)

/-- Section 456. Captures recapture trigger. -/
def leasedVehicleNetTaxAdditionGate (context : Context)
    (registrantTaxOnLeasedPassengerVehicle statutoryTaxationActComparisonMet : Prop)
    : Prop :=
  context.sectionApplies "456" ∧
    (registrantTaxOnLeasedPassengerVehicle ∧ statutoryTaxationActComparisonMet)

/-- Section 457. Captures one of three reporting-period routes. -/
def ceasedRegistrantsVehiclePeriodUsesLast (context : Context)
    (ceasedDivisionIRegistrationInOrAtYearEnd : Prop)
    (lastPeriodInYear appropriatePeriod : Nat)
    : Prop :=
  context.sectionApplies "457" ∧
    (ceasedDivisionIRegistrationInOrAtYearEnd ∧ appropriatePeriod = lastPeriodInYear)

/-- Section 457.0.1. Captures first variant classification. -/
def firstNetworkSellerVariantYear (context : Context)
    (approvalEffective failed297_0_4FirstParagraph3 currentFirstHistoricalFailure : Prop)
    : Prop :=
  context.sectionApplies "457.0.1" ∧
    (approvalEffective ∧ failed297_0_4FirstParagraph3 ∧ currentFirstHistoricalFailure)

/-- Section 457.0.2. Captures recapture trigger and exceptions. -/
def networkSellerAdditionRequired (context : Context)
    (approvalEffective condition297_0_4Failed coveredCommissionWouldBePayable exception457_0_3Or4 : Prop)
    : Prop :=
  context.sectionApplies "457.0.2" ∧
    (approvalEffective ∧ condition297_0_4Failed ∧ coveredCommissionWouldBePayable ∧ ¬ exception457_0_3Or4)

/-- Section 457.0.3. Captures exception gateway. -/
def firstVariantRecaptureException (context : Context)
    (firstReportingPeriodAfterFirstVariant conditions1And2MetForRequiredYears adjustedCondition3Satisfied : Prop)
    : Prop :=
  context.sectionApplies "457.0.3" ∧
    (firstReportingPeriodAfterFirstVariant ∧ conditions1And2MetForRequiredYears ∧ adjustedCondition3Satisfied)

/-- Section 457.0.4. Captures exception gateway. -/
def secondVariantRecaptureException (context : Context)
    (firstReportingPeriodAfterSecondVariant conditions1And2MetForRequiredYears adjustedCondition3Satisfied otherConditionsMet : Prop)
    : Prop :=
  context.sectionApplies "457.0.4" ∧
    (firstReportingPeriodAfterSecondVariant ∧ conditions1And2MetForRequiredYears ∧ adjustedCondition3Satisfied ∧ otherConditionsMet)

/-- Section 457.0.5. Captures post-revocation tax trigger. -/
def postRevocationCommissionRecaptureGate (context : Context)
    (approvalCeasedBy297_0_13Or14 coveredCommissionWouldBePayable representativeNotNotified noRequiredAmountOtherwiseAdded : Prop)
    : Prop :=
  context.sectionApplies "457.0.5" ∧
    (approvalCeasedBy297_0_13Or14 ∧ coveredCommissionWouldBePayable ∧ representativeNotNotified ∧ noRequiredAmountOtherwiseAdded)

/-- Section 457.1. Captures adjustment gateway. -/
def compositeAmountAdjustmentGate (context : Context)
    (qualifyingSupplyPaymentOrAllowance compositeAmountMeetsStatutoryRequirements : Prop)
    : Prop :=
  context.sectionApplies "457.1" ∧
    (qualifyingSupplyPaymentOrAllowance ∧ compositeAmountMeetsStatutoryRequirements)

end QuebecLaw.QuebecSalesTax.Provisions1361To1500
