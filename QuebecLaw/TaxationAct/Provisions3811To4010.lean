namespace QuebecLaw.TaxationAct.Provisions3811To4010

/-- Verify the applicable pension plan, statutory edition, regulations and savings independently. -/
def inApplicableEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- I-3, s. 776.1.19. Positive excess of maximum annual credit over statutory pre-credit tax payable. -/
def unusedCorporateCreditPortion (maximumEntitlement taxPayableBeforeSpecifiedDeductions : Nat) : Nat :=
  maximumEntitlement - taxPayableBeforeSpecifiedDeductions

/-- I-3, s. 776.1.20. Qualified-wage credit rate by starting year and certified proportions, in basis points. -/
def corporateQualifiedWageCreditRate (startYear : Nat) (certifiedProportionsAtLeastHalf : Bool) : Nat :=
  if startYear < 2025 then 600 else if startYear = 2025 then 700 else if startYear = 2026 then (if certifiedProportionsAtLeastHalf then 400 else 800) else if startYear = 2027 then (if certifiedProportionsAtLeastHalf then 450 else 900) else if certifiedProportionsAtLeastHalf then 500 else 1000

/-- I-3, s. 776.1.21. Twenty preceding and conditionally three following taxation years. -/
def corporateWageCreditCarryWindows (claimYearEnd : Nat) (qualifyingPayment : Prop) (beforeYears afterYears : Nat) : Prop :=
  qualifyingPayment ∧ beforeYears ≤ 20 ∧ (afterYears = 0 ∨ (20150326 < claimYearEnd ∧ afterYears ≤ 3))

/-- I-3, s. 776.1.22. Earlier unused portions applied first. -/
def corporateWageCreditOrdering (earlierUnusedPortionsAlreadyDeducted : Prop) : Prop :=
  earlierUnusedPortionsAlreadyDeducted

/-- I-3, s. 776.1.23. Reduces unused wage credits from preceding years by prescribed adjustment. -/
def priorWageCreditRefundReduction (otherwiseDeductible statutoryReduction : Nat) : Nat :=
  otherwiseDeductible - statutoryReduction

/-- I-3, s. 776.1.24. Reduces claim based on following years’ unused wage credits by applicable adjustment. -/
def followingWageCreditRefundReduction (otherwiseDeductible statutoryReduction : Nat) : Nat :=
  otherwiseDeductible - statutoryReduction

/-- I-3, s. 776.1.25. Limits relevant wage-linked amounts for following-year reduction. -/
def qualifiedWageAttributionThreshold (amountQualifiesAndIsAttributableFor776_1_24 : Prop) : Prop :=
  amountQualifiesAndIsAttributableFor776_1_24

/-- I-3, s. 776.1.26. Special deemed year of use for carryover deductions. -/
def wageCreditDeemedOriginYear (underCorporateWageCreditTitle allocatedToUnusedOriginYear : Prop) : Prop :=
  underCorporateWageCreditTitle ∧ allocatedToUnusedOriginYear

/-- I-3, s. 776.1.27. Certification threshold for eligible employee of centre. -/
def financialCentreEligibleEmployeeGate (employee certificateIssuedForEmployeeAndPeriod : Prop) : Prop :=
  employee ∧ certificateIssuedForEmployeeAndPeriod

/-- I-3, s. 776.1.28. Exact 24% credit on certified qualified centre wages. -/
def financialCentreQualifiedWageCredit (credit qualifiedWages : Nat) : Prop :=
  100 * credit = 24 * qualifiedWages

/-- I-3, s. 776.1.29. Carryover gateway for financial centre unused credits. -/
def financialCentreCreditCarryGate (financialCentreCertificateValid qualifyingCarryYear : Prop) : Prop :=
  financialCentreCertificateValid ∧ qualifyingCarryYear

/-- I-3, s. 776.1.30. Earlier center credit portions deducted first. -/
def financialCentreCreditOrdering (earlierUnusedPortionsDeducted : Prop) : Prop :=
  earlierUnusedPortionsDeducted

/-- I-3, s. 776.1.31. Prior financial center unused credits reduced by statutory adjustment. -/
def financialCentrePriorCreditReduction (priorCreditAvailable legalReduction : Nat) : Nat :=
  priorCreditAvailable - legalReduction

/-- I-3, s. 776.1.32. Following-year financial center unused credits reduced by statutory adjustment. -/
def financialCentreLaterCreditReduction (laterCreditAvailable legalReduction : Nat) : Nat :=
  laterCreditAvailable - legalReduction

/-- I-3, s. 776.1.33. Qualified wage amount attribution for section 776.1.32. -/
def financialCentreWageRefundAttributionGate (precedingYearQualifiedWages attributionTest : Prop) : Prop :=
  precedingYearQualifiedWages ∧ attributionTest

/-- I-3, s. 776.1.34. Carryover tax credit treated according to its source year. -/
def financialCentreCreditDeemedOriginYear (financialCentreCredit deducedFromUnusedOriginYear : Prop) : Prop :=
  financialCentreCredit ∧ deducedFromUnusedOriginYear

/-- I-3, s. 776.1.35. Later of twelve months after filing due date and three months after certificate issue. -/
def financialCentreCreditDocumentDeadline (twelveMonthsAfterFilingDue threeMonthsAfterCertificateIssue : Nat) : Nat :=
  max twelveMonthsAfterFilingDue threeMonthsAfterCertificateIssue

/-- I-3, s. 776.1.36. Authorized investment certificate classification threshold. -/
def authorizedInvestmentCertificateGate (certificateIssuedForTitle certificateValidForCorporateInvestment : Prop) : Prop :=
  certificateIssuedForTitle ∧ certificateValidForCorporateInvestment

/-- I-3, s. 776.1.37. Threshold for attributing eligible investments under Title and Part III.6.7. -/
def eligibleInvestmentOwnershipAttribution (qualifiedInvestor eligibleInvestmentInCorporation : Prop) : Prop :=
  qualifiedInvestor ∧ eligibleInvestmentInCorporation

/-- I-3, s. 776.1.38. 30% of qualifying investment amount capped at $750,000. -/
def eligibleInvestmentCreditRatio (credit aggregatedEligibleInvestmentDollars : Nat) : Prop :=
  100 * credit = 30 * min 750000 aggregatedEligibleInvestmentDollars

/-- I-3, s. 776.1.39. Prior twenty-year and conditionally three following-year carry windows. -/
def eligibleInvestmentCreditCarryWindows (taxYearEnd : Nat) (priorYears followingYears : Nat) : Prop :=
  priorYears ≤ 20 ∧ (followingYears = 0 ∨ (20201231 < taxYearEnd ∧ followingYears ≤ 3))

/-- I-3, s. 776.1.40. Apply oldest unused investment credits first. -/
def investmentCreditEarliestFirst (earlierUnusedInvestmentCreditPortionsDeducted : Prop) : Prop :=
  earlierUnusedInvestmentCreditPortionsDeducted

/-- I-3, s. 776.1.41. Threshold for statutory adjustment to later-year investment credit carry. -/
def laterYearInvestmentCreditAdjustmentGate (laterYearCarryClaim statutoryReductionEvent : Prop) : Prop :=
  laterYearCarryClaim ∧ statutoryReductionEvent

/-- I-3, s. 776.1.42. Carryover investment credit treated according to source year. -/
def eligibleInvestmentDeemedCreditYear (usedCreditFromOtherTaxYear allocatedToOriginYear : Prop) : Prop :=
  usedCreditFromOtherTaxYear ∧ allocatedToOriginYear

/-- I-3, s. 776.6. Individual research credit definition scope. -/
def individualResearchCreditDefinitionGate (individualNotTrust qualifiedResearchCreditAmount : Prop) : Prop :=
  individualNotTrust ∧ qualifiedResearchCreditAmount

/-- I-3, s. 776.7. Selected security classes used in research-financing Titles V and V.1. -/
def researchFinancingQualifyingSecurityTypes (share debtInstrument prescribedOtherSecurity : Prop) : Prop :=
  share ∨ debtInstrument ∨ prescribedOtherSecurity

/-- I-3, s. 776.8. Partnership deemed person and fiscal period its taxation year. -/
def partnershipResearchTaxYearDeeming (partnershipWithinTitleVOrV_1 : Prop) : Prop :=
  partnershipWithinTitleVOrV_1

/-- I-3, s. 776.9. Written research financing contract classification threshold. -/
def researchFinancingWrittenContractGate (writtenContract qualifyingResearchFinancingPayment : Prop) : Prop :=
  writtenContract ∧ qualifyingResearchFinancingPayment

/-- I-3, s. 776.9.1. Qualifying security transition threshold under Titles V and V.1. -/
def replacementResearchSecurityThreshold (qualifiedShareOrDebtSecurity qualifyingReplacementTransaction : Prop) : Prop :=
  qualifiedShareOrDebtSecurity ∧ qualifyingReplacementTransaction

/-- I-3, s. 776.9.2. Adds section 776.10 or 776.18 designation consideration to security issue consideration. -/
def designationIncludedInSecurityConsideration (ordinaryConsideration coveredDesignationConsideration : Nat) : Nat :=
  ordinaryConsideration + coveredDesignationConsideration

/-- I-3, s. 776.10. Issuer and qualifying security gate for research designation. -/
def researchSecurityDesignationThreshold (taxableCanadianIssuer qualifyingSecurityIssued : Prop) : Prop :=
  taxableCanadianIssuer ∧ qualifyingSecurityIssued

/-- I-3, s. 776.11. No further designation after designation for security. -/
def researchSecurityNoRepeatDesignation (alreadyDesignatedUnder776_10 : Prop) : Prop :=
  alreadyDesignatedUnder776_10

/-- I-3, s. 776.12. Trust beneficiary threshold for security/designation allocation. -/
def trustBeneficiaryResearchSecurityThreshold (individualNotBrokerOrDealer trustBeneficiary : Prop) : Prop :=
  individualNotBrokerOrDealer ∧ trustBeneficiary

/-- I-3, s. 776.13. Partnership member threshold for qualifying security allocation. -/
def partnershipMemberResearchSecurityThreshold (individualNotBrokerOrDealer partnershipMember : Prop) : Prop :=
  individualNotBrokerOrDealer ∧ partnershipMember

/-- I-3, s. 776.14. First holder treatment for qualifying designated securities. -/
def designatedResearchSecurityFirstHolderGate (firstHolderInAcquisitionYear designationMade : Prop) : Prop :=
  firstHolderInAcquisitionYear ∧ designationMade

/-- I-3, s. 776.15. Reduces initial qualifying security cost by designated amount. -/
def designatedResearchSecurityNetCost (ordinaryCost designatedReduction : Nat) : Nat :=
  ordinaryCost - designatedReduction

/-- I-3, s. 776.16. Positive excess when statutory reduction exceeds cost. -/
def designatedSecurityExcessInclusionMagnitude (ordinaryCost reduction : Nat) : Nat :=
  reduction - ordinaryCost

/-- I-3, s. 776.17. Individual research credit deduction threshold and aggregate cap. -/
def individualResearchDeductionThreshold (individualNotTrust eligibleResearchCreditAggregate : Prop) : Prop :=
  individualNotTrust ∧ eligibleResearchCreditAggregate

/-- I-3, s. 776.18. Qualifying corporation first-holder cost adjustment threshold. -/
def corporateFirstHolderResearchThreshold (corporation firstHolderInAcquisitionYear qualifyingDesignation : Prop) : Prop :=
  corporation ∧ firstHolderInAcquisitionYear ∧ qualifyingDesignation

/-- I-3, s. 776.19. First holder of share with specified designation receives special cost treatment. -/
def shareFirstHolderDesignationThreshold (firstHolderOfShare qualifyingShareDesignation : Prop) : Prop :=
  firstHolderOfShare ∧ qualifyingShareDesignation

/-- I-3, s. 776.20. Positive excess classified as capital gain or ordinary inclusion by property type. -/
def corporateResearchBasisExcessCharacter (capitalProperty : Bool) (ordinaryCost reduction : Nat) : Nat × Nat :=
  if capitalProperty then (reduction - ordinaryCost, 0) else (0, reduction - ordinaryCost)

/-- I-3, s. 776.41.1. Ordinary eligibility depends on relevant spouse status and separation rule. -/
def eligibleSpouseOrdinaryThreshold (coveredSpouseAtRelevantTime separatedWithinStatutoryMeaning : Prop) : Prop :=
  coveredSpouseAtRelevantTime ∧ ¬ separatedWithinStatutoryMeaning

/-- I-3, s. 776.41.2. Separation must result from breakdown for at least 90 days including relevant date. -/
def separationBreakdownMinimumDays (dueToMarriageBreakdown : Prop) (separatePeriodDays : Nat) : Prop :=
  dueToMarriageBreakdown ∧ 90 ≤ separatePeriodDays

/-- I-3, s. 776.41.3. Special rule where more than one spouse would qualify. -/
def multipleEligibleSpouseCoordinationTrigger (otherwiseEligibleCount : Nat) : Prop :=
  1 < otherwiseEligibleCount

/-- I-3, s. 776.41.4. Special definition of taxation year for spouse eligibility. -/
def eligibleSpouseYearReading (applyingSections776_41_1To3 : Prop) : Prop :=
  applyingSections776_41_1To3

/-- I-3, s. 776.41.5. Transfer formula A minus B. -/
def spouseUnusedCreditTransferAmount (eligibleDeductions spouseTaxOtherwisePayable : Int) : Int :=
  eligibleDeductions - spouseTaxOtherwisePayable

/-- I-3, s. 776.41.6. Special prorating rule for taxpayer under sections 22 or 25. -/
def spousalTransferProrationThreshold (withinSection22Or25SecondParagraph : Prop) : Prop :=
  withinSection22Or25SecondParagraph

/-- I-3, s. 776.41.7. Adjusted spouse-credit rules for part-year residents. -/
def spousalTransferPartYearResidenceRules (canadianResidentOnlyPartYear : Prop) : Prop :=
  canadianResidentOnlyPartYear

/-- I-3, s. 776.41.8. Excludes ordinary spousal deduction in specified nonresident computation. -/
def spousalTransferNonresidentExclusion (withinSection26SecondParagraph : Prop) : Prop :=
  withinSection26SecondParagraph

/-- I-3, s. 776.41.9. Death-year transfer deduction restricted to ordinary return. -/
def spousalTransferDeathReturnGate (taxpayerDiedDuringYear ordinaryRequiredReturn : Prop) : Prop :=
  taxpayerDiedDuringYear ∧ ordinaryRequiredReturn

/-- I-3, s. 776.41.10. Special period restriction for bankruptcy-year spousal credit. -/
def spousalTransferBankruptcyPeriodGate (bankruptcyDuringCalendarYear qualifyingTaxYear : Prop) : Prop :=
  bankruptcyDuringCalendarYear ∧ qualifyingTaxYear

/-- I-3, s. 776.41.11. Deemed use in spouse’s own future-year credit calculations. -/
def spouseDeemedUseOfTransferredCredits (individualDeductedTransfer attributableToListedDeduction : Prop) : Prop :=
  individualDeductedTransfer ∧ attributableToListedDeduction

/-- I-3, s. 776.41.12. Designation underpinning student transfer. -/
def designatedEducationInstitutionGate (recognizedByDesignatingMinister : Prop) : Prop :=
  recognizedByDesignatingMinister

/-- I-3, s. 776.41.13. Special study recognition threshold for major functional deficiency. -/
def majorFunctionalDeficiencyStudyRecognitionGate (majorFunctionalDeficiency underPrescribedFinancialAssistanceRegulation : Prop) : Prop :=
  majorFunctionalDeficiency ∧ underPrescribedFinancialAssistanceRegulation

/-- I-3, s. 776.41.14. Parent/student credit transfer ceiling A minus B minus C. -/
def parentStudentCreditCeiling (termBaseTaxAmount studentReductions otherStatutoryReduction : Int) : Int :=
  termBaseTaxAmount - studentReductions - otherStatutoryReduction

/-- I-3, s. 776.41.15. Combined parent deductions constrained by transfer ceiling for same student. -/
def sharedStudentTransferLimit (firstParentContribution secondParentContribution studentMaximum : Nat) : Prop :=
  firstParentContribution + secondParentContribution ≤ studentMaximum

/-- I-3, s. 776.41.16. Special tax allocation for parent credit. -/
def studentParentCreditProrationThreshold (taxpayerUnderSection22Or25SecondParagraph : Prop) : Prop :=
  taxpayerUnderSection22Or25SecondParagraph

/-- I-3, s. 776.41.17. Part-year residence adjustment for parent credit. -/
def studentParentCreditPartYearResidenceGate (canadianResidentOnlyPartYear : Prop) : Prop :=
  canadianResidentOnlyPartYear

/-- I-3, s. 776.41.18. Ordinary parent transfer deduction inapplicable for specified section 26 computation. -/
def studentParentCreditNonresidentExclusion (withinSection26SecondParagraph : Prop) : Prop :=
  withinSection26SecondParagraph

/-- I-3, s. 776.41.19. Bankruptcy-year limitation for section 776.41.14 deduction. -/
def studentParentBankruptcyCreditGate (bankruptcyDuringCalendarYear onStatutorilyPermittedReturn : Prop) : Prop :=
  bankruptcyDuringCalendarYear ∧ onStatutorilyPermittedReturn

/-- I-3, s. 776.41.20. Death-year parent credit on ordinary return only. -/
def studentParentDeathCreditGate (deathDuringTaxationYear ordinaryRequiredReturn : Prop) : Prop :=
  deathDuringTaxationYear ∧ ordinaryRequiredReturn

/-- I-3, s. 776.41.21. Tuition credit transfer to parent or grandparent threshold. -/
def tuitionTransferRecipientGate (parentOrGrandparent validTransfer : Prop) : Prop :=
  parentOrGrandparent ∧ validTransfer

/-- I-3, s. 776.41.22. Special taxation proportion for section 776.41.21. -/
def tuitionTransferProrationGate (taxpayerUnderSection22Or25SecondParagraph : Prop) : Prop :=
  taxpayerUnderSection22Or25SecondParagraph

/-- I-3, s. 776.41.23. Part-year adjustment for transferred tuition credit. -/
def tuitionTransferPartYearResidenceGate (canadianResidentOnlyPartYear : Prop) : Prop :=
  canadianResidentOnlyPartYear

/-- I-3, s. 776.41.24. Excludes section 776.41.21 for specified nonresident computation. -/
def tuitionTransferNonresidentExclusion (withinSection26SecondParagraph : Prop) : Prop :=
  withinSection26SecondParagraph

/-- I-3, s. 776.41.25. Bankruptcy-year limitation for tuition transfer. -/
def tuitionTransferBankruptcyGate (bankruptcyDuringCalendarYear onPermittedReturn : Prop) : Prop :=
  bankruptcyDuringCalendarYear ∧ onPermittedReturn

/-- I-3, s. 776.41.26. Death-year tuition transfer restricted to ordinary return. -/
def tuitionTransferDeathGate (deathDuringTaxYear ordinaryRequiredReturn : Prop) : Prop :=
  deathDuringTaxYear ∧ ordinaryRequiredReturn

/-- I-3, s. 776.42. Minimum tax rule when otherwise payable tax is below minimum. -/
def minimumTaxOtherwiseShortfallGate (ordinaryTax minimumTax : Int) : Prop :=
  ordinaryTax < minimumTax

/-- I-3, s. 776.43. Extends minimum tax to specified residence classes. -/
def minimumTaxSpecialResidenceScope (withinSection22_25Or26SecondParagraph : Prop) : Prop :=
  withinSection22_25Or26SecondParagraph

/-- I-3, s. 776.45. Excludes specified separate returns from minimum tax. -/
def minimumTaxExcludedSeparateReturn (filedListedSeparateReturn : Prop) : Prop :=
  filedListedSeparateReturn

/-- I-3, s. 776.46. Minimum tax formula multiplied by 10,000 for exact calculation. -/
def minimumTaxFormulaScaled (rateBasisPoints adjustedTaxableIncome exemption basicDeduction additionalTax : Int) : Int :=
  rateBasisPoints * (adjustedTaxableIncome - exemption) - 10000 * basicDeduction + 10000 * additionalTax

/-- I-3, s. 776.46.1. Annual indexation of $175,000 base exemption after 2024. -/
def minimumTaxExemptionIndexationScope (uses175000Exemption : Prop) (taxYear : Nat) : Prop :=
  uses175000Exemption ∧ 2024 < taxYear

/-- I-3, s. 776.50. Rental/lease property categories use prescribed classifications. -/
def minimumTaxRentalPropertyClassification (rentalProperty leasingProperty : Prop) : Prop :=
  rentalProperty ∨ leasingProperty

/-- I-3, s. 776.51. Counterfactual taxable income under minimum tax adjustments. -/
def minimumTaxAdjustedIncomeScope (ordinaryTaxableIncomeOrCanadianTaxableIncome statutoryAdjustmentsApplied : Prop) : Prop :=
  ordinaryTaxableIncomeOrCanadianTaxableIncome ∧ statutoryAdjustmentsApplied

/-- I-3, s. 776.53. Initial qualification for minimum-tax rental deductions adjustment. -/
def minimumTaxRentalDeductionThreshold (specifiedDeductionUnder130OrListedSections qualifiesRentalCategory : Prop) : Prop :=
  specifiedDeductionUnder130OrListedSections ∧ qualifiesRentalCategory

/-- I-3, s. 776.54. Scope of second property deduction adjustment. -/
def minimumTaxLeasingDeductionThreshold (specifiedDeductionUnder130OrListedSections qualifiesApplicableProperty : Prop) : Prop :=
  specifiedDeductionUnder130OrListedSections ∧ qualifiesApplicableProperty

/-- I-3, s. 776.54.1. Positive excess for section 726.3 qualified investment component. -/
def minimumTaxInvestmentDeductionExcess (otherwiseDeduction eligibleInterestAndAdditionalInterest : Nat) : Nat :=
  otherwiseDeduction - eligibleInterestAndAdditionalInterest

/-- I-3, s. 776.55. Scope of specified resource deductions in adjusted taxable income. -/
def minimumTaxResourceDeductionThreshold (specifiedResourceDeduction qualifiesForAdjustment : Prop) : Prop :=
  specifiedResourceDeduction ∧ qualifiesForAdjustment

/-- I-3, s. 776.55.1. Fiscal-period gate for first partnership deduction adjustment. -/
def minimumTaxPartnershipAdjustmentThreshold (partnershipFiscalPeriodEndsInYear coveredFiscalPeriod : Prop) : Prop :=
  partnershipFiscalPeriodEndsInYear ∧ coveredFiscalPeriod

/-- I-3, s. 776.55.2. Partnership resource adjustment gate within qualifying fiscal period. -/
def minimumTaxPartnershipResourceAdjustmentThreshold (partnershipFiscalPeriodEndsInYear coveredResourcePartnershipAmount : Prop) : Prop :=
  partnershipFiscalPeriodEndsInYear ∧ coveredResourcePartnershipAmount

/-- I-3, s. 776.55.3. Aggregates deductions within special minimum-tax restriction rule. -/
def minimumTaxSpecialDeductionAggregate (statutorilyQualifyingAmounts : List Nat) : Nat :=
  statutorilyQualifyingAmounts.sum

/-- I-3, s. 776.56. Threshold for applying minimum-tax disposition computation changes. -/
def minimumTaxDispositionAdjustmentThreshold (onOrAfterJanuary1986 notCoveredBy484To484_6 : Prop) : Prop :=
  onOrAfterJanuary1986 ∧ notCoveredBy484To484_6

/-- I-3, s. 776.56.1. For qualifying dispositions replaces zero by 30% of gain under section 231.2. -/
def minimumTaxQualifiedDispositionCapitalGainRatio (amount gain : Nat) : Prop :=
  100 * amount = 30 * gain

/-- I-3, s. 776.57. Threshold for limiting enumerated resource deductions against resource income. -/
def minimumTaxResourceIncomeLimitationGate (enumeratedDeduction arisesFromCoveredProperty : Prop) : Prop :=
  enumeratedDeduction ∧ arisesFromCoveredProperty

/-- I-3, s. 776.57.1. Borrowing deduction limited to positive resource income excess and ordinary deduction. -/
def minTaxBorrowingResourceDeductionCap (otherwiseDeductible qualifyingIncome statutoryReduction : Nat) : Nat :=
  min otherwiseDeductible (qualifyingIncome - statutoryReduction)

/-- I-3, s. 776.58. Section 497 read without second paragraph in minimum-tax calculation. -/
def minimumTaxSection497Reading (minimumTaxAdjustedIncomeContext : Prop) : Prop :=
  minimumTaxAdjustedIncomeContext

/-- I-3, s. 776.59. Threshold for trust income deduction adjustments in minimum-tax calculation. -/
def minTaxTrustDeductionScope (trust listedIncomeDeduction : Prop) : Prop :=
  trust ∧ listedIncomeDeduction

/-- I-3, s. 776.60. Threshold for minimum-tax adjustments to otherwise deductible amount. -/
def minTaxTaxableIncomeDeductionAdjustmentGate (otherwiseDeductible statutoryDeductionCategory noException : Prop) : Prop :=
  otherwiseDeductible ∧ statutoryDeductionCategory ∧ noException

/-- I-3, s. 776.60.1. Substitutes whole amount for three-quarters in minimum tax calculation. -/
def minTaxCapitalGainsLossUsesWholeAmount (section726_9_4aAppliesForMinimumTax : Prop) : Prop :=
  section726_9_4aAppliesForMinimumTax

/-- I-3, s. 776.61. Limits deductions for minimum-tax taxable income to enumerated items. -/
def minTaxRestrictedDeductionCategories (onlyEnumeratedDeductions : Prop) : Prop :=
  onlyEnumeratedDeductions

/-- I-3, s. 776.61.0.1. Half of ordinary deduction for enumerated sections. -/
def minTaxSpecifiedDeductionHalf (allowed ordinary : Nat) : Prop :=
  2 * allowed = ordinary

/-- I-3, s. 776.61.0.2. Half deduction for qualified property-income borrowing subject to overlap exclusions. -/
def minTaxPropertyBorrowingDeductionHalf (eligibleBorrowing amountExcluded : Prop) (allowed ordinary : Nat) : Prop :=
  eligibleBorrowing ∧ ¬ amountExcluded ∧ 2 * allowed = ordinary

/-- I-3, s. 776.61.1. Lesser of ordinary section 336.6 deduction and amount recalculated using AMT rules. -/
def minTaxUnusedInvestmentExpenseCap (ordinaryDeduction adjustedCarryDeduction : Nat) : Nat :=
  min ordinaryDeduction adjustedCarryDeduction

/-- I-3, s. 776.64. Partnership deduction adjustment threshold in minimum tax. -/
def minTaxPartnershipDeductionAttributionGate (partnershipDeductedAmount relevantFiscalPeriod : Prop) : Prop :=
  partnershipDeductedAmount ∧ relevantFiscalPeriod

/-- I-3, s. 776.64.1. Purpose-based deeming of specified member for minimum tax. -/
def minTaxSpecifiedMemberDeemingPurposeGate (memberNotSpecified oneMainReasonIsSpecifiedTaxPurpose : Prop) : Prop :=
  memberNotSpecified ∧ oneMainReasonIsSpecifiedTaxPurpose

/-- I-3, s. 776.65. Uses one-half of specified ordinary credits within aggregate deduction. -/
def minTaxBasicDeductionHalfLimb (deduction ordinaryCredit : Nat) : Prop :=
  2 * deduction = ordinaryCredit

/-- I-3, s. 778. Trustee deemed agent and estate not a trust or succession. -/
def trusteeAgencyAndEstateClassGate (bankruptcyTrustee : Prop) : Prop :=
  bankruptcyTrustee

/-- I-3, s. 779. Special taxation year boundaries on bankruptcy. -/
def bankruptcyTaxYearBoundaryThreshold (individualBecomesBankrupt exceptedStatutoryPurpose : Prop) : Prop :=
  individualBecomesBankrupt ∧ ¬ exceptedStatutoryPurpose

/-- I-3, s. 780. Special treatment on absolute discharge despite specified return rules. -/
def absoluteDischargeRuleThreshold (taxpayerAbsolutelyDischarged : Prop) : Prop :=
  taxpayerAbsolutelyDischarged

/-- I-3, s. 781. Trustee and corporation solidarity limited by property held. -/
def corporateBankruptcyTaxLiabilityGate (corporateBankrupt taxYearEndsDuringBankruptcy trusteeHoldsProperty : Prop) : Prop :=
  corporateBankrupt ∧ taxYearEndsDuringBankruptcy ∧ trusteeHoldsProperty

/-- I-3, s. 781.1. Corporation deemed not associated for covered tax year. -/
def bankruptCorporationAssociationDisapplied (corporationTaxYearEndsDuringBankruptcy : Prop) : Prop :=
  corporationTaxYearEndsDuringBankruptcy

/-- I-3, s. 782. Trustee must file within 90 days from relevant calendar year end. -/
def trusteeReturnDeadlineDays : Nat :=
  90

/-- I-3, s. 782.1. Special computation threshold for cumulative gains after bankruptcy. -/
def bankruptcyCumulativeGainsScope (computing726_6CumulativeGainLimit qualifyingBankruptcyYear : Prop) : Prop :=
  computing726_6CumulativeGainLimit ∧ qualifyingBankruptcyYear

/-- I-3, s. 783. Trustee pays exigible tax on bankruptcy income. -/
def trusteeTaxPaymentDuty (taxExigibleOnBankruptcyIncome : Prop) : Prop :=
  taxExigibleOnBankruptcyIncome

/-- I-3, s. 784. Individual separate return obligation for bankruptcy tax year. -/
def bankruptIndividualSeparateReturnGate (individualBankruptDuringTaxationYear : Prop) : Prop :=
  individualBankruptDuringTaxationYear

/-- I-3, s. 785. Continued deemed bankruptcy treatment for estate actions after discharge. -/
def postDischargeEstateContinuedTreatment (trusteeContinuesEstateDealingsAfterDischarge : Prop) : Prop :=
  trusteeContinuesEstateDealingsAfterDischarge

/-- I-3, s. 785.0.1. Excluded rights or interests from migration rules. -/
def excludedEmigrationInterestThreshold (rightOrInterestUnderEligibleArrangement : Prop) : Prop :=
  rightOrInterestUnderEligibleArrangement

/-- I-3, s. 785.1. Immigration event triggers applicable year and property deeming rules. -/
def arrivalResidencyEventGate (taxpayerBecomesCanadianResident : Prop) : Prop :=
  taxpayerBecomesCanadianResident

/-- I-3, s. 785.1.1. Disapplies paragraph 785.1(b) if trust is resident for computing its income that year. -/
def immigrantTrustDispositionExceptionThreshold (trustResidentForIncomeComputationForYear : Prop) : Prop :=
  trustResidentForIncomeComputationForYear

/-- I-3, s. 785.2. Emigration triggers special tax year and property disposition rules. -/
def departureResidencyEventGate (taxpayerCeasesCanadianResidence : Prop) : Prop :=
  taxpayerCeasesCanadianResidence

/-- I-3, s. 785.2.1. Special nonresident departure rule for listed payment and instalment provisions. -/
def departingTaxpayerInstalmentScope (applyingListedInstalmentOrTaxPaymentRules : Prop) : Prop :=
  applyingListedInstalmentOrTaxPaymentRules

/-- I-3, s. 785.2.2. Returning resident election threshold. -/
def returningResidentPropertyElectionThreshold (individualNotTrust becomesResident ownsQualifyingPriorProperty : Prop) : Prop :=
  individualNotTrust ∧ becomesResident ∧ ownsQualifyingPriorProperty

/-- I-3, s. 785.2.2.1. Deems continuous taxable Canadian property through return for qualifying pre-March 5 departures. -/
def returningResidentHistoricalPropertyDeeming (emigrationDate : Nat) (taxableCanadianPropertyMarch4_2010 : Prop) : Prop :=
  emigrationDate < 20100305 ∧ taxableCanadianPropertyMarch4_2010

/-- I-3, s. 785.2.3. Threshold for special treatment of retained property on return. -/
def returningResidentRetainedPropertyThreshold (individualNotTrust becomesResident holdsPropertyAtReturn : Prop) : Prop :=
  individualNotTrust ∧ becomesResident ∧ holdsPropertyAtReturn

/-- I-3, s. 785.2.4. Coordination threshold after specified immigration/emigration deemed disposition. -/
def emigrationDeemedDispositionCoordination (individualNotTrust deemedDispositionUnderListedClause : Prop) : Prop :=
  individualNotTrust ∧ deemedDispositionUnderListedClause

/-- I-3, s. 785.2.5. Departure property reporting threshold for FMV above $25,000. -/
def departingPropertyReportingThreshold (ceasesCanadianResidence : Prop) (reportableFmvDollars : Nat) : Prop :=
  ceasesCanadianResidence ∧ 25000 < reportableFmvDollars

/-- I-3, s. 785.2.6. Prior prescribed notice required for proposed sale of qualifying specified immovable. -/
def immigratedTrustProposedSaleNoticeGate (interVivosTrust deemedPriorDispositionOfSpecifiedImmovable proposesActualDisposition : Prop) : Prop :=
  interVivosTrust ∧ deemedPriorDispositionOfSpecifiedImmovable ∧ proposesActualDisposition

/-- I-3, s. 785.2.7. Minister’s certificate requirement after notice and verification. -/
def trustNoticeMinisterCertificateGate (receivedRequiredTrustNotice verifiedTaxConditions : Prop) : Prop :=
  receivedRequiredTrustNotice ∧ verifiedTaxConditions

/-- I-3, s. 785.2.8. Purchaser threshold for notice-based liability rules. -/
def specifiedImmovablePurchaserThreshold (purchasedFromInterVivosTrust specifiedImmovable : Prop) : Prop :=
  purchasedFromInterVivosTrust ∧ specifiedImmovable

/-- I-3, s. 785.3. Historical continuity on qualifying corporate reorganization. -/
def corporateReorganizationContinuityThreshold (formedByQualifyingAmalgamationMergerOrReorganization : Prop) : Prop :=
  formedByQualifyingAmalgamationMergerOrReorganization

/-- I-3, s. 785.3.1. Deems no disposition and replacement share same security for enumerated purposes. -/
def qualifyingReplacementSecurityContinuity (qualifiedExchange receivedShareForOldShareOrSiftWindupInvestment : Prop) : Prop :=
  qualifiedExchange ∧ receivedShareForOldShareOrSiftWindupInvestment

/-- I-3, s. 785.4. First post-exchange taxation year definition. -/
def firstPostExchangeFundYearGate (taxYearBeginsImmediatelyAfterQualifyingExchange : Prop) : Prop :=
  taxYearBeginsImmediatelyAfterQualifyingExchange

/-- I-3, s. 776.46, second paragraph (a). The rate is in basis points. -/
def minimumTaxRate (year : Nat) : Option Nat :=
  if year < 2000 then none
  else if year = 2000 then some 2200
  else if year = 2001 then some 2075
  else if year = 2002 then some 2000
  else if year < 2017 then some 1600
  else if year < 2023 then some 1500
  else if year = 2023 then some 1400
  else some 1900

end QuebecLaw.TaxationAct.Provisions3811To4010
