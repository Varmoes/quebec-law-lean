import Std.Internal.Rat

namespace QuebecLaw.TaxationAct.Provisions611To730

open Std.Internal (Rat)

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 93.13. Captures fair-market-value ceiling on consideration attributable to other property. -/
def depreciableExchangeValueCap (c : Context) (considerationIncludesOtherProperty : Prop) (attributableCost otherPropertyFairMarketValue : Rat) : Prop :=
  c.sectionApplies "93.13" ∧
    (considerationIncludesOtherProperty ∧ attributableCost ≤ otherPropertyFairMarketValue)

/-- Section 93.14. Captures one deemed goodwill property per business. -/
def singleGoodwillProperty (c : Context) (carriesOnBusiness : Prop) (deemedGoodwillPropertyCount : Nat) : Prop :=
  c.sectionApplies "93.14" ∧
    (carriesOnBusiness ∧ deemedGoodwillPropertyCount = 1)

/-- Section 93.15. Captures capital expense and purpose prerequisite. -/
def capitalOutlayBusinessGoodwillGate (c : Context) (capitalOutlay incurredToEarnBusinessIncome verifiedGoodwillConditions : Prop) : Prop :=
  c.sectionApplies "93.15" ∧
    (capitalOutlay ∧ incurredToEarnBusinessIncome ∧ verifiedGoodwillConditions)

/-- Section 93.16. Captures both excluded payment categories. -/
def class141ProhibitedShareConsideration (c : Context) (sharePurchaseConsideration cancellationOrAssignmentOfSharePurchaseObligation : Prop) : Prop :=
  c.sectionApplies "93.16" ∧
    (sharePurchaseConsideration ∨ cancellationOrAssignmentOfSharePurchaseObligation)

/-- Section 93.17. Captures entitlement trigger for capital amount treatment. -/
def capitalReceiptGoodwillGate (c : Context) (hasOrMayBecomeEntitledToCapitalAmount verifiedBusinessGoodwillConditions : Prop) : Prop :=
  c.sectionApplies "93.17" ∧
    (hasOrMayBecomeEntitledToCapitalAmount ∧ verifiedBusinessGoodwillConditions)

/-- Section 93.18. Captures pre-2017 transition subject matter and timing. -/
def pre2017IncorporealCapitalTransition (c : Context) (incorporealCapitalAmountInRespectOfBusiness : Prop) (incurredOn : Nat) : Prop :=
  c.sectionApplies "93.18" ∧
    (incorporealCapitalAmountInRespectOfBusiness ∧ incurredOn < 20170101)

/-- Section 93.19. Captures property class and disposition trigger. -/
def class141DispositionTransitionGate (c : Context) (disposedOfClass141Property qualifiesUnderDispositionTransition : Prop) : Prop :=
  c.sectionApplies "93.19" ∧
    (disposedOfClass141Property ∧ qualifiesUnderDispositionTransition)

/-- Section 93.20. Captures property class and acquisition trigger. -/
def class141AcquisitionTransitionGate (c : Context) (acquiredClass141Property qualifiesUnderAcquisitionTransition : Prop) : Prop :=
  c.sectionApplies "93.20" ∧
    (acquiredClass141Property ∧ qualifiesUnderAcquisitionTransition)

/-- Section 93.21. Captures dependency on statutory definitions within transition sections. -/
def transitionDefinitionsScope (c : Context) (applyingNamedTransitionSections verifiedIncorporealCapitalDefinitions : Prop) : Prop :=
  c.sectionApplies "93.21" ∧
    (applyingNamedTransitionSections ∧ verifiedIncorporealCapitalDefinitions)

/-- Section 93.22. Captures transitional Class 14.1 ownership and prior classification at the 2017 boundary. -/
def class141OwnershipTransitionGate (c : Context) (ownsClass141PropertyOfBusinessAtStartOf2017 propertyWasIncorporealCapitalOfSameBusinessImmediatelyBefore2017 : Prop) : Prop :=
  c.sectionApplies "93.22" ∧
    (ownsClass141PropertyOfBusinessAtStartOf2017 ∧ propertyWasIncorporealCapitalOfSameBusinessImmediatelyBefore2017)

/-- Section 93.23. Captures federal election dependency. -/
def federalTransitionElectionGate (c : Context) (validFederalSection13_43_ParagraphGElection : Prop) : Prop :=
  c.sectionApplies "93.23" ∧
    (validFederalSection13_43_ParagraphGElection)

/-- Section 94. Captures positive excess added to income. -/
def depreciationRecaptureExcess (c : Context) (section93SecondParagraphAmount verifiedAggregate incomeInclusion : Rat) : Prop :=
  c.sectionApplies "94" ∧
    (verifiedAggregate < section93SecondParagraphAmount ∧ incomeInclusion = section93SecondParagraphAmount - verifiedAggregate)

/-- Section 94.1. Captures exception to section 94 income inclusion. -/
def recaptureInclusionExceptionGate (c : Context) (section94Excess verifiedSection941Conditions : Prop) : Prop :=
  c.sectionApplies "94.1" ∧
    (section94Excess ∧ verifiedSection941Conditions)

/-- Section 95. Captures business fiscal-period context and disposition requirement. -/
def nonCalendarBusinessPeriodGate (c : Context) (individual businessFiscalPeriodDiffersFromCalendarYear disposedDepreciablePropertyAcquiredForBusiness : Prop) : Prop :=
  c.sectionApplies "95" ∧
    (individual ∧ businessFiscalPeriodDiffersFromCalendarYear ∧ disposedDepreciablePropertyAcquiredForBusiness)

/-- Section 96. Captures qualifying disposition and replacement election gate. -/
def depreciableReplacementElectionContext (c : Context) (qualifyingDispositionOfPrescribedClass verifiedElectionConditions : Prop) : Prop :=
  c.sectionApplies "96" ∧
    (qualifyingDispositionOfPrescribedClass ∧ verifiedElectionConditions)

/-- Section 96.0.1. Captures ministerial finding that permits late acquisition to be deemed timely. -/
def lateReplacementDeemedTimely (c : Context) (acquiredAfterStatutoryPeriod ministerFindsFormerPropertySpecificNaturePreventedTimelyAcquisition : Prop) : Prop :=
  c.sectionApplies "96.0.1" ∧
    (acquiredAfterStatutoryPeriod ∧ ministerFindsFormerPropertySpecificNaturePreventedTimelyAcquisition)

/-- Section 96.0.2. Captures written agreement prerequisite for special replacement rules. -/
def replacementPropertyTransferAgreement (c : Context) (transferorActedPursuantToWrittenAgreement verifiedParagraphConditions : Prop) : Prop :=
  c.sectionApplies "96.0.2" ∧
    (transferorActedPursuantToWrittenAgreement ∧ verifiedParagraphConditions)

/-- Section 96.1. Captures reassessment duty trigger after a replacement-property election. -/
def ministerReassessmentAfterElection (c : Context) (electionUnderSection96Subsection2 : Prop) : Prop :=
  c.sectionApplies "96.1" ∧
    (electionUnderSection96Subsection2)

/-- Section 96.2. Captures technical guidance dependency in regulatory classification. -/
def energyConservationPropertyCriteriaAuthority (c : Context) (assessingPrescribedEnergyConservationProperty relevantTechnicalGuideCriteria : Prop) : Prop :=
  c.sectionApplies "96.2" ∧
    (assessingPrescribedEnergyConservationProperty ∧ relevantTechnicalGuideCriteria)

/-- Section 97. Captures old-class and reclassification prerequisites. -/
def depreciableClassChangeGate (c : Context) (propertyWasIncludedInOldPrescribedClass verifiedReclassification : Prop) : Prop :=
  c.sectionApplies "97" ∧
    (propertyWasIncludedInOldPrescribedClass ∧ verifiedReclassification)

/-- Section 97.1. Captures pre-existing leasehold acquisition context. -/
def acquisitionWithPriorLeaseholdContext (c : Context) (acquiredProperty immediatelyPriorLeaseholdInterest : Prop) : Prop :=
  c.sectionApplies "97.1" ∧
    (acquiredProperty ∧ immediatelyPriorLeaseholdInterest)

/-- Section 97.2. Captures common depreciable-or-immovable property gate and below-market threshold. -/
def previouslyDeductibleUseAcquisitionGate (c : Context) (acquiredDepreciableOrImmovableCapitalProperty priorUseDeductibleByTaxpayerOrNonArmLengthPerson : Prop) (unadjustedCost fairMarketValueWithoutOption : Rat) : Prop :=
  c.sectionApplies "97.2" ∧
    (acquiredDepreciableOrImmovableCapitalProperty ∧ priorUseDeductibleByTaxpayerOrNonArmLengthPerson ∧ unadjustedCost < fairMarketValueWithoutOption)

/-- Section 97.3. Captures common positive option excess for depreciable or immovable property under section 94. -/
def optionGainDeemedRecapture (c : Context) (disposedOptionOverDepreciableOrImmovableProperty priorUseDeductibleByTaxpayerOrNonArmLengthPerson : Prop) (proceeds optionCost deemedExcess : Rat) : Prop :=
  c.sectionApplies "97.3" ∧
    (disposedOptionOverDepreciableOrImmovableProperty ∧ priorUseDeductibleByTaxpayerOrNonArmLengthPerson ∧ optionCost < proceeds ∧ deemedExcess = proceeds - optionCost)

/-- Section 97.4. Captures application to specified recently formed corporations. -/
def newlyFormedCorporationScope (c : Context) (corporationIncorporatedOrFormedAfterVerifiedStatutoryTime applyingSection972aOr973 : Prop) : Prop :=
  c.sectionApplies "97.4" ∧
    (corporationIncorporatedOrFormedAfterVerifiedStatutoryTime ∧ applyingSection972aOr973)

/-- Section 97.5. Captures pre-disposition outlay context. -/
def preDispositionOutlayGate (c : Context) (disposedDepreciableCapitalProperty preDispositionOutlayByTaxpayerOrQualifyingRelatedPerson : Prop) : Prop :=
  c.sectionApplies "97.5" ∧
    (disposedDepreciableCapitalProperty ∧ preDispositionOutlayByTaxpayerOrQualifyingRelatedPerson)

/-- Section 97.6. Captures amount deemed outside section 97.5 outlays. -/
def excludedOutlayFor975 (c : Context) (deductibleUnderSection157gOrG1 : Prop) : Prop :=
  c.sectionApplies "97.6" ∧
    (deductibleUnderSection157gOrG1)

/-- Section 98. Captures deduction routes affected by section 98. -/
def amortizationCalculationContext (c : Context) (deductionUnderSection1301OrRegulationsUnder130a : Prop) : Prop :=
  c.sectionApplies "98" ∧
    (deductionUnderSection1301OrRegulationsUnder130a)

/-- Section 99. Captures statutory scope and priority of section 450.10. -/
def costAndProceedsRulePriority (c : Context) (section45010Override verifiedPartOrProvisionWithinScope : Prop) : Prop :=
  c.sectionApplies "99" ∧
    (¬ section45010Override ∧ verifiedPartOrProvisionWithinScope)

/-- Section 99.1. Captures special capital cost rule context. -/
def verifiedSpecialClassRuleGate (c : Context) (applyingNamedParagraphsOf99 qualifyingTransaction : Prop) : Prop :=
  c.sectionApplies "99.1" ∧
    (applyingNamedParagraphsOf99 ∧ qualifyingTransaction)

/-- Section 99.2. Captures A × B/C with positive verified base. -/
def zeroEmissionVehicleProceedsFormula (c : Context) (rawProceeds numeratorComponent denominatorComponent adjustedProceeds : Rat) : Prop :=
  c.sectionApplies "99.2" ∧
    (0 < denominatorComponent ∧ adjustedProceeds = rawProceeds * numeratorComponent / denominatorComponent)

/-- Section 100. Captures nonresident context for gain-income meaning. -/
def nonresidentIncomePurposeGate (c : Context) (taxpayerNonresidentOfCanada applyingSection99aThroughD : Prop) : Prop :=
  c.sectionApplies "100" ∧
    (taxpayerNonresidentOfCanada ∧ applyingSection99aThroughD)

/-- Section 101. Captures reduced capital cost trigger for repaid assistance adjustment. -/
def capitalCostReducedByAssistanceGate (c : Context) (depreciablePropertyCapitalCostReducedUnderNamedProvisions : Prop) : Prop :=
  c.sectionApplies "101" ∧
    (depreciablePropertyCapitalCostReducedUnderNamedProvisions)

/-- Section 101.3. Captures partnership computation context linked to section 101. -/
def prescribedPartnershipDeductionGate (c : Context) (prescribedAmountUsedToDetermineMemberPrescribedDeduction : Prop) : Prop :=
  c.sectionApplies "101.3" ∧
    (prescribedAmountUsedToDetermineMemberPrescribedDeduction)

/-- Section 101.4. Captures trust or partnership amount receipt trigger. -/
def partnershipOrTrustAssistanceGate (c : Context) (beneficiaryOrPartner receivedQualifyingAmount : Prop) : Prop :=
  c.sectionApplies "101.4" ∧
    (beneficiaryOrPartner ∧ receivedQualifyingAmount)

/-- Section 101.5. Captures scope of non-related deeming for 99(d.1). -/
def nonRelatedDeemingDivision99Gate (c : Context) (applyingSection99D1 verifiedOtherwiseRelatedCorporationException : Prop) : Prop :=
  c.sectionApplies "101.5" ∧
    (applyingSection99D1 ∧ verifiedOtherwiseRelatedCorporationException)

/-- Section 101.6. Captures election context for otherwise included amount. -/
def assistanceElectionGate (c : Context) (receivedAmountInTaxationYear otherwiseIncludedInIncome qualifiesForElection : Prop) : Prop :=
  c.sectionApplies "101.6" ∧
    (receivedAmountInTaxationYear ∧ otherwiseIncludedInIncome ∧ qualifiesForElection)

/-- Section 101.7. Captures least-of caps, including nil on prior-year disposition. -/
def electedAmountCeiling (c : Context) (propertyDisposedBeforeYear : Prop) (electedAmount amountReceived unrestrictedCapitalCost : Rat) : Prop :=
  c.sectionApplies "101.7" ∧
    (electedAmount ≤ amountReceived ∧ electedAmount ≤ unrestrictedCapitalCost ∧ (propertyDisposedBeforeYear → electedAmount ≤ 0))

/-- Section 101.7.1. Captures actual post-2016 repayment gate for section 93.18 deemed earlier repayment. -/
def repaidAssistanceTransition (c : Context) (qualifyingRepaidAmount : Prop) (repaymentDate : Nat) : Prop :=
  c.sectionApplies "101.7.1" ∧
    (qualifyingRepaidAmount ∧ 20161231 < repaymentDate)

/-- Section 101.7.2. Captures section 130(a) deduction prohibition scope. -/
def deductionDisallowedForSpecifiedRepayment (c : Context) (repaidAssistanceUnder10171 relevantTaxYearVerified : Prop) : Prop :=
  c.sectionApplies "101.7.2" ∧
    (repaidAssistanceUnder10171 ∧ relevantTaxYearVerified)

/-- Section 101.8. Captures acquisition and required-payment trigger. -/
def prescribedPropertyAcquisitionAgreementGate (c : Context) (acquiringPrescribedProperty qualifyingAgreementRequiresPayment : Prop) : Prop :=
  c.sectionApplies "101.8" ∧
    (acquiringPrescribedProperty ∧ qualifyingAgreementRequiresPayment)

/-- Section 101.9. Captures qualifying hypothetical capital expenditure context. -/
def capitalExpenditureHypotheticalPropertyGate (c : Context) (capitalExpenditure wouldQualifyIfPrescribedPropertyAcquired : Prop) : Prop :=
  c.sectionApplies "101.9" ∧
    (capitalExpenditure ∧ wouldQualifyIfPrescribedPropertyAcquired)

/-- Section 102. Captures former amortization deduction recognition. -/
def priorAmortizationRecognitionGate (c : Context) (amortizationDeductionUnderNamedProvision : Prop) : Prop :=
  c.sectionApplies "102" ∧
    (amortizationDeductionUnderNamedProvision)

/-- Section 103. Captures deduction and capital-payment conditions. -/
def resourceDeductionCapitalTreatmentGate (c : Context) (deductedUnder155Or156 paymentOnCapitalCost : Prop) : Prop :=
  c.sectionApplies "103" ∧
    (deductedUnder155Or156 ∧ paymentOnCapitalCost)

/-- Section 104. Captures application to depreciable vessel dispositions subject to rules. -/
def depreciableVesselDisposition (c : Context) (vesselDisposed depreciableProperty regulatoryOverride : Prop) : Prop :=
  c.sectionApplies "104" ∧
    (vesselDisposed ∧ depreciableProperty ∧ ¬ regulatoryOverride)

/-- Section 104.1. Captures recapture trigger tied to section 94 taxable amount. -/
def recaptureIncomeInclusionContext (c : Context) (section94IncomeInclusionForPrescribedClass : Prop) : Prop :=
  c.sectionApplies "104.1" ∧
    (section94IncomeInclusionForPrescribedClass)

/-- Section 104.1.1. Captures partnership inclusion context. -/
def partnershipSpecialBusinessIncomeContext (c : Context) (partnership verifiedQualifyingBusinessIncomeComponent : Prop) : Prop :=
  c.sectionApplies "104.1.1" ∧
    (partnership ∧ verifiedQualifyingBusinessIncomeComponent)

/-- Section 104.2. Captures geographic computation dependency. -/
def quebecIncomeCalculationDependency (c : Context) (applying1041Or10411 verifiedGeographicIncomeAllocation : Prop) : Prop :=
  c.sectionApplies "104.2" ∧
    (applying1041Or10411 ∧ verifiedGeographicIncomeAllocation)

/-- Section 104.3. Captures acquisition event for divisional special rule. -/
def acquiredDepreciablePropertyDivisionGate (c : Context) (taxpayerOrPartnership acquiredDepreciableProperty : Prop) : Prop :=
  c.sectionApplies "104.3" ∧
    (taxpayerOrPartnership ∧ acquiredDepreciableProperty)

/-- Section 104.4. Captures applicable taxpayer class and business-income context. -/
def individualOrCorporationBusinessInclusion (c : Context) (individualOrCorporation qualifyingBusinessIncomeInclusion : Prop) : Prop :=
  c.sectionApplies "104.4" ∧
    (individualOrCorporation ∧ qualifyingBusinessIncomeInclusion)

/-- Section 104.5. Captures business-income inclusion context for partnerships. -/
def partnershipBusinessIncomeInclusion (c : Context) (partnership qualifyingFiscalPeriodInclusion : Prop) : Prop :=
  c.sectionApplies "104.5" ∧
    (partnership ∧ qualifyingFiscalPeriodInclusion)

/-- Section 104.6. Captures territorial allocation under sections 104.4 and 104.5. -/
def geographicIncomeComputationDependency (c : Context) (applying1044Or1045 verifiedGeographicIncomeAllocation : Prop) : Prop :=
  c.sectionApplies "104.6" ∧
    (applying1044Or1045 ∧ verifiedGeographicIncomeAllocation)

/-- Section 111. Captures direct shareholder branch of benefit inclusion. -/
def shareholderBenefitDirectBranch (c : Context) (corporationConferredBenefit directShareholder verifiedNoException : Prop) : Prop :=
  c.sectionApplies "111" ∧
    (corporationConferredBenefit ∧ directShareholder ∧ verifiedNoException)

/-- Section 111.1. Captures benefit value deemed to equal adjusted forgiven amount. -/
def settledObligationBenefitValue (c : Context) (obligationSettledOrExtinguished : Prop) (verifiedAdaptedForgivenAmount benefitValue : Rat) : Prop :=
  c.sectionApplies "111.1" ∧
    (obligationSettledOrExtinguished ∧ benefitValue = verifiedAdaptedForgivenAmount)

/-- Section 112. Captures exception to section 111 for amount deemed dividend. -/
def benefitAlreadyDeemedDividend (c : Context) (benefitConferredByCorporation benefitAmountDeemedDividend : Prop) : Prop :=
  c.sectionApplies "112" ∧
    (benefitConferredByCorporation ∧ benefitAmountDeemedDividend)

/-- Section 112.1. Captures fair market value income inclusion. -/
def stockDividendFairMarketValueInclusion (c : Context) (qualifyingStockDividend : Prop) (fairMarketValue incomeInclusion : Rat) : Prop :=
  c.sectionApplies "112.1" ∧
    (qualifyingStockDividend ∧ incomeInclusion = fairMarketValue)

/-- Section 112.3. Captures expense class and company payment trigger. -/
def costPaidForPersonBenefitContext (c : Context) (purchasePropertyOrServiceCostOrLeasePayment verifiedCompanyPaymentCondition : Prop) : Prop :=
  c.sectionApplies "112.3" ∧
    (purchasePropertyOrServiceCostOrLeasePayment ∧ verifiedCompanyPaymentCondition)

/-- Section 112.3.1. Captures dependency on expanded shareholder definition. -/
def contemplatedShareholderScope (c : Context) (applyingNamedBenefitProvisions verifiedContemplatedShareholderBranch : Prop) : Prop :=
  c.sectionApplies "112.3.1" ∧
    (applyingNamedBenefitProvisions ∧ verifiedContemplatedShareholderBranch)

/-- Section 112.3.2. Captures foreign entity and governing-law prerequisites. -/
def foreignCorporationLegalChangeScope (c : Context) (originalCorporationNonresident qualifyingForeignLaw : Prop) : Prop :=
  c.sectionApplies "112.3.2" ∧
    (originalCorporationNonresident ∧ qualifyingForeignLaw)

/-- Section 113. Captures shareholder connection and debt trigger. -/
def shareholderLoanInclusionGate (c : Context) (shareholderOrQualifyingConnectedPersonOrPartnership qualifyingLoanOrDebt : Prop) : Prop :=
  c.sectionApplies "113" ∧
    (shareholderOrQualifyingConnectedPersonOrPartnership ∧ qualifyingLoanOrDebt)

/-- Section 113.1. Captures statutory loan class and priority override. -/
def pertinentLoanOrIndebtednessGate (c : Context) (loanReceivedOrDebtIncurred qualifyingElectionAndConditions section12719Override : Prop) : Prop :=
  c.sectionApplies "113.1" ∧
    (loanReceivedOrDebtIncurred ∧ qualifyingElectionAndConditions ∧ ¬ section12719Override)

/-- Section 113.2. Captures election treatment linked to federal provision. -/
def electionFederalTimingDependency (c : Context) (section1131Election federalProvisionApplies : Prop) : Prop :=
  c.sectionApplies "113.2" ∧
    (section1131Election ∧ federalProvisionApplies)

/-- Section 113.3. Captures partnership definition context relative to corporation. -/
def qualifyingCanadianPartnershipDefinitionGate (c : Context) (partnership qualifyingCanadianCorporation verifiedDefinedRelationship : Prop) : Prop :=
  c.sectionApplies "113.3" ∧
    (partnership ∧ qualifyingCanadianCorporation ∧ verifiedDefinedRelationship)

/-- Section 113.4. Captures debt and arrangement scope for deemed loans. -/
def intendedBorrowerFundingArrangementGate (c : Context) (borrowerOwesDebt qualifyingFundingArrangement : Prop) : Prop :=
  c.sectionApplies "113.4" ∧
    (borrowerOwesDebt ∧ qualifyingFundingArrangement)

/-- Section 113.5. Captures prior deemed loan prerequisite. -/
def priorDeemedLoanGate (c : Context) (section1134PreviouslyApplied shareholderDebt priorDeemedLoans : Prop) : Prop :=
  c.sectionApplies "113.5" ∧
    (section1134PreviouslyApplied ∧ shareholderDebt ∧ priorDeemedLoans)

/-- Section 113.6. Captures use of signed amount before section 7.5 and absolute-value repayment. -/
def negativeRawAmountDeemedRepayment (c : Context) (rawSection1134Amount repaymentAmount : Rat) : Prop :=
  c.sectionApplies "113.6" ∧
    (rawSection1134Amount < 0 ∧ repaymentAmount = -rawSection1134Amount)

/-- Section 113.7. Captures linked funder definition dependency. -/
def funderDefinitionDependsOnArrangement (c : Context) (verifiedFundingArrangementClass identifiedFunderUnderThatClass : Prop) : Prop :=
  c.sectionApplies "113.7" ∧
    (verifiedFundingArrangementClass ∧ identifiedFunderUnderThatClass)

/-- Section 114. Captures ordinary lending exception and inclusive 90% threshold on verified inputs. -/
def ordinaryLoanBusinessException (c : Context) (loanMadeInOrdinaryCourse bonaFideReasonableTimeRepaymentArrangements lenderOrdinarilyLendsMoney : Prop) (minimumArmLengthOutstandingBalance totalRelevantLoans : Rat) : Prop :=
  c.sectionApplies "114" ∧
    (loanMadeInOrdinaryCourse ∧ bonaFideReasonableTimeRepaymentArrangements ∧ lenderOrdinarilyLendsMoney ∧ totalRelevantLoans * 90 ≤ minimumArmLengthOutstandingBalance * 100)

/-- Section 114.1. Captures available trust branch and corporate lender test. -/
def trustLoanExceptionGate (c : Context) (loanOrDebtInRespectOfTrust privateCorporateLenderOrCreditor verifiedRemainingConditions : Prop) : Prop :=
  c.sectionApplies "114.1" ∧
    (loanOrDebtInRespectOfTrust ∧ privateCorporateLenderOrCreditor ∧ verifiedRemainingConditions)

/-- Section 115. Captures repayment within one year and no series condition. -/
def repaidWithinYearException (c : Context) (repaidWithinOneYearAfterRelevantLenderOrCreditorYearEnd repaymentPartOfSeries : Prop) : Prop :=
  c.sectionApplies "115" ∧
    (repaidWithinOneYearAfterRelevantLenderOrCreditorYearEnd ∧ ¬ repaymentPartOfSeries)

/-- Section 116. Captures Canadian corporate or all-Canadian-corporate partnership borrower route. -/
def canadianCorporateBorrowerException (c : Context) (canadianResidentCorporateBorrower partnershipAllMembersCanadianResidentCorporations : Prop) : Prop :=
  c.sectionApplies "116" ∧
    (canadianResidentCorporateBorrower ∨ partnershipAllMembersCanadianResidentCorporations)

/-- Section 116.1. Captures employment prerequisite for specified employee deeming. -/
def partnershipSpecifiedEmployeeGate (c : Context) (employeeOfPartnership verifiedDeemingCondition : Prop) : Prop :=
  c.sectionApplies "116.1" ∧
    (employeeOfPartnership ∧ verifiedDeemingCondition)

/-- Section 117. Captures automobile availability trigger for shareholder benefit. -/
def automobileAvailableShareholderBenefit (c : Context) (corporationMadeAutomobileAvailableInYear shareholderOrRelatedPerson : Prop) : Prop :=
  c.sectionApplies "117" ∧
    (corporationMadeAutomobileAvailableInYear ∧ shareholderOrRelatedPerson)

/-- Section 118. Captures division’s income computation scope. -/
def shareholderBenefitIncomeScope (c : Context) (appliesOneOfSections111Through117 qualifyingShareholderPersonOrPartnership : Prop) : Prop :=
  c.sectionApplies "118" ∧
    (appliesOneOfSections111Through117 ∧ qualifyingShareholderPersonOrPartnership)

/-- Section 119. Captures deemed share dividend and domestic or foreign deduction exception. -/
def incomeDebtPaymentDeemedDividend (c : Context) (interestOrDividendOnIncomeBondOrDebenture deductibleInApplicableJurisdiction : Prop) : Prop :=
  c.sectionApplies "119" ∧
    (interestOrDividendOnIncomeBondOrDebenture ∧ ¬ deductibleInApplicableJurisdiction)

/-- Section 119.1. Captures deemed recipient of benefit for section 111. -/
def deemedBenefitUnder4873 (c : Context) (personOrPartnershipReferredToInSection4873 : Prop) : Prop :=
  c.sectionApplies "119.1" ∧
    (personOrPartnershipReferredToInSection4873)

end QuebecLaw.TaxationAct.Provisions611To730
