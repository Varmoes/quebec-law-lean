namespace QuebecLaw.TaxationAct.Provisions1651To1790

/-- Verify the controlling legal edition, dates and historical or transitional applicability. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 359. Captures timing exclusion. -/
def futureRentalOrServiceCostExcluded (c : Context)
    (rentForLaterPeriod paymentForLaterServices : Prop)
    : Prop :=
  c.sectionApplies "359" ∧
    (rentForLaterPeriod ∨ paymentForLaterServices)

/-- Section 359.1. Captures qualifying instrument and undertakings. -/
def flowThroughShareDefinitionGate (c : Context)
    (eligibleShareOrAcquisitionRight issuedUnderWrittenDevelopmentCorporationAgreement considerationNotDisqualified statutoryExpenseAndRenunciationUndertakings : Prop)
    : Prop :=
  c.sectionApplies "359.1" ∧
    (eligibleShareOrAcquisitionRight ∧ issuedUnderWrittenDevelopmentCorporationAgreement ∧ considerationNotDisqualified ∧ statutoryExpenseAndRenunciationUndertakings)

/-- Section 359.1.1. Captures ordinary date and valid earlier prescribed-form date. -/
def renunciationEffectiveDate (c : Context)
    (coveredRenunciation : Prop)
    (madeDay effectiveDay : Nat)
    (validEarlierDesignatedDay : Option Nat)
    : Prop :=
  c.sectionApplies "359.1.1" ∧
    (coveredRenunciation ∧ effectiveDay = validEarlierDesignatedDay.getD madeDay ∧ effectiveDay ≤ madeDay)

/-- Section 359.2. Captures exploration renunciation gateway. -/
def canadianExplorationRenunciationGate (c : Context)
    (flowThroughConsideration qualifyingExpensesInWindow compliedWith359_10 renunciationBeforeApplicableMarch1 : Prop)
    : Prop :=
  c.sectionApplies "359.2" ∧
    (flowThroughConsideration ∧ qualifyingExpensesInWindow ∧ compliedWith359_10 ∧ renunciationBeforeApplicableMarch1)

/-- Section 359.2.0.1. Captures agreement window for replacing 24 months by 36 in §§359.2 and 359.4. -/
def extendedRenunciationExpenseWindow (c : Context)
    (agreementDate : Nat)
    : Prop :=
  c.sectionApplies "359.2.0.1" ∧
    (20180228 < agreementDate ∧ agreementDate < 20210101)

/-- Section 359.2.1. Captures $15 million cap and historical expense period. -/
def historicalDevelopmentRenunciationCapitalGate (c : Context)
    (flowThroughConsideration eligibleDevelopmentExpenseInStatutoryPeriod : Prop)
    (paidUpCapitalDollars : Nat)
    : Prop :=
  c.sectionApplies "359.2.1" ∧
    (flowThroughConsideration ∧ eligibleDevelopmentExpenseInStatutoryPeriod ∧ paidUpCapitalDollars ≤ 15000000)

/-- Section 359.2.2. Captures one deeming trigger. -/
def renunciationExceedingConsiderationBalanceIneffective (c : Context)
    (renunciationUnder359_2_1 : Prop)
    (consideration previousRenunciations proposed : Int)
    : Prop :=
  c.sectionApplies "359.2.2" ∧
    (renunciationUnder359_2_1 ∧ consideration - previousRenunciations < proposed)

/-- Section 359.2.3. Captures aggregation; verify nearest fiscal-year ends more than 30 days before relevant time. -/
def paidUpCapitalIncludesAssociateCapital (c : Context)
    (corporationCapital associatesCapitals paidUpCapitalAmount : Int)
    : Prop :=
  c.sectionApplies "359.2.3" ∧
    (paidUpCapitalAmount = corporationCapital + associatesCapitals)

/-- Section 359.2.4. Captures deemed capital; verify predecessor periods and statutory adjustments. -/
def newMergerCapitalFromPredecessors (c : Context)
    (formedByAmalgamationOrMerger noTaxationYearEndedMoreThan30DaysEarlier : Prop)
    (qualifyingPredecessorCapitalTotal deemedCapital : Int)
    : Prop :=
  c.sectionApplies "359.2.4" ∧
    (formedByAmalgamationOrMerger ∧ noTaxationYearEndedMoreThan30DaysEarlier ∧ deemedCapital = qualifyingPredecessorCapitalTotal)

/-- Section 359.2.5. Captures application of modified Part IV capital rule. -/
def paidUpCapitalCalculationUsesAdjustedPartIV (c : Context)
    (for359_2_3Or359_2_4 : Prop)
    : Prop :=
  c.sectionApplies "359.2.5" ∧
    (for359_2_3Or359_2_4)

/-- Section 359.3. Captures result even for underlying development expenditure and deemed removal from issuer pool. -/
def renunciationCountsAsRecipientExplorationExpense (c : Context)
    (renunciationUnder359_2Or359_2_1 compliantWithRelatedSections : Prop)
    : Prop :=
  c.sectionApplies "359.3" ∧
    (renunciationUnder359_2Or359_2_1 ∧ compliantWithRelatedSections)

/-- Section 359.4. Captures development renunciation gateway. -/
def canadianDevelopmentRenunciationGate (c : Context)
    (flowThroughConsideration eligibleDevelopmentExpenseInWindow compliedWith359_10 renouncedBeforeApplicableMarch1 : Prop)
    : Prop :=
  c.sectionApplies "359.4" ∧
    (flowThroughConsideration ∧ eligibleDevelopmentExpenseInWindow ∧ compliedWith359_10 ∧ renouncedBeforeApplicableMarch1)

/-- Section 359.5. Captures recipient treatment and issuer exclusion subject to §§359.11–359.12.0.1. -/
def renunciationCountsAsRecipientDevelopmentExpense (c : Context)
    (renunciationUnder359_4 compliantWithRelatedSections : Prop)
    : Prop :=
  c.sectionApplies "359.5" ∧
    (renunciationUnder359_4 ∧ compliantWithRelatedSections)

/-- Section 359.8. Captures prior year-end deeming for limited renunciation purposes. -/
def eligibleExpensesDeemedIncurredPriorYear (c : Context)
    (corporationIssuedFlowThroughShare incurredEligibleExpenseInYear lookbackConditionsMet : Prop)
    : Prop :=
  c.sectionApplies "359.8" ∧
    (corporationIssuedFlowThroughShare ∧ incurredEligibleExpenseInYear ∧ lookbackConditionsMet)

/-- Section 359.8.1. Captures Québec expense gateway. -/
def quebecExplorationExpenseLookbackGateway (c : Context)
    (expensesUnderFlowThroughAgreement relatesToAmountInPriorYearTaxComputation remainingLookbackConditionsMet : Prop)
    : Prop :=
  c.sectionApplies "359.8.1" ∧
    (expensesUnderFlowThroughAgreement ∧ relatesToAmountInPriorYearTaxComputation ∧ remainingLookbackConditionsMet)

/-- Section 359.9. Captures paragraph a only; prohibited relationships and special exceptions separately apply. -/
def unrelatedCorporationRenunciationCannotBeRepeated (c : Context)
    (expenseDeemedIncurredThroughUnrelatedCorporationRenunciation : Prop)
    : Prop :=
  c.sectionApplies "359.9" ∧
    (expenseDeemedIncurredThroughUnrelatedCorporationRenunciation)

/-- Section 359.9.1. Captures trust route. -/
def trustRelationshipProhibited (c : Context)
    (trustGaveFlowThroughConsideration issuerOrRelatedCorporationBeneficiallyInterestedAfterAgreementBeforeIssue : Prop)
    : Prop :=
  c.sectionApplies "359.9.1" ∧
    (trustGaveFlowThroughConsideration ∧ issuerOrRelatedCorporationBeneficiallyInterestedAfterAgreementBeforeIssue)

/-- Section 359.10. Captures form and month-end gate. -/
def flowThroughIssueFilingComplies (c : Context)
    (agreementToIssueOrSellingInstrument prescribedFormAmountAndCopy filedByEndOfMonthAfterEarlierTrigger : Prop)
    : Prop :=
  c.sectionApplies "359.10" ∧
    (agreementToIssueOrSellingInstrument ∧ prescribedFormAmountAndCopy ∧ filedByEndOfMonthAfterEarlierTrigger)

/-- Section 359.11. Captures partnership filing obligation and expense treatment consequence, subject to late filing. -/
def partnershipExpenseAllocationFilingComplies (c : Context)
    (expenseThroughCoveredRenunciation prescribedFormIdentifiesEachEndOfPeriodMemberShare filedBeforeEndOfThirdFollowingMonth : Prop)
    : Prop :=
  c.sectionApplies "359.11" ∧
    (expenseThroughCoveredRenunciation ∧ prescribedFormIdentifiesEachEndOfPeriodMemberShare ∧ filedBeforeEndOfThirdFollowingMonth)

/-- Section 359.11.1. Captures known-share branch. -/
def partnershipKnownAssistanceAllocationGate (c : Context)
    (assistanceReceivedOrReceivableAsMandatary forCoveredRenouncedExpenses memberShareKnownByFirstFiscalEnd previouslyRequiredUnderB : Prop)
    : Prop :=
  c.sectionApplies "359.11.1" ∧
    (assistanceReceivedOrReceivableAsMandatary ∧ forCoveredRenouncedExpenses ∧ memberShareKnownByFirstFiscalEnd ∧ ¬ previouslyRequiredUnderB)

/-- Section 359.12. Captures filing before end of next month. -/
def renunciationReturnFiledTimely (c : Context)
    (coveredRenunciation prescribedForm filedBeforeEndOfFollowingMonth : Prop)
    : Prop :=
  c.sectionApplies "359.12" ∧
    (coveredRenunciation ∧ prescribedForm ∧ filedBeforeEndOfFollowingMonth)

/-- Section 359.12.0.1. Captures known holder shares and reporting deadline. -/
def corporateMandataryAssistanceReturnTimely (c : Context)
    (coveredAssistanceAsMandatary filingIdentifiesEligibleHoldersShares filedBeforeEndOfMonthAfterFirstKnowledge : Prop)
    : Prop :=
  c.sectionApplies "359.12.0.1" ∧
    (coveredAssistanceAsMandatary ∧ filingIdentifiesEligibleHoldersShares ∧ filedBeforeEndOfMonthAfterFirstKnowledge)

/-- Section 359.12.1. Captures timely relief or discretionary extension with payment. -/
def lateFlowThroughDocumentFilingAllowed (c : Context)
    (coveredDocumentFiledLate paysPrescribedPenaltyAtFiling ministerPermitsEquitably : Prop)
    (daysAfterDue : Nat)
    : Prop :=
  c.sectionApplies "359.12.1" ∧
    (coveredDocumentFiledLate ∧ paysPrescribedPenaltyAtFiling ∧ (daysAfterDue ≤ 90 ∨ ministerPermitsEquitably))

/-- Section 359.12.1.1. Captures relation-back subject to specified filing and penalty exceptions. -/
def lateRenunciationDeemedAtPriorPeriodEnd (c : Context)
    (renunciationAfterStatutoryPeriod penaltyPaidAsRequired ministerPermitsEquitably : Prop)
    (daysAfterPeriodEnd : Nat)
    : Prop :=
  c.sectionApplies "359.12.1.1" ∧
    (renunciationAfterStatutoryPeriod ∧ penaltyPaidAsRequired ∧ (daysAfterPeriodEnd ≤ 90 ∨ ministerPermitsEquitably))

/-- Section 359.12.2. Captures $100/0.25% rule with $15,000 cap before rounding. -/
def lateOrdinaryFlowThroughDocumentPenalty (c : Context)
    (documentWithin359_10_11Or12 : Prop)
    (maximumRenouncedOrAttributed penaltyDollars : Nat)
    : Prop :=
  c.sectionApplies "359.12.2" ∧
    (documentWithin359_10_11Or12 ∧ 400 * penaltyDollars = min 6000000 (max 40000 maximumRenouncedOrAttributed))

/-- Section 359.13. Captures issuer deduction limit. -/
def renunciationLimitedToOtherwiseDeductible (c : Context)
    (otherwiseEntitledToDeductExpenseToThatExtent : Prop)
    : Prop :=
  c.sectionApplies "359.13" ∧
    (otherwiseEntitledToDeductExpenseToThatExtent)

/-- Section 359.15. Captures notice-triggered statement. -/
def excessRenunciationStatementRequiredOnNotice (c : Context)
    (purportedRenunciationExceedsPermissible ministerSentWrittenDemand : Prop)
    : Prop :=
  c.sectionApplies "359.15" ∧
    (purportedRenunciationExceedsPermissible ∧ ministerSentWrittenDemand)

/-- Section 359.15.1. Captures temporary substitutions in §359.15 for qualifying agreement dates. -/
def extendedExcessRenunciationReportingApplies (c : Context)
    (flowThroughIssueAgreement : Prop)
    (agreementDate : Nat)
    : Prop :=
  c.sectionApplies "359.15.1" ∧
    (flowThroughIssueAgreement ∧ 20181231 < agreementDate ∧ agreementDate < 20210101)

/-- Section 359.16. Captures person and fiscal period deemed taxation year. -/
def partnershipDeemedPersonForRenunciation (c : Context)
    (partnership enumeratedPurpose : Prop)
    : Prop :=
  c.sectionApplies "359.16" ∧
    (partnership ∧ enumeratedPurpose)

/-- Section 359.17. Captures non-arm’s-length branch. -/
def partnershipNotAtArmsLengthForLookback (c : Context)
    (expenseDeemedIncurredUnder359_3 otherwiseIssuerExpenseDuringYear includedUnder395dByIssuerOrNonArmsLengthMember : Prop)
    : Prop :=
  c.sectionApplies "359.17" ∧
    (expenseDeemedIncurredUnder359_3 ∧ otherwiseIssuerExpenseDuringYear ∧ includedUnder395dByIssuerOrNonArmsLengthMember)

/-- Section 359.18. Captures deemed period-end timing, subject to §359.19. -/
def partnershipShareExpenseTimeDeemed (c : Context)
    (qualifyingPartnershipShareForListedProvision : Prop)
    (fiscalPeriodEnd expenseDay : Nat)
    : Prop :=
  c.sectionApplies "359.18" ∧
    (qualifyingPartnershipShareForListedProvision ∧ expenseDay = fiscalPeriodEnd)

/-- Section 359.19. Captures anti-duplication timing counterfactual. -/
def specifiedRenunciationBarredByTimingCounterfactual (c : Context)
    (specifiedRenunciation wouldBeIneligibleUnderModifiedTiming : Prop)
    : Prop :=
  c.sectionApplies "359.19" ∧
    (specifiedRenunciation ∧ wouldBeIneligibleUnderModifiedTiming)

/-- Section 360. Captures regulated tax allowance gateway. -/
def prescribedResourceAllowanceAvailable (c : Context)
    (qualifyingResourceOrProcessingStage allowanceUnderRegulation : Prop)
    : Prop :=
  c.sectionApplies "360" ∧
    (qualifyingResourceOrProcessingStage ∧ allowanceUnderRegulation)

/-- Section 361. Captures allocation routes. -/
def coalAllowanceAllocationAgreedOrDetermined (c : Context)
    (permitted360CoalMineDeduction lesseeOperates lesseeAndLessorAgree ministerDeterminedOnDisagreement : Prop)
    : Prop :=
  c.sectionApplies "361" ∧
    (permitted360CoalMineDeduction ∧ lesseeOperates ∧ (lesseeAndLessorAgree ∨ ministerDeterminedOnDisagreement))

/-- Section 362. Captures expense and income ceilings. -/
def developmentCorporationLegacyExpenseDeductionBound (c : Context)
    (developmentCorporation : Prop)
    (eligibleUnusedExpenses netIncomeCeiling deduction : Nat)
    : Prop :=
  c.sectionApplies "362" ∧
    (developmentCorporation ∧ deduction ≤ min eligibleUnusedExpenses netIncomeCeiling)

/-- Section 363. Captures one definition route. -/
def developmentCorporationPrincipalBusinessGate (c : Context)
    (corporation qualifyingPrincipalBusinessOrCombination : Prop)
    : Prop :=
  c.sectionApplies "363" ∧
    (corporation ∧ qualifyingPrincipalBusinessOrCombination)

/-- Section 364. Captures cutoff only. -/
def legacyCanadianExplorationDevelopmentDateGate (c : Context)
    (oilBusiness miningBusiness : Prop)
    (expenseDate : Nat)
    : Prop :=
  c.sectionApplies "364" ∧
    ((oilBusiness ∧ expenseDate < 19740507) ∨ (miningBusiness ∧ expenseDate < 19750401))

/-- Section 365. Captures share-based exclusion. -/
def legacyShareConsiderationExcluded (c : Context)
    (shareInterestOrRightConsideration section364eException : Prop)
    : Prop :=
  c.sectionApplies "365" ∧
    (shareInterestOrRightConsideration ∧ ¬ section364eException)

/-- Section 366. Captures tax classification only. -/
def legacySpecifiedWellExpenseIncluded (c : Context)
    (qualifyingStatutoryDisposalOrInjectionRelatedExpense : Prop)
    : Prop :=
  c.sectionApplies "366" ∧
    (qualifyingStatutoryDisposalOrInjectionRelatedExpense)

/-- Section 367. Captures historical deduction gate. -/
def legacySaltPotashExplorationDeductible (c : Context)
    (corporationOutside363aOrB qualifyingSaltPotashBusiness explorationForHaliteOrSylviteBeforeMay7_1974 : Prop)
    : Prop :=
  c.sectionApplies "367" ∧
    (corporationOutside363aOrB ∧ qualifyingSaltPotashBusiness ∧ explorationForHaliteOrSylviteBeforeMay7_1974)

/-- Section 368. Captures ceiling of eligible expenses not previously deducted. -/
def nonDevelopmentCorporationLegacyDeductionLimit (c : Context)
    (notDevelopmentCorporation : Prop)
    (unusedEligibleExpense deduction : Nat)
    : Prop :=
  c.sectionApplies "368" ∧
    (notDevelopmentCorporation ∧ deduction ≤ unusedEligibleExpense)

/-- Section 370. Captures paragraph a only. -/
def canadianHydrocarbonRightIsResourceProperty (c : Context)
    (taxpayerOwnsRightLicenceOrPrivilege qualifyingHydrocarbonRightInCanada : Prop)
    : Prop :=
  c.sectionApplies "370" ∧
    (taxpayerOwnsRightLicenceOrPrivilege ∧ qualifyingHydrocarbonRightInCanada)

/-- Section 371. Captures lesser-of ceiling. -/
def foreignExplorationDeductionWithinLimit (c : Context)
    (residentThroughoutRelevantTaxPeriod : Prop)
    (netEligibleExpenses section374Amount deduction : Nat)
    : Prop :=
  c.sectionApplies "371" ∧
    (residentThroughoutRelevantTaxPeriod ∧ deduction ≤ min netEligibleExpenses section374Amount)

/-- Section 372. Captures one foreign expense route. -/
def foreignHydrocarbonExplorationExpenseGate (c : Context)
    (qualifyingExplorationExpense outsideCanada section372_1Excludes : Prop)
    : Prop :=
  c.sectionApplies "372" ∧
    (qualifyingExplorationExpense ∧ outsideCanada ∧ ¬ section372_1Excludes)

/-- Section 372.1. Captures first exclusion. -/
def foreignExpenseCapitalCostExcluded (c : Context)
    (includedInCapitalCostOfPrescribedDepreciableProperty : Prop)
    : Prop :=
  c.sectionApplies "372.1" ∧
    (includedInCapitalCostOfPrescribedDepreciableProperty)

/-- Section 372.2. Captures first country-specific expense route. -/
def specifiedForeignHydrocarbonExpenseLinkedToCountry (c : Context)
    (foreignExplorationAndDevelopmentExpense qualifyingHydrocarbonExplorationInCountry : Prop)
    : Prop :=
  c.sectionApplies "372.2" ∧
    (foreignExplorationAndDevelopmentExpense ∧ qualifyingHydrocarbonExplorationInCountry)

/-- Section 373. Captures cross-reference. -/
def foreignResourcePropertyUsesAdapted370 (c : Context)
    (qualifiesUnderSection370WithApplicableForeignLocationAdaptations : Prop)
    : Prop :=
  c.sectionApplies "373" ∧
    (qualifiesUnderSection370WithApplicableForeignLocationAdaptations)

/-- Section 374. Captures 10% cap and greater-of calculation. -/
def foreignProfitOrTenPercentAllowance (c : Context)
    (section371aAmount claimedTenPercentBranch foreignIncomeBranch result : Nat)
    : Prop :=
  c.sectionApplies "374" ∧
    (10 * claimedTenPercentBranch ≤ section371aAmount ∧ result = max claimedTenPercentBranch foreignIncomeBranch)

/-- Section 374.1. Captures source deeming. -/
def foreignExpenseDeductionAttributedToCountry (c : Context)
    (section371DeductionPortionReasonablyRelatedToSpecifiedExpensesForCountry : Prop)
    : Prop :=
  c.sectionApplies "374.1" ∧
    (section371DeductionPortionReasonablyRelatedToSpecifiedExpensesForCountry)

/-- Section 374.2. Captures reasonableness and consistency. -/
def multicountryAllocationComplies (c : Context)
    (specifiedExpensesForTwoOrMoreCountries reasonableInCircumstances consistentWithPriorYear : Prop)
    : Prop :=
  c.sectionApplies "374.2" ∧
    (specifiedExpensesForTwoOrMoreCountries ∧ reasonableInCircumstances ∧ consistentWithPriorYear)

/-- Section 374.3. Captures §§371 and 374 resident-period rule and §393.1 exclusion. -/
def partYearResidenceUsesResidentPeriods (c : Context)
    (individualBecomesOrCeasesCanadianResidenceDuringYear : Prop)
    : Prop :=
  c.sectionApplies "374.3" ∧
    (individualBecomesOrCeasesCanadianResidenceDuringYear)

/-- Section 375. Captures bar for listed provisions. -/
def rightsTradingTaxpayerDeductionsExcluded (c : Context)
    (notDevelopmentCorporation tradesInSpecifiedResourceRights : Prop)
    : Prop :=
  c.sectionApplies "375" ∧
    (notDevelopmentCorporation ∧ tradesInSpecifiedResourceRights)

/-- Section 382. Captures historical maximum and excluded qualifying shares. -/
def jointExplorationCorporationDefined (c : Context)
    (developmentCorporation : Prop)
    (highestShareholderNumberExcludingDirectorQualificationHolders : Nat)
    : Prop :=
  c.sectionApplies "382" ∧
    (developmentCorporation ∧ highestShareholderNumberExcludingDirectorQualificationHolders ≤ 10)

/-- Section 384. Captures historical restriction triggers. -/
def olderControlAcquisitionRestrictionGate (c : Context)
    (newControllersNotInControlAtLastQualifiedBusinessCessation : Prop)
    (acquisitionDate : Nat)
    : Prop :=
  c.sectionApplies "384" ∧
    (newControllersNotInControlAtLastQualifiedBusinessCessation ∧ 19770331 < acquisitionDate ∧ acquisitionDate < 19811113)

/-- Section 384.3. Captures qualifying date window for control deeming. -/
def historicalShareAgreementControlDeemedByCutoff (c : Context)
    (corporationAcquiresControlThroughSharePurchaseUnderWrittenAgreement : Prop)
    (agreementDate acquisitionDate : Nat)
    : Prop :=
  c.sectionApplies "384.3" ∧
    (corporationAcquiresControlThroughSharePurchaseUnderWrittenAgreement ∧ agreementDate ≤ 19811112 ∧ 19811112 < acquisitionDate ∧ acquisitionDate < 19830101)

/-- Section 384.4. Captures gateway. -/
def lossRestrictionResourceAcquisitionGate (c : Context)
    (lossRestrictionEvent coveredResourceAcquisitionWithinPrevious12Months priorDevelopmentStatusCondition otherApplicableConditions : Prop)
    : Prop :=
  c.sectionApplies "384.4" ∧
    (lossRestrictionEvent ∧ coveredResourceAcquisitionWithinPrevious12Months ∧ priorDevelopmentStatusCondition ∧ otherApplicableConditions)

/-- Section 384.5. Captures existence deeming and qualified continuity of affiliation for §384.4. -/
def createdTaxpayerDeemedPreviouslyExisting (c : Context)
    (taxpayerFormedOrCreatedDuringSpecified12MonthPeriod : Prop)
    : Prop :=
  c.sectionApplies "384.5" ∧
    (taxpayerFormedOrCreatedDuringSpecified12MonthPeriod)

/-- Section 385. Captures expense reduction for subsidies or grants. -/
def legacyFederalAssistanceReducesExpenses (c : Context)
    (federalStatutoryAssistancePaidBeforeApplicableHistoricalCutoff extentPrescribed : Prop)
    : Prop :=
  c.sectionApplies "385" ∧
    (federalStatutoryAssistancePaidBeforeApplicableHistoricalCutoff ∧ extentPrescribed)

/-- Section 386. Captures §399(b) reduction gateway. -/
def canadianExplorationPoolReductionRequired (c : Context)
    (statutoryDateFilteredReceivableForServicesOrProperty primarilyCanadianExplorationOrQualifyingHistoricalExpense contraryRule : Prop)
    : Prop :=
  c.sectionApplies "386" ∧
    (statutoryDateFilteredReceivableForServicesOrProperty ∧ primarilyCanadianExplorationOrQualifyingHistoricalExpense ∧ ¬ contraryRule)

/-- Section 387. Captures §412(c) pool reduction. -/
def canadianDevelopmentPoolReductionRequired (c : Context)
    (section386TransactionAndReceivableConditions primarilyCanadianDevelopmentExpense contraryRule : Prop)
    : Prop :=
  c.sectionApplies "387" ∧
    (section386TransactionAndReceivableConditions ∧ primarilyCanadianDevelopmentExpense ∧ ¬ contraryRule)

/-- Section 388. Captures reduction with §390 exclusion. -/
def foreignExplorationReceivableReducesPool (c : Context)
    (postMay6_1974TransactionReceivable forServicesOrProperty historicalOrCurrentOriginalCostTestMet foreignResourceProperty : Prop)
    : Prop :=
  c.sectionApplies "388" ∧
    (postMay6_1974TransactionReceivable ∧ forServicesOrProperty ∧ historicalOrCurrentOriginalCostTestMet ∧ ¬ foreignResourceProperty)

/-- Section 389. Captures nil deeming upon applicable income inclusion. -/
def foreignExplorationPoolDeemedNil (c : Context)
    (section388Time amountIncludedUnder330c : Prop)
    : Prop :=
  c.sectionApplies "389" ∧
    (section388Time ∧ amountIncludedUnder330c)

/-- Section 390. Captures domestic and foreign application boundaries. -/
def resourcePropertyPoolReductionExceptions (c : Context)
    (for386Or387 CanadianResourcePropertyShareOrRelatedRight for388 foreignResourceProperty : Prop)
    : Prop :=
  c.sectionApplies "390" ∧
    ((for386Or387 ∧ CanadianResourcePropertyShareOrRelatedRight) ∨ (for388 ∧ foreignResourceProperty))

/-- Section 390.1. Captures §418.1.4(c) designation and same-time treatment. -/
def foreignReceivableDesignationIncludedInReductionAggregate (c : Context)
    (section388Receivable countrySpecificDesignationUnder330c_ii : Prop)
    : Prop :=
  c.sectionApplies "390.1" ∧
    (section388Receivable ∧ countrySpecificDesignationUnder330c_ii)

/-- Section 390.2. Captures attribution, timing and same attributes. -/
def partnershipReceivableAttributedAtPeriodEnd (c : Context)
    (section388ReceivableToPartnership membersShareForListedPurpose : Prop)
    (fiscalPeriodEnd deemedReceivableDay : Nat)
    : Prop :=
  c.sectionApplies "390.2" ∧
    (section388ReceivableToPartnership ∧ membersShareForListedPurpose ∧ deemedReceivableDay = fiscalPeriodEnd)

/-- Section 391. Captures recipient deduction and payor inclusion; expense classifications external. -/
def unitizationExplorationReceivablePoolTransfer (c : Context)
    (canadianOilOrGasFieldUnitization postMay6_1974Receivable relatesToQualifyingExplorationExpenses : Prop)
    : Prop :=
  c.sectionApplies "391" ∧
    (canadianOilOrGasFieldUnitization ∧ postMay6_1974Receivable ∧ relatesToQualifyingExplorationExpenses)

/-- Section 392. Captures §412(c) reduction and corresponding §408(a) treatment. -/
def unitizationDevelopmentReceivablePoolTransfer (c : Context)
    (canadianOilOrGasFieldUnitization postMay6_1974Receivable relatesToCanadianDevelopmentExpenses : Prop)
    : Prop :=
  c.sectionApplies "392" ∧
    (canadianOilOrGasFieldUnitization ∧ postMay6_1974Receivable ∧ relatesToCanadianDevelopmentExpenses)

/-- Section 392.1. Captures §418.6(c) and §418.2(a) treatment. -/
def unitizationOilGasPropertyReceivablePoolTransfer (c : Context)
    (canadianOilOrGasFieldUnitization becomesReceivable relatesToCanadianOilAndGasPropertyExpense : Prop)
    : Prop :=
  c.sectionApplies "392.1" ∧
    (canadianOilOrGasFieldUnitization ∧ becomesReceivable ∧ relatesToCanadianOilAndGasPropertyExpense)

/-- Section 392.2. Captures deduction of designated amount from exploration pool. -/
def federalExplorationDesignationReducesPool (c : Context)
    (corporationMadeFederal66_14_1Designation afterEndOfTaxationYear : Prop)
    : Prop :=
  c.sectionApplies "392.2" ∧
    (corporationMadeFederal66_14_1Designation ∧ afterEndOfTaxationYear)

/-- Section 392.3. Captures deduction of designated amount from development pool. -/
def federalDevelopmentDesignationReducesPool (c : Context)
    (corporationMadeFederal66_14_2Designation afterEndOfTaxationYear : Prop)
    : Prop :=
  c.sectionApplies "392.3" ∧
    (corporationMadeFederal66_14_2Designation ∧ afterEndOfTaxationYear)

/-- Section 393. Captures no double deduction and taxpayer selection. -/
def overlappingResourceDeductionOnceOnly (c : Context)
    (expensePermittedUnderMultipleChapterProvisions selectedPermittedProvision : Prop)
    (deductionCount : Nat)
    : Prop :=
  c.sectionApplies "393" ∧
    (expensePermittedUnderMultipleChapterProvisions ∧ selectedPermittedProvision ∧ deductionCount ≤ 1)

/-- Section 393.1. Captures less-than-51-weeks gate and day-ratio cap. -/
def shortYearResourceDeductionWithinProratedCap (c : Context)
    (listedProvisionOrSubparagraph418_20c : Prop)
    (daysInYear ordinaryAmount claimedAmount : Nat)
    : Prop :=
  c.sectionApplies "393.1" ∧
    (listedProvisionOrSubparagraph418_20c ∧ daysInYear < 357 ∧ 365 * claimedAmount ≤ daysInYear * ordinaryAmount)

/-- Section 394. Captures deeming for §28. -/
def applicationActDeductionDeemedUnderChapter (c : Context)
    (deductibleUnderI4InRespectOfChapter forSection28 : Prop)
    : Prop :=
  c.sectionApplies "394" ∧
    (deductibleUnderI4InRespectOfChapter ∧ forSection28)

/-- Section 395. Captures dates by business category only. -/
def canadianExplorationExpenseDateGate (c : Context)
    (oilBusiness miningBusiness : Prop)
    (expenseDate : Nat)
    : Prop :=
  c.sectionApplies "395" ∧
    ((oilBusiness ∧ 19740506 < expenseDate) ∨ (miningBusiness ∧ 19750331 < expenseDate) ∨ (¬ oilBusiness ∧ ¬ miningBusiness ∧ 19961205 < expenseDate))

/-- Section 395.1. Captures certificate deeming for §395(b.1)(iv). -/
def federallyInvalidWellCertificateDeemedNeverIssuedOrFiled (c : Context)
    (certificateDeemedUnderFederal66_1_10NeverIssuedOrFiled : Prop)
    : Prop :=
  c.sectionApplies "395.1" ∧
    (certificateDeemedUnderFederal66_1_10NeverIssuedOrFiled)

/-- Section 395.2. Captures eligibility dates and overlap exclusion. -/
def eligibleOilSandsDevelopmentExpenseWindow (c : Context)
    (specifiedExpenseUnder395_3 qualifiesUnderModified395c_1 : Prop)
    (expenseDate : Nat)
    : Prop :=
  c.sectionApplies "395.2" ∧
    (¬ specifiedExpenseUnder395_3 ∧ qualifiesUnderModified395c_1 ∧ 20110321 < expenseDate ∧ expenseDate ≤ 20151231)

/-- Section 395.3. Captures historical dates and project gate. -/
def specifiedOilSandsDevelopmentExpenseWindow (c : Context)
    (completionOfSpecifiedProject qualifiesUnderModified395c_1 : Prop)
    (expenseDate : Nat)
    : Prop :=
  c.sectionApplies "395.3" ∧
    (completionOfSpecifiedProject ∧ qualifiesUnderModified395c_1 ∧ 20110321 < expenseDate ∧ expenseDate ≤ 20141231)

/-- Section 396. Captures paragraph a. -/
def considerationForShareExcludedFromExplorationExpense (c : Context)
    (considerationForShareOrRight section395eException : Prop)
    : Prop :=
  c.sectionApplies "396" ∧
    (considerationForShareOrRight ∧ ¬ section395eException)

/-- Section 397. Captures non-reduction at expense level. -/
def laterAssistanceDoesNotReduceListedExplorationExpenses (c : Context)
    (receivedOrEntitledAfterMay25_1976 relatedToCanadianExplorationExpense expenseUnder395aToE : Prop)
    : Prop :=
  c.sectionApplies "397" ∧
    (receivedOrEntitledAfterMay25_1976 ∧ relatedToCanadianExplorationExpense ∧ expenseUnder395aToE)

/-- Section 398. Captures signed difference before any downstream floor. -/
def cumulativeCanadianExplorationExpenseFromAggregates (c : Context)
    (prescribedAdditions section399Deductions resultingNet : Int)
    : Prop :=
  c.sectionApplies "398" ∧
    (resultingNet = prescribedAdditions - section399Deductions)

/-- Section 399. Captures item a. -/
def explorationPoolPriorClaimsDeducted (c : Context)
    (earlierYearEndedBeforeReferenceTime deductedOrRequiredDeductionInRespectOfPool : Prop)
    : Prop :=
  c.sectionApplies "399" ∧
    (earlierYearEndedBeforeReferenceTime ∧ deductedOrRequiredDeductionInRespectOfPool)

/-- Section 399.1. Captures deeming for §399(e); verify receipt timing and federal version. -/
def trustDesignatedCreditDeemedReceived (c : Context)
    (trustDesignationAmountAddedUnderFederal127_7 portionReasonablyRelatedToQualifiedTrustExplorationExpense : Prop)
    : Prop :=
  c.sectionApplies "399.1" ∧
    (trustDesignationAmountAddedUnderFederal127_7 ∧ portionReasonablyRelatedToQualifiedTrustExplorationExpense)

/-- Section 399.3. Captures deemed §395(b.2) expense at event. -/
def wellEventExcessDeemedExplorationExpense (c : Context)
    (qualifyingStatutoryWellEvent : Prop)
    (prescribedExcess deemedExpense : Nat)
    : Prop :=
  c.sectionApplies "399.3" ∧
    (qualifyingStatutoryWellEvent ∧ deemedExpense = prescribedExcess)

/-- Section 399.6. Captures one restricted-expense route; other renunciation and deeming routes remain open. -/
def olderExpenseRestricted (c : Context)
    (expenseIncurredBeforeApril1_1987 : Prop)
    : Prop :=
  c.sectionApplies "399.6" ∧
    (expenseIncurredBeforeApril1_1987)

/-- Section 399.7. Captures tax classification by regulation. -/
def renewableConservationExpenseUsesRegulatoryMeaning (c : Context)
    (qualifiesUnderApplicableRegulations : Prop)
    : Prop :=
  c.sectionApplies "399.7" ∧
    (qualifiesUnderApplicableRegulations)

/-- Section 400. Captures lesser-of ceiling. -/
def developmentCorporationExplorationDeductionLimit (c : Context)
    (qualifyingDevelopmentCorporationNotOnly363hOrI : Prop)
    (aggregateA ceilingB deduction : Nat)
    : Prop :=
  c.sectionApplies "400" ∧
    (qualifyingDevelopmentCorporationNotOnly363hOrI ∧ deduction ≤ min aggregateA ceilingB)

/-- Section 401. Captures aggregate ceiling. -/
def otherTaxpayerExplorationDeductionLimit (c : Context)
    (taxpayerOutside400 : Prop)
    (aggregateA aggregateB deduction : Nat)
    : Prop :=
  c.sectionApplies "401" ∧
    (taxpayerOutside400 ∧ deduction ≤ aggregateA + aggregateB)

/-- Section 401.1. Captures limited deeming under §129. -/
def excludedExplorationExpenseNotSection129Amount (c : Context)
    (describedIn395cOrc1 excludedBy396c2 : Prop)
    : Prop :=
  c.sectionApplies "401.1" ∧
    (describedIn395cOrc1 ∧ excludedBy396c2)

/-- Section 408. Captures dates by business category. -/
def canadianDevelopmentExpenseDateGate (c : Context)
    (oilBusiness miningBusiness : Prop)
    (expenseDate : Nat)
    : Prop :=
  c.sectionApplies "408" ∧
    ((oilBusiness ∧ 19740506 < expenseDate) ∨ (miningBusiness ∧ 19750331 < expenseDate))

/-- Section 409. Captures paragraph a. -/
def considerationForShareExcludedFromDevelopmentExpense (c : Context)
    (considerationForShareOrRight section408eException : Prop)
    : Prop :=
  c.sectionApplies "409" ∧
    (considerationForShareOrRight ∧ ¬ section408eException)

/-- Section 410. Captures non-reduction at expense level. -/
def laterAssistanceDoesNotReduceListedDevelopmentExpenses (c : Context)
    (receivedOrEntitledAfterMay25_1976 relatedToCanadianDevelopmentExpense expenseUnder408aToE : Prop)
    : Prop :=
  c.sectionApplies "410" ∧
    (receivedOrEntitledAfterMay25_1976 ∧ relatedToCanadianDevelopmentExpense ∧ expenseUnder408aToE)

/-- Section 411. Captures signed statutory difference. -/
def cumulativeCanadianDevelopmentExpenseFromAggregates (c : Context)
    (prescribedAdditions section412Deductions resultingNet : Int)
    : Prop :=
  c.sectionApplies "411" ∧
    (resultingNet = prescribedAdditions - section412Deductions)

/-- Section 412. Captures paragraph a. -/
def developmentExpensePoolPriorDeductionIncluded (c : Context)
    (expenseDeductedInYearEndingBeforeReferenceTime : Prop)
    : Prop :=
  c.sectionApplies "412" ∧
    (expenseDeductedInYearEndingBeforeReferenceTime)

/-- Section 412.1. Captures sum of original-owner amounts. -/
def dispositionPriorOwnerAggregateComputation (c : Context)
    (qualifiedDispositionUnder412b_ii : Prop)
    (adjustedOriginalOwnerAmounts : List Int)
    (aggregate : Int)
    : Prop :=
  c.sectionApplies "412.1" ∧
    (qualifiedDispositionUnder412b_ii ∧ aggregate = adjustedOriginalOwnerAmounts.sum)

/-- Section 412.2. Captures time, relationship and taxpayer gateway. -/
def acceleratedDevelopmentExpenseDateGate (c : Context)
    (qualifiesAsDevelopmentExpense disqualifyingAcquisitionOrTaxpayer
      deemedOnDecember31_2027Under359_8 renouncedUnder359_5a : Prop)
    (expenseDate renunciationAgreementDate : Nat)
    : Prop :=
  c.sectionApplies "412.2" ∧
    (qualifiesAsDevelopmentExpense ∧ ¬ disqualifyingAcquisitionOrTaxpayer ∧
      20181120 < expenseDate ∧ expenseDate < 20280101 ∧ ¬ deemedOnDecember31_2027Under359_8 ∧
      (renouncedUnder359_5a → 20181120 < renunciationAgreementDate))

/-- Section 413. Captures Québec-specific aggregate bound. -/
def oilDevelopmentCorporationQuebecDeductionLimit (c : Context)
    (oilDevelopmentCorporation : Prop)
    (netQuebecPool net418_31_1Adjustment claimedQuebecComponent : Nat)
    : Prop :=
  c.sectionApplies "413" ∧
    (oilDevelopmentCorporation ∧ claimedQuebecComponent ≤ netQuebecPool + net418_31_1Adjustment)

/-- Section 414. Captures first-paragraph aggregate. -/
def miningDevelopmentCorporationDevelopmentDeduction (c : Context)
    (miningDevelopmentCorporation : Prop)
    (cumulativeAmount adjusted418_31_1Amount deduction : Nat)
    : Prop :=
  c.sectionApplies "414" ∧
    (miningDevelopmentCorporation ∧ deduction = cumulativeAmount + adjusted418_31_1Amount)

/-- Section 416. Captures Québec substitution and resource property limit. -/
def quebecDevelopmentExpenseConstruction (c : Context)
    (forSection413 meetsGeographicallyModified408And370 : Prop)
    : Prop :=
  c.sectionApplies "416" ∧
    (forSection413 ∧ meetsGeographicallyModified408And370)

/-- Section 418.1. Captures classification and acquisition-time deeming. -/
def historicPropertyCostDeemedDevelopmentExpense (c : Context)
    (writtenArrangementBeforeDecember12_1979 acquiredPropertyDescribedIn418_2a : Prop)
    : Prop :=
  c.sectionApplies "418.1" ∧
    (writtenArrangementBeforeDecember12_1979 ∧ acquiredPropertyDescribedIn418_2a)

/-- Section 418.1.1. Captures first country-specific classification. -/
def foreignCountryHydrocarbonExplorationExpense (c : Context)
    (qualifyingHydrocarbonExplorationExpenseInNamedForeignCountry section418_1_2Exception : Prop)
    : Prop :=
  c.sectionApplies "418.1.1" ∧
    (qualifyingHydrocarbonExplorationExpenseInNamedForeignCountry ∧ ¬ section418_1_2Exception)

/-- Section 418.1.2. Captures paragraph a. -/
def foreignResourceDepreciablePropertyCostExcluded (c : Context)
    (expenseFormsCostOfPrescribedDepreciableProperty : Prop)
    : Prop :=
  c.sectionApplies "418.1.2" ∧
    (expenseFormsCostOfPrescribedDepreciableProperty)

/-- Section 418.1.3. Captures signed difference. -/
def cumulativeForeignResourceExpenseFromAggregates (c : Context)
    (countrySpecificEligibleAggregate section418_1_4Aggregate resultingNet : Int)
    : Prop :=
  c.sectionApplies "418.1.3" ∧
    (resultingNet = countrySpecificEligibleAggregate - section418_1_4Aggregate)

/-- Section 418.1.4. Captures paragraph a aggregate input. -/
def priorCountrySpecificForeignResourceDeductionIncluded (c : Context)
    (earlierYearEndedBeforeReferenceAndDuringCanadianResidence deductionForSameCountryPool : Prop)
    : Prop :=
  c.sectionApplies "418.1.4" ∧
    (earlierYearEndedBeforeReferenceAndDuringCanadianResidence ∧ deductionForSameCountryPool)

/-- Section 395.2. Percentage to apply to each verified eligible expense. Use
validated dates encoded as YYYYMMDD. -/
def eligibleOilSandsExpenseWeight (c : Context) (eligibleExpense : Prop)
    (date percent : Nat) : Prop :=
  c.sectionApplies "395.2" ∧ eligibleExpense ∧ 20110321 < date ∧ date ≤ 20151231 ∧
    percent = (if date ≤ 20121231 then 100 else if date ≤ 20131231 then 80
      else if date ≤ 20141231 then 60 else 30)

end QuebecLaw.TaxationAct.Provisions1651To1790
