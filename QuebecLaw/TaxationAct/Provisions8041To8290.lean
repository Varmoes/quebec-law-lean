namespace QuebecLaw.TaxationAct.Provisions8041To8290

/-- Verify the controlling legal edition, dates and historical or transitional applicability. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1129.27. Models application with necessary modifications of sections 1000 to 1014 to this Part, subject to the Part’s governing exception. -/
def administrationApplies27 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.27" ∧
    (source = "sections 1000 to 1014" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.27.0.1. Models the Fund identification under chapter F-3.1.2. -/
def fondactionFundDefinition (c : Context)
    (governedByFondactionAct : Prop)
    : Prop :=
  c.sectionApplies "1129.27.0.1" ∧
    (governedByFondactionAct)

/-- Section 1129.27.0.2. Models the 15% rate above $80 million for June 2003 through May 2004. -/
def fondaction2003ShareTax (c : Context)
    (coveredYearAndFund : Prop)
    (tax purchases : Nat)
    : Prop :=
  c.sectionApplies "1129.27.0.2" ∧
    (coveredYearAndFund ∧ 100 * tax = 15 * (purchases - 80000000))

/-- Section 1129.27.0.2.1. Models the 25% rate on verified excess purchases. -/
def fondactionTwentyFivePercentShareTax (c : Context)
    (coveredYearAndFund : Prop)
    (tax purchases annualLimit : Nat)
    : Prop :=
  c.sectionApplies "1129.27.0.2.1" ∧
    (coveredYearAndFund ∧ 100 * tax = 25 * (purchases - annualLimit))

/-- Section 1129.27.0.2.2. Models the 20% rate on verified excess purchases. -/
def fondactionTwentyPercentShareTax (c : Context)
    (coveredYearAndFund : Prop)
    (tax purchases annualLimit : Nat)
    : Prop :=
  c.sectionApplies "1129.27.0.2.2" ∧
    (coveredYearAndFund ∧ 100 * tax = 20 * (purchases - annualLimit))

/-- Section 1129.27.0.3. Models the 90-day deadline using ordinal days after the relevant year-end. -/
def fondactionTaxPaymentDue (c : Context)
    (fundTaxRequired : Prop)
    (yearEnd payment : Nat)
    : Prop :=
  c.sectionApplies "1129.27.0.3" ∧
    (fundTaxRequired ∧ yearEnd ≤ payment ∧ payment ≤ yearEnd + 90)

/-- Section 1129.27.0.4. Models application with necessary modifications of sections 1000 to 1014 to this Part, subject to the Part’s governing exception. -/
def administrationApplies27_0_4 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.27.0.4" ∧
    (source = "sections 1000 to 1014" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.27.1. Models the definitional route to section 1. -/
def importsDefinedTerm27_1 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.27.1" ∧
    (partDefinitionPurpose ∧ source = "section 1")

/-- Section 1129.27.2. Models the signed arithmetic of the stated formula. -/
def capitalizationTaxFormula (c : Context)
    (coveredCapitalizationPeriod : Prop)
    (tax paidUpCapital limit priorTax : Int)
    : Prop :=
  c.sectionApplies "1129.27.2" ∧
    (coveredCapitalizationPeriod ∧ 2 * tax = paidUpCapital - limit - 2 * priorTax)

/-- Section 1129.27.3. Models the filing deadline for the earlier capitalization route with verified calendar date. -/
def earlierCapitalizationFilingDeadline (c : Context)
    (capitalizationTaxDue returnFiled : Prop)
    (filed may31Following : Nat)
    : Prop :=
  c.sectionApplies "1129.27.3" ∧
    (capitalizationTaxDue ∧ returnFiled ∧ filed ≤ may31Following)

/-- Section 1129.27.4. Models application with necessary modifications of sections 1001 to this Part, subject to the Part’s governing exception. -/
def administrationApplies27_4 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.27.4" ∧
    (source = "sections 1001" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.27.4.1. Models the initial $100 million capitalization limit. -/
def capitalizationAnnualLimit2007 (c : Context)
    (periodIsMarch2007ThroughFebruary2008 : Prop)
    (annualLimit : Nat)
    : Prop :=
  c.sectionApplies "1129.27.4.1" ∧
    (periodIsMarch2007ThroughFebruary2008 ∧ annualLimit = 100000000)

/-- Section 1129.27.4.2. Models the first-period rate and $725 million threshold. -/
def firstCapitalizationPeriodTax (c : Context)
    (periodMarch242006ThroughFebruary282007 : Prop)
    (tax paidUpCapital : Nat)
    : Prop :=
  c.sectionApplies "1129.27.4.2" ∧
    (periodMarch242006ThroughFebruary282007 ∧ 100 * tax = 35 * (paidUpCapital - 725000000))

/-- Section 1129.27.4.3. Models return filing for the later capitalization route by the following May 31. -/
def laterCapitalizationFilingDeadline (c : Context)
    (capitalizationTaxDue returnFiled : Prop)
    (filed may31Following : Nat)
    : Prop :=
  c.sectionApplies "1129.27.4.3" ∧
    (capitalizationTaxDue ∧ returnFiled ∧ filed ≤ may31Following)

/-- Section 1129.27.4.4. Models application with necessary modifications of sections 1001 to this Part, subject to the Part’s governing exception. -/
def administrationApplies27_4_4 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.27.4.4" ∧
    (source = "sections 1001" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.27.4.5. Models the statutory conversion period boundaries. -/
def conversionPeriodDefinition (c : Context)
    (startsMarch1 endsLastFebruaryDayFollowingYear : Prop)
    (startYear : Nat)
    : Prop :=
  c.sectionApplies "1129.27.4.5" ∧
    (startsMarch1 ∧ endsLastFebruaryDayFollowingYear ∧ 2017 < startYear ∧ startYear < 2023)

/-- Section 1129.27.4.6. Models the earlier 10% rate above $100 million with YYYYMMDD dates. -/
def earlierConversionPeriodTax (c : Context)
    (coveredConversionPeriod : Prop)
    (startDate tax verifiedConsideration : Nat)
    : Prop :=
  c.sectionApplies "1129.27.4.6" ∧
    (coveredConversionPeriod ∧ 20180228 < startDate ∧ startDate < 20210301 ∧ 100 * tax = 10 * (verifiedConsideration - 100000000))

/-- Section 1129.27.4.7. Models a purchase-by-exchange undertaking for the consideration calculation. -/
def conversionPromiseCountsAsUndertaking (c : Context)
    (validPromiseByWayOfExchange coveredConversionPeriod classB : Prop)
    : Prop :=
  c.sectionApplies "1129.27.4.7" ∧
    (validPromiseByWayOfExchange ∧ coveredConversionPeriod ∧ classB)

/-- Section 1129.27.4.8. Models the conversion-period filing deadline. -/
def conversionPeriodFilingDeadline (c : Context)
    (conversionTaxDue returnFiled : Prop)
    (filed may31Following : Nat)
    : Prop :=
  c.sectionApplies "1129.27.4.8" ∧
    (conversionTaxDue ∧ returnFiled ∧ filed ≤ may31Following)

/-- Section 1129.27.4.9. Models application with necessary modifications of sections 1001 to this Part, subject to the Part’s governing exception. -/
def administrationApplies27_4_9 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.27.4.9" ∧
    (source = "sections 1001" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.27.5. Models the class A definition route. -/
def classAShareIndividualSubjectToTax (c : Context)
    (classA individualUnder77615011 : Prop)
    : Prop :=
  c.sectionApplies "1129.27.5" ∧
    (classA ∧ individualUnder77615011)

/-- Section 1129.27.6. Models the early disposition trigger. -/
def classACShortHoldingRecapture (c : Context)
    (classAOrC redeemedOrPurchasedByCorporation elapsedUnderSevenYears exceptionApplies : Prop)
    : Prop :=
  c.sectionApplies "1129.27.6" ∧
    (classAOrC ∧ redeemedOrPurchasedByCorporation ∧ elapsedUnderSevenYears ∧ ¬ exceptionApplies)

/-- Section 1129.27.7. Models the statutory paragraph 3 exception. -/
def classACStatutoryRedemptionException (c : Context)
    (classAOrC corporateRedemptionOrPurchase underC61Section12Paragraph3 : Prop)
    : Prop :=
  c.sectionApplies "1129.27.7" ∧
    (classAOrC ∧ corporateRedemptionOrPurchase ∧ underC61Section12Paragraph3)

/-- Section 1129.27.8. Models withholding equal to the stated tax. -/
def classACRedemptionWithholding (c : Context)
    (redemptionOrPurchase taxPayableUnder1129276 : Prop)
    (requiredWithholding tax : Nat)
    : Prop :=
  c.sectionApplies "1129.27.8" ∧
    (redemptionOrPurchase ∧ taxPayableUnder1129276 ∧ requiredWithholding = tax)

/-- Section 1129.27.9. Models the corporation’s payment on behalf of the taxpayer for unwithheld tax. -/
def classACFailedWithholdingPayment (c : Context)
    (taxPayableUnder1129276 : Prop)
    (requiredPayment tax withheld : Nat)
    : Prop :=
  c.sectionApplies "1129.27.9" ∧
    (taxPayableUnder1129276 ∧ requiredPayment = tax - withheld)

/-- Section 1129.27.10. Models application with necessary modifications of sections 1000 to 1014 to this Part, subject to the Part’s governing exception. -/
def administrationApplies27_10 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.27.10" ∧
    (source = "sections 1000 to 1014" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.27.10.1. Models the definitional route to section 8.1. -/
def importsDefinedTerm27_10_1 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.27.10.1" ∧
    (partDefinitionPurpose ∧ source = "section 8.1")

/-- Section 1129.27.10.2. Models the prior-credit and early redemption gate. -/
def exchangePromiseShareRedeemedBeforePayment (c : Context)
    (deducted776150152 coveredShareUnderExchangePromise redeemedOrPurchasedBeforeConsiderationPaid : Prop)
    : Prop :=
  c.sectionApplies "1129.27.10.2" ∧
    (deducted776150152 ∧ coveredShareUnderExchangePromise ∧ redeemedOrPurchasedBeforeConsiderationPaid)

/-- Section 1129.27.10.3. Models the early disposition trigger. -/
def classBShortHoldingRecapture (c : Context)
    (classB redeemedOrPurchasedByAgreement elapsedUnderSevenYears exceptionApplies : Prop)
    : Prop :=
  c.sectionApplies "1129.27.10.3" ∧
    (classB ∧ redeemedOrPurchasedByAgreement ∧ elapsedUnderSevenYears ∧ ¬ exceptionApplies)

/-- Section 1129.27.10.4. Models the statutory paragraph 3 exception. -/
def classBStatutoryRedemptionException (c : Context)
    (classB redeemedOrPurchasedByAgreement underC61Section12Paragraph3 : Prop)
    : Prop :=
  c.sectionApplies "1129.27.10.4" ∧
    (classB ∧ redeemedOrPurchasedByAgreement ∧ underC61Section12Paragraph3)

/-- Section 1129.27.10.5. Models withholding at covered redemption or purchase. -/
def classBOrPromiseRedemptionWithholding (c : Context)
    (coveredRedemptionOrPurchase taxUnderExchangeOrClassBRule : Prop)
    (withhold tax : Nat)
    : Prop :=
  c.sectionApplies "1129.27.10.5" ∧
    (coveredRedemptionOrPurchase ∧ taxUnderExchangeOrClassBRule ∧ withhold = tax)

/-- Section 1129.27.10.6. Models payment of unwithheld tax on the taxpayer’s behalf. -/
def classBOrPromiseFailedWithholdingPayment (c : Context)
    (taxUnderExchangeOrClassBRule : Prop)
    (payment tax withheld : Nat)
    : Prop :=
  c.sectionApplies "1129.27.10.6" ∧
    (taxUnderExchangeOrClassBRule ∧ payment = tax - withheld)

/-- Section 1129.27.10.7. Models application with necessary modifications of sections 1000 to 1014 to this Part, subject to the Part’s governing exception. -/
def administrationApplies27_10_7 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.27.10.7" ∧
    (source = "sections 1000 to 1014" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.27.15. Models the definitional route to section 776.1.7. -/
def importsDefinedTerm27_15 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.27.15" ∧
    (partDefinitionPurpose ∧ source = "section 776.1.7")

/-- Section 1129.27.16. Models the claimant refund-triggered recovery route for a previous credit under section 776.1.8. -/
def creditRecoveryOnRefund27_16 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.27.16" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.27.17. Models deemed assistance repayment for tax paid under section 1129.27.16 in relation to qualified wages. -/
def taxDeemedAssistanceRepaid27_17 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.27.17" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.27.18. Models application with necessary modifications of the first paragraph of section 549 to this Part, subject to the Part’s governing exception. -/
def administrationApplies27_18 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.27.18" ∧
    (source = "the first paragraph of section 549" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.27.18.1. Models the definitional route to section 1029.8.36.0.3.8. -/
def importsDefinedTerm27_18_1 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.27.18.1" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.0.3.8")

/-- Section 1129.27.18.2. Models the claimant refund-triggered recovery route for a previous credit under section 776.1.18.2. -/
def creditRecoveryOnRefund27_18_2 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.27.18.2" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.27.18.3. Models deemed assistance repayment for tax paid under section 1129.27.18.2 in relation to an expenditure included in a qualified labour expenditure of the corporation. -/
def taxDeemedAssistanceRepaid27_18_3 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.27.18.3" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.27.18.4. Models application with necessary modifications of the first paragraph of section 549 to this Part, subject to the Part’s governing exception. -/
def administrationApplies27_18_4 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.27.18.4" ∧
    (source = "the first paragraph of section 549" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.27.18.5. Models the definitional route to section 1029.8.36.0.3.18. -/
def importsDefinedTerm27_18_5 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.27.18.5" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.0.3.18")

/-- Section 1129.27.18.6. Models the claimant refund-triggered recovery route for a previous credit under section 776.1.18.10. -/
def creditRecoveryOnRefund27_18_6 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.27.18.6" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.27.18.7. Models deemed assistance repayment for tax paid under section 1129.27.18.6 in relation to an expenditure included in a qualified labour expenditure of the corporation. -/
def taxDeemedAssistanceRepaid27_18_7 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.27.18.7" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.27.18.8. Models application with necessary modifications of the first paragraph of section 549 to this Part, subject to the Part’s governing exception. -/
def administrationApplies27_18_8 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.27.18.8" ∧
    (source = "the first paragraph of section 549" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.27.19. Models the definitional route to section 776.1.19. -/
def importsDefinedTerm27_19 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.27.19" ∧
    (partDefinitionPurpose ∧ source = "section 776.1.19")

/-- Section 1129.27.20. Models the claimant refund-triggered recovery route for a previous credit under section 776.1.20. -/
def creditRecoveryOnRefund27_20 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.27.20" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.27.21. Models deemed assistance repayment for tax paid under section 1129.27.20 in relation to qualified wages. -/
def taxDeemedAssistanceRepaid27_21 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.27.21" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.27.22. Models application with necessary modifications of the first paragraph of section 549 to this Part, subject to the Part’s governing exception. -/
def administrationApplies27_22 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.27.22" ∧
    (source = "the first paragraph of section 549" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.27.23. Models the definitional route to section 776.1.27. -/
def importsDefinedTerm27_23 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.27.23" ∧
    (partDefinitionPurpose ∧ source = "section 776.1.27")

/-- Section 1129.27.24. Models the claimant refund-triggered recovery route for a previous credit under section 776.1.28. -/
def creditRecoveryOnRefund27_24 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.27.24" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.27.25. Models deemed assistance repayment for tax paid under section 1129.27.24 in relation to qualified wages. -/
def taxDeemedAssistanceRepaid27_25 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.27.25" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.27.26. Models application with necessary modifications of the first paragraph of section 549 to this Part, subject to the Part’s governing exception. -/
def administrationApplies27_26 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.27.26" ∧
    (source = "the first paragraph of section 549" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.27.27. Models the definitional route to section 776.1.36. -/
def importsDefinedTerm27_27 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.27.27" ∧
    (partDefinitionPurpose ∧ source = "section 776.1.36")

/-- Section 1129.27.28. Models the share disposition route. -/
def certifiedInvestmentShareDisposalRecapture (c : Context)
    (earlier776InvestmentDeduction authorizedCertificate laterDispositionOrExchange excludedShare remainingConditions : Prop)
    : Prop :=
  c.sectionApplies "1129.27.28" ∧
    (earlier776InvestmentDeduction ∧ authorizedCertificate ∧ laterDispositionOrExchange ∧ ¬ excludedShare ∧ remainingConditions)

/-- Section 1129.27.29. Models the association route with the 48-month year-start condition. -/
def certifiedInvestmentAssociationRecapture (c : Context)
    (earlier776InvestmentDeduction authorizedCertificate associationInLaterYear beginsWithin48MonthPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.27.29" ∧
    (earlier776InvestmentDeduction ∧ authorizedCertificate ∧ associationInLaterYear ∧ beginsWithin48MonthPeriod)

/-- Section 1129.27.30. Models deemed assistance repayment for tax paid under section 1129.27.28 in relation to an amount paid for the acquisition of a share. -/
def taxDeemedAssistanceRepaid27_30 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase : Prop)
    : Prop :=
  c.sectionApplies "1129.27.30" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase)

/-- Section 1129.27.31. Models application with necessary modifications of the first paragraph of section 549 to this Part, subject to the Part’s governing exception. -/
def administrationApplies27_31 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.27.31" ∧
    (source = "the first paragraph of section 549" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.28. Models incorporation of the transfer definition. -/
def legacyImmovableTransferDefinition (c : Context)
    (transferUnderD151Section1 : Prop)
    : Prop :=
  c.sectionApplies "1129.28" ∧
    (transferUnderD151Section1)

/-- Section 1129.28.1. Models when the immovable and attached movables count as a whole. -/
def legacyImmovableIncludesBusinessFixtures (c : Context)
    (transferredTogether permanentlyAttached retainsIndividuality notIncorporated usedInBusinessOrActivity : Prop)
    : Prop :=
  c.sectionApplies "1129.28.1" ∧
    (transferredTogether ∧ permanentlyAttached ∧ retainsIndividuality ∧ notIncorporated ∧ usedInBusinessOrActivity)

/-- Section 1129.29. Models the historic control acquisition trigger. -/
def legacyImmovableControlAcquisitionDuties (c : Context)
    (controlAcquired preceding24Months exemptUnderD151Section19 inContemplationOfControl : Prop)
    (transferDate : Nat)
    : Prop :=
  c.sectionApplies "1129.29" ∧
    (controlAcquired ∧ preceding24Months ∧ exemptUnderD151Section19 ∧ inContemplationOfControl ∧ transferDate < 20160318)

/-- Section 1129.30. Models the four-fifths interministerial payment. -/
def legacyMunicipalShareOfSpecialDuties (c : Context)
    (collectedUnder112929 : Prop)
    (forwarded collected : Nat)
    : Prop :=
  c.sectionApplies "1129.30" ∧
    (collectedUnder112929 ∧ 5 * forwarded = 4 * collected)

/-- Section 1129.31. Models deemed acquisition of the shares targeted by the right. -/
def immovableDutyAvoidanceShareAcquisitionDeeming (c : Context)
    (acquiredSection20bRight reasonablePrincipalAvoidanceAim : Prop)
    : Prop :=
  c.sectionApplies "1129.31" ∧
    (acquiredSection20bRight ∧ reasonablePrincipalAvoidanceAim)

/-- Section 1129.32. Models the director timing gate for solidary liability. -/
def legacyImmovableDutiesDirectorLiabilityScope (c : Context)
    (directorInOfficeImmediatelyBeforeRedisposition otherConditions : Prop)
    : Prop :=
  c.sectionApplies "1129.32" ∧
    (directorInOfficeImmediatelyBeforeRedisposition ∧ otherConditions)

/-- Section 1129.33. Models application with necessary modifications of sections 21.2 to 21.3.1 to this Part, subject to the Part’s governing exception. -/
def administrationApplies33 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.33" ∧
    (source = "sections 21.2 to 21.3.1" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.33.0.1. Models the definitional route to section 1. -/
def importsDefinedTerm33_0_1 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.33.0.1" ∧
    (partDefinitionPurpose ∧ source = "section 1")

/-- Section 1129.33.0.2. Models the transferred immovable and movables as a statutory whole. -/
def immovableIncludesBusinessFixtures (c : Context)
    (transferredTogether permanentlyAttached retainsIndividuality notIncorporated usedInBusinessOrActivity : Prop)
    : Prop :=
  c.sectionApplies "1129.33.0.2" ∧
    (transferredTogether ∧ permanentlyAttached ∧ retainsIndividuality ∧ notIncorporated ∧ usedInBusinessOrActivity)

/-- Section 1129.33.0.3. Models the ordinary 150% base with verified counterfactual duties. -/
def lateTransferDisclosureSpecialDutyBase (c : Context)
    (requiredUnderD151Section6 noticeLate ordinaryAssessmentRoute : Prop)
    (baseDuty counterfactualTransferDuty : Nat)
    : Prop :=
  c.sectionApplies "1129.33.0.3" ∧
    (requiredUnderD151Section6 ∧ noticeLate ∧ ordinaryAssessmentRoute ∧ 2 * baseDuty = 3 * counterfactualTransferDuty)

/-- Section 1129.33.0.4. Models the ordinary 150% base for section 6.1 disclosures. -/
def lateControlChangeDisclosureSpecialDutyBase (c : Context)
    (requiredUnderD151Section61 noticeLate ordinaryAssessmentRoute : Prop)
    (baseDuty transferDutyUnderSection41 : Nat)
    : Prop :=
  c.sectionApplies "1129.33.0.4" ∧
    (requiredUnderD151Section61 ∧ noticeLate ∧ ordinaryAssessmentRoute ∧ 2 * baseDuty = 3 * transferDutyUnderSection41)

/-- Section 1129.33.0.5. Models the two-thirds interministerial payment for the relevant municipality. -/
def municipalShareOfDisclosureSpecialDuties (c : Context)
    (collectedUnderSections3303Or3304FirstParagraph : Prop)
    (forwarded collected : Nat)
    : Prop :=
  c.sectionApplies "1129.33.0.5" ∧
    (collectedUnderSections3303Or3304FirstParagraph ∧ 3 * forwarded = 2 * collected)

/-- Section 1129.33.0.6. Models application with necessary modifications of the first paragraph of section 549 to this Part, subject to the Part’s governing exception. -/
def administrationApplies33_0_6 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.33.0.6" ∧
    (source = "the first paragraph of section 549" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.33.1. Models the definitional route to section 1029.8.21.4. -/
def importsDefinedTerm33_1 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.33.1" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.21.4")

/-- Section 1129.33.2. Models the claimant refund-triggered recovery route for a previous credit under section 1029.8.21.5. -/
def creditRecoveryOnRefund33_2 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.33.2" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.33.3. Models the partnership refund-triggered recovery route for a previous credit under section 1029.8.21.6. -/
def creditRecoveryOnRefund33_3 (c : Context)
    (priorCredit partnerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.33.3" ∧
    (priorCredit ∧ partnerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.33.4. Models deemed assistance repayment for tax paid under section 1129.33.2 in relation to property. -/
def taxDeemedAssistanceRepaid33_4 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase : Prop)
    : Prop :=
  c.sectionApplies "1129.33.4" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase)

/-- Section 1129.33.5. Models application with necessary modifications of the first paragraph of section 549 to this Part, subject to the Part’s governing exception. -/
def administrationApplies33_5 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.33.5" ∧
    (source = "the first paragraph of section 549" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.34. Models the definitional route to Division II.5. -/
def importsDefinedTerm34 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.34" ∧
    (partDefinitionPurpose ∧ source = "Division II.5")

/-- Section 1129.35. Models the claimant refund-triggered recovery route for a previous credit under Division II.5 of Chapter III.1 of Title III of Book IX of Part I. -/
def creditRecoveryOnRefund35 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.35" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.36. Models the partnership refund-triggered recovery route for a previous credit under section 1029.8.25.1. -/
def creditRecoveryOnRefund36 (c : Context)
    (priorCredit partnerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.36" ∧
    (priorCredit ∧ partnerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.37. Models application with necessary modifications of section 6 to this Part, subject to the Part’s governing exception. -/
def administrationApplies37 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.37" ∧
    (source = "section 6" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.38. Models the definitional route to Division II.5.1. -/
def importsDefinedTerm38 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.38" ∧
    (partDefinitionPurpose ∧ source = "Division II.5.1")

/-- Section 1129.39. Models the claimant refund-triggered recovery route for a previous credit under Division II.5.1 of Chapter III.1 of Title III of Book IX of Part I. -/
def creditRecoveryOnRefund39 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.39" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.40. Models the partnership refund-triggered recovery route for a previous credit under section 1029.8.33.7. -/
def creditRecoveryOnRefund40 (c : Context)
    (priorCredit partnerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.40" ∧
    (priorCredit ∧ partnerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.40.1. Models deemed assistance repayment for tax paid under section 1129.39 in relation to a qualified expenditure incurred by the taxpayer. -/
def taxDeemedAssistanceRepaid40_1 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.40.1" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.41. Models application with necessary modifications of section 6 to this Part, subject to the Part’s governing exception. -/
def administrationApplies41 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.41" ∧
    (source = "section 6" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.41.0.1. Models the definitional route to section 1029.8.33.11.1. -/
def importsDefinedTerm41_0_1 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.41.0.1" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.33.11.1")

/-- Section 1129.41.0.2. Models the claimant refund-triggered recovery route for a previous credit under section 1029.8.33.11.3. -/
def creditRecoveryOnRefund41_0_2 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.41.0.2" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.41.0.3. Models the partnership refund-triggered recovery route for a previous credit under section 1029.8.33.11.4. -/
def creditRecoveryOnRefund41_0_3 (c : Context)
    (priorCredit partnerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.41.0.3" ∧
    (priorCredit ∧ partnerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.41.0.4. Models deemed assistance repayment for tax paid under section 1129.41.0.2 in relation to an eligible training expenditure. -/
def taxDeemedAssistanceRepaid41_0_4 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.41.0.4" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.41.0.5. Models application with necessary modifications of section 6 to this Part, subject to the Part’s governing exception. -/
def administrationApplies41_0_5 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.41.0.5" ∧
    (source = "section 6" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.41.0.6. Models the definitional route to section 1029.8.33.11.11. -/
def importsDefinedTerm41_0_6 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.41.0.6" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.33.11.11")

/-- Section 1129.41.0.7. Models the claimant refund-triggered recovery route for a previous credit under section 1029.8.33.11.13. -/
def creditRecoveryOnRefund41_0_7 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.41.0.7" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.41.0.8. Models the partnership refund-triggered recovery route for a previous credit under section 1029.8.33.11.14. -/
def creditRecoveryOnRefund41_0_8 (c : Context)
    (priorCredit partnerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.41.0.8" ∧
    (priorCredit ∧ partnerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.41.0.9. Models deemed assistance repayment for tax paid under section 1129.41.0.7 in relation to an eligible training expenditure. -/
def taxDeemedAssistanceRepaid41_0_9 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.41.0.9" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.41.0.10. Models application with necessary modifications of section 6 to this Part, subject to the Part’s governing exception. -/
def administrationApplies41_0_10 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.41.0.10" ∧
    (source = "section 6" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.41.0.11. Models the definitional route to section 1029.8.33.11.21. -/
def importsDefinedTerm41_0_11 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.41.0.11" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.33.11.21")

/-- Section 1129.41.0.12. Models the claimant refund-triggered recovery route for a previous credit under section 1029.8.33.11.22. -/
def creditRecoveryOnRefund41_0_12 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.41.0.12" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.41.0.13. Models the partnership refund-triggered recovery route for a previous credit under section 1029.8.33.11.23. -/
def creditRecoveryOnRefund41_0_13 (c : Context)
    (priorCredit partnerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.41.0.13" ∧
    (priorCredit ∧ partnerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.41.0.14. Models deemed assistance repayment for tax paid under section 1129.41.0.12 in relation to eligible training fees. -/
def taxDeemedAssistanceRepaid41_0_14 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.41.0.14" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.41.0.15. Models application with necessary modifications of section 6 to this Part, subject to the Part’s governing exception. -/
def administrationApplies41_0_15 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.41.0.15" ∧
    (source = "section 6" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.41.1. Models the definitional route to section 1029.8.33.12. -/
def importsDefinedTerm41_1 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.41.1" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.33.12")

/-- Section 1129.41.2. Models the claimant refund-triggered recovery route for a previous credit under section 1029.8.33.13. -/
def creditRecoveryOnRefund41_2 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.41.2" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.41.3. Models the partnership refund-triggered recovery route for a previous credit under section 1029.8.33.14. -/
def creditRecoveryOnRefund41_3 (c : Context)
    (priorCredit partnerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.41.3" ∧
    (priorCredit ∧ partnerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.41.3.1. Models trigger for unpaid annual-leave indemnity at the deadline twelve months after filing due date. -/
def directAnnualLeaveIndemnityRecapture (c : Context)
    (deemedPaymentUnderCovered3313Expense annualLeaveIndemnityUnpaidAtDeadline : Prop)
    : Prop :=
  c.sectionApplies "1129.41.3.1" ∧
    (deemedPaymentUnderCovered3313Expense ∧ annualLeaveIndemnityUnpaidAtDeadline)

/-- Section 1129.41.3.2. Models the partner trigger for unpaid annual-leave indemnity. -/
def partnershipAnnualLeaveIndemnityRecapture (c : Context)
    (memberClaimedCovered3314Expense annualLeaveIndemnityUnpaidAtDeadline : Prop)
    : Prop :=
  c.sectionApplies "1129.41.3.2" ∧
    (memberClaimedCovered3314Expense ∧ annualLeaveIndemnityUnpaidAtDeadline)

/-- Section 1129.41.4. Models deemed assistance repayment for tax paid under section 1129.41.2 in relation to a qualified expenditure. -/
def taxDeemedAssistanceRepaid41_4 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.41.4" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.41.5. Models application with necessary modifications of sections 1000 to 1024 to this Part, subject to the Part’s governing exception. -/
def administrationApplies41_5 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.41.5" ∧
    (source = "sections 1000 to 1024" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.42. Models the definitional route to section 1029.8.36.4. -/
def importsDefinedTerm42 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.42" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.4")

/-- Section 1129.43. Models the claimant refund-triggered recovery route for a previous credit under section 1029.8.36.5. -/
def creditRecoveryOnRefund43 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.43" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.44. Models the partnership refund-triggered recovery route for a previous credit under section 1029.8.36.6. -/
def creditRecoveryOnRefund44 (c : Context)
    (priorCredit partnerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.44" ∧
    (priorCredit ∧ partnerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.44.1. Models the claimant refund-triggered recovery route for a previous credit under section 1029.8.36.7. -/
def creditRecoveryOnRefund44_1 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.44.1" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.44.2. Models the partnership refund-triggered recovery route for a previous credit under section 1029.8.36.7.1. -/
def creditRecoveryOnRefund44_2 (c : Context)
    (priorCredit partnerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.44.2" ∧
    (priorCredit ∧ partnerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.44.2.1. Models deemed assistance repayment for tax paid under section 1129.43 in relation to an expenditure or wages. -/
def taxDeemedAssistanceRepaid44_2_1 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.44.2.1" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.45. Models application with necessary modifications of section 6 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45" ∧
    (source = "section 6" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.0.1. Models the definitional route to section 1029.8.36.53.10. -/
def importsDefinedTerm45_0_1 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.0.1" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.53.10")

/-- Section 1129.45.0.2. Models the claimant refund-triggered recovery route for a previous credit under section 1029.8.36.53.11. -/
def creditRecoveryOnRefund45_0_2 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.45.0.2" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.45.0.3. Models the partnership refund-triggered recovery route for a previous credit under section 1029.8.36.53.12. -/
def creditRecoveryOnRefund45_0_3 (c : Context)
    (priorCredit partnerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.45.0.3" ∧
    (priorCredit ∧ partnerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.45.0.4. Models deemed assistance repayment for tax paid under section 1129.45.0.2 in relation to eligible expenses. -/
def taxDeemedAssistanceRepaid45_0_4 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase : Prop)
    : Prop :=
  c.sectionApplies "1129.45.0.4" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase)

/-- Section 1129.45.0.5. Models application with necessary modifications of section 6 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_0_5 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.0.5" ∧
    (source = "section 6" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.0.6. Models the definitional route to section 1029.8.36.53.20.1. -/
def importsDefinedTerm45_0_6 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.0.6" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.53.20.1")

/-- Section 1129.45.0.7. Models the claimant refund-triggered recovery route for a previous credit under section 1029.8.36.53.20.2. -/
def creditRecoveryOnRefund45_0_7 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.45.0.7" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.45.0.8. Models the partnership refund-triggered recovery route for a previous credit under section 1029.8.36.53.20.3. -/
def creditRecoveryOnRefund45_0_8 (c : Context)
    (priorCredit partnerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.45.0.8" ∧
    (priorCredit ∧ partnerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.45.0.9. Models deemed assistance repayment for tax paid under section 1129.45.0.7 in relation to eligible expenses. -/
def taxDeemedAssistanceRepaid45_0_9 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.45.0.9" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.45.0.10. Models application with necessary modifications of section 6 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_0_10 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.0.10" ∧
    (source = "section 6" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.1. Models the definitional route to Division II.6.5. -/
def importsDefinedTerm45_1 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.1" ∧
    (partDefinitionPurpose ∧ source = "Division II.6.5")

/-- Section 1129.45.2. Models the claimant refund-triggered recovery route for a previous credit under section 1029.8.36.55. -/
def creditRecoveryOnRefund45_2 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.45.2" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.45.2.1. Models the claimant refund-triggered recovery route for a previous credit under section 1029.8.36.55.1. -/
def creditRecoveryOnRefund45_2_1 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.45.2.1" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.45.2.2. Models deemed assistance repayment for tax paid under section 1129.45.2 in relation to an expenditure. -/
def taxDeemedAssistanceRepaid45_2_2 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.45.2.2" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.45.3. Models application with necessary modifications of the first paragraph of section 549 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_3 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3" ∧
    (source = "the first paragraph of section 549" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.3.1. Models the definitional route to section 1029.8.36.59.1. -/
def importsDefinedTerm45_3_1 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.1" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.59.1")

/-- Section 1129.45.3.2. Models the claimant refund-triggered recovery route for a previous credit under section 1029.8.36.59.2. -/
def creditRecoveryOnRefund45_3_2 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.2" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.45.3.3. Models the partnership refund-triggered recovery route for a previous credit under section 1029.8.36.59.3. -/
def creditRecoveryOnRefund45_3_3 (c : Context)
    (priorCredit partnerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.3" ∧
    (priorCredit ∧ partnerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.45.3.4. Models deemed assistance repayment for tax paid under section 1129.45.3.2 in relation to property taxes. -/
def taxDeemedAssistanceRepaid45_3_4 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.4" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.45.3.5. Models application with necessary modifications of section 6 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_3_5 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.5" ∧
    (source = "section 6" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.3.5.1. Models the definitional route to section 1029.8.36.59.12. -/
def importsDefinedTerm45_3_5_1 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.5.1" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.59.12")

/-- Section 1129.45.3.5.2. Models the claimant refund-triggered recovery route for a previous credit under section 1029.8.36.59.13. -/
def creditRecoveryOnRefund45_3_5_2 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.5.2" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.45.3.5.3. Models the partnership refund-triggered recovery route for a previous credit under section 1029.8.36.59.14. -/
def creditRecoveryOnRefund45_3_5_3 (c : Context)
    (priorCredit partnerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.5.3" ∧
    (priorCredit ∧ partnerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.45.3.5.4. Models the deemed refund on certificate revocation in the applicable period. -/
def accessRoadOrBridgeExpensesDeemedRefundScope (c : Context)
    (coveredRoadOrBridgeExpenses qualifyingCertificateRevocation listedRecapturePurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.5.4" ∧
    (coveredRoadOrBridgeExpenses ∧ qualifyingCertificateRevocation ∧ listedRecapturePurpose)

/-- Section 1129.45.3.5.5. Models deemed assistance repayment for tax paid under section 1129.45.3.5.2 in relation to eligible expenses. -/
def taxDeemedAssistanceRepaid45_3_5_5 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.5.5" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.45.3.5.6. Models application with necessary modifications of section 6 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_3_5_6 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.5.6" ∧
    (source = "section 6" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.3.5.7. Models the definitional route to section 1029.8.36.59.21. -/
def importsDefinedTerm45_3_5_7 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.5.7" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.59.21")

/-- Section 1129.45.3.5.8. Models the claimant refund-triggered recovery route for a previous credit under section 1029.8.36.59.24. -/
def creditRecoveryOnRefund45_3_5_8 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.5.8" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.45.3.5.9. Models the partnership refund-triggered recovery route for a previous credit under section 1029.8.36.59.25. -/
def creditRecoveryOnRefund45_3_5_9 (c : Context)
    (priorCredit partnerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.5.9" ∧
    (priorCredit ∧ partnerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.45.3.5.10. Models deemed assistance repayment for tax paid under section 1129.45.3.5.8 in relation to qualified wages. -/
def taxDeemedAssistanceRepaid45_3_5_10 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.5.10" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.45.3.5.11. Models application with necessary modifications of section 6 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_3_5_11 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.5.11" ∧
    (source = "section 6" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.3.5.12. Models the definitional route to section 1029.8.36.59.42. -/
def importsDefinedTerm45_3_5_12 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.5.12" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.59.42")

/-- Section 1129.45.3.5.13. Models the claimant refund-triggered recovery route for a previous credit under section 1029.8.36.59.44. -/
def creditRecoveryOnRefund45_3_5_13 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.5.13" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.45.3.5.14. Models deemed assistance repayment for tax paid under the applicable Part in relation to a qualified expenditure of the corporation. -/
def taxDeemedAssistanceRepaid45_3_5_14 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.5.14" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.45.3.5.15. Models application with necessary modifications of the first paragraph of section 549 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_3_5_15 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.5.15" ∧
    (source = "the first paragraph of section 549" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.3.5.16. Models the definitional route to section 1029.8.36.59.49. -/
def importsDefinedTerm45_3_5_16 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.5.16" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.59.49")

/-- Section 1129.45.3.5.17. Models the claimant refund-triggered recovery route for a previous credit under section 1029.8.36.59.50. -/
def creditRecoveryOnRefund45_3_5_17 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.5.17" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.45.3.5.18. Models the partnership refund-triggered recovery route for a previous credit under section 1029.8.36.59.50. -/
def creditRecoveryOnRefund45_3_5_18 (c : Context)
    (priorCredit partnerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.5.18" ∧
    (priorCredit ∧ partnerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.45.3.5.19. Models deemed assistance repayment for tax paid under section 1129.45.3.5.17 in relation to its qualified expenditure or its specified expenditure. -/
def taxDeemedAssistanceRepaid45_3_5_19 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.5.19" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.45.3.5.20. Models application with necessary modifications of section 6 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_3_5_20 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.5.20" ∧
    (source = "section 6" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.3.5.21. Models the definitional route to section 1029.8.36.59.58. -/
def importsDefinedTerm45_3_5_21 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.5.21" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.59.58")

/-- Section 1129.45.3.5.22. Models the claimant refund-triggered recovery route for a previous credit under section 1029.8.36.59.59. -/
def creditRecoveryOnRefund45_3_5_22 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.5.22" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.45.3.5.23. Models the partnership refund-triggered recovery route for a previous credit under section 1029.8.36.59.59. -/
def creditRecoveryOnRefund45_3_5_23 (c : Context)
    (priorCredit partnerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.5.23" ∧
    (priorCredit ∧ partnerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.45.3.5.24. Models deemed assistance repayment for tax paid under section 1129.45.3.5.22 in relation to its qualified expenditure. -/
def taxDeemedAssistanceRepaid45_3_5_24 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.5.24" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.45.3.5.25. Models application with necessary modifications of section 6 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_3_5_25 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.5.25" ∧
    (source = "section 6" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.3.6. Models the definitional route to section 1029.8.36.72.1. -/
def importsDefinedTerm45_3_6 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.6" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.72.1")

/-- Section 1129.45.3.7. Models the 40% recapture rate for the applicable wage credit under 1029.8.36.72.2 or 1029.8.36.72.3. -/
def recaptureRate45_3_7 (c : Context)
    (priorListedCredit exceptionCleared : Prop)
    (tax verifiedAggregate : Nat)
    : Prop :=
  c.sectionApplies "1129.45.3.7" ∧
    (priorListedCredit ∧ exceptionCleared ∧ 100 * tax = 40 * verifiedAggregate)

/-- Section 1129.45.3.8. Models deemed assistance repayment for tax paid under the applicable Part in relation to salaries or wages paid in the course of carrying on a recognized business. -/
def taxDeemedAssistanceRepaid45_3_8 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.8" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.45.3.9. Models application with necessary modifications of the first paragraph of section 549 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_3_9 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.9" ∧
    (source = "the first paragraph of section 549" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.3.10. Models the definitional route to section 1029.8.36.72.15. -/
def importsDefinedTerm45_3_10 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.10" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.72.15")

/-- Section 1129.45.3.10.1. Models a certificate-revocation recapture gate for credits under section 1029.8.36.72.16 or 1029.8.36.72.17. -/
def certificateRevocationRecapture45_3_10_1 (c : Context)
    (priorListedCredit qualificationCertificateRevokedInTaxYear certificateLinkedToClaimYear : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.10.1" ∧
    (priorListedCredit ∧ qualificationCertificateRevokedInTaxYear ∧ certificateLinkedToClaimYear)

/-- Section 1129.45.3.11. Models the 40% recapture rate for the applicable wage credit under 1029.8.36.72.16 or 1029.8.36.72.17. -/
def recaptureRate45_3_11 (c : Context)
    (priorListedCredit exceptionCleared : Prop)
    (tax verifiedAggregate : Nat)
    : Prop :=
  c.sectionApplies "1129.45.3.11" ∧
    (priorListedCredit ∧ exceptionCleared ∧ 100 * tax = 40 * verifiedAggregate)

/-- Section 1129.45.3.12. Models deemed assistance repayment for tax paid under the applicable Part in relation to salaries or wages paid in the course of carrying on a recognized business. -/
def taxDeemedAssistanceRepaid45_3_12 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.12" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.45.3.13. Models application with necessary modifications of the first paragraph of section 549 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_3_13 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.13" ∧
    (source = "the first paragraph of section 549" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.3.14. Models the definitional route to section 1029.8.36.72.29. -/
def importsDefinedTerm45_3_14 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.14" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.72.29")

/-- Section 1129.45.3.15. Models the 40% recapture rate for the applicable wage credit under 1029.8.36.72.30 or 1029.8.36.72.31. -/
def recaptureRate45_3_15 (c : Context)
    (priorListedCredit exceptionCleared : Prop)
    (tax verifiedAggregate : Nat)
    : Prop :=
  c.sectionApplies "1129.45.3.15" ∧
    (priorListedCredit ∧ exceptionCleared ∧ 100 * tax = 40 * verifiedAggregate)

/-- Section 1129.45.3.16. Models deemed assistance repayment for tax paid under the applicable Part in relation to salaries or wages paid in the course of carrying on a recognized business. -/
def taxDeemedAssistanceRepaid45_3_16 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.16" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.45.3.17. Models application with necessary modifications of the first paragraph of section 549 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_3_17 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.17" ∧
    (source = "the first paragraph of section 549" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.3.18. Models the definitional route to section 1029.8.36.72.43. -/
def importsDefinedTerm45_3_18 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.18" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.72.43")

/-- Section 1129.45.3.18.1. Models a certificate-revocation recapture gate for credits under section 1029.8.36.72.44 or 1029.8.36.72.45. -/
def certificateRevocationRecapture45_3_18_1 (c : Context)
    (priorListedCredit qualificationCertificateRevokedInTaxYear certificateLinkedToClaimYear : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.18.1" ∧
    (priorListedCredit ∧ qualificationCertificateRevokedInTaxYear ∧ certificateLinkedToClaimYear)

/-- Section 1129.45.3.19. Models the 40% recapture rate for the applicable wage credit under 1029.8.36.72.44 or 1029.8.36.72.45. -/
def recaptureRate45_3_19 (c : Context)
    (priorListedCredit exceptionCleared : Prop)
    (tax verifiedAggregate : Nat)
    : Prop :=
  c.sectionApplies "1129.45.3.19" ∧
    (priorListedCredit ∧ exceptionCleared ∧ 100 * tax = 40 * verifiedAggregate)

/-- Section 1129.45.3.20. Models deemed assistance repayment for tax paid under the applicable Part in relation to salaries or wages paid in the course of carrying on a recognized business. -/
def taxDeemedAssistanceRepaid45_3_20 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.20" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.45.3.21. Models application with necessary modifications of the first paragraph of section 549 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_3_21 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.21" ∧
    (source = "the first paragraph of section 549" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.3.22. Models the definitional route to section 1029.8.36.72.56. -/
def importsDefinedTerm45_3_22 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.22" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.72.56")

/-- Section 1129.45.3.22.1. Models a certificate-revocation recapture gate for credits under Division II.6.6.5 of Chapter III.1 of Title III of Book IX of Part I. -/
def certificateRevocationRecapture45_3_22_1 (c : Context)
    (priorListedCredit qualificationCertificateRevokedInTaxYear certificateLinkedToClaimYear : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.22.1" ∧
    (priorListedCredit ∧ qualificationCertificateRevokedInTaxYear ∧ certificateLinkedToClaimYear)

/-- Section 1129.45.3.23. Models the 40% recapture rate for the applicable wage credit under the listed credit provision. -/
def recaptureRate45_3_23 (c : Context)
    (priorListedCredit exceptionCleared : Prop)
    (tax verifiedAggregate : Nat)
    : Prop :=
  c.sectionApplies "1129.45.3.23" ∧
    (priorListedCredit ∧ exceptionCleared ∧ 100 * tax = 40 * verifiedAggregate)

/-- Section 1129.45.3.24. Models deemed assistance repayment for tax paid under the applicable Part in relation to salaries or wages paid in the course of carrying on a recognized business. -/
def taxDeemedAssistanceRepaid45_3_24 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.24" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.45.3.25. Models application with necessary modifications of the first paragraph of section 549 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_3_25 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.25" ∧
    (source = "the first paragraph of section 549" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.3.26. Models the definitional route to section 1029.8.36.72.70. -/
def importsDefinedTerm45_3_26 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.26" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.72.70")

/-- Section 1129.45.3.27. Models a certificate-revocation recapture gate for credits under section 1029.8.36.72.71 or 1029.8.36.72.72. -/
def certificateRevocationRecapture45_3_27 (c : Context)
    (priorListedCredit qualificationCertificateRevokedInTaxYear certificateLinkedToClaimYear : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.27" ∧
    (priorListedCredit ∧ qualificationCertificateRevokedInTaxYear ∧ certificateLinkedToClaimYear)

/-- Section 1129.45.3.28. Models the 40% recapture rate for the applicable wage credit under 1029.8.36.72.71 or 1029.8.36.72.72. -/
def recaptureRate45_3_28 (c : Context)
    (priorListedCredit exceptionCleared : Prop)
    (tax verifiedAggregate : Nat)
    : Prop :=
  c.sectionApplies "1129.45.3.28" ∧
    (priorListedCredit ∧ exceptionCleared ∧ 100 * tax = 40 * verifiedAggregate)

/-- Section 1129.45.3.29. Models deemed assistance repayment for tax paid under the applicable Part in relation to salaries or wages paid in the course of carrying on a recognized business. -/
def taxDeemedAssistanceRepaid45_3_29 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.29" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.45.3.30. Models application with necessary modifications of the first paragraph of section 549 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_3_30 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.30" ∧
    (source = "the first paragraph of section 549" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.3.30.1. Models the definitional route to section 1029.8.36.72.82.1. -/
def importsDefinedTerm45_3_30_1 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.30.1" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.72.82.1")

/-- Section 1129.45.3.30.2. Models a certificate-revocation recapture gate for credits under any of sections 1029.8.36.72.82.2, 1029.8.36.72.82.3, 1029.8.36.72.82.3.2 and 1029.8.36.72.82.3.3. -/
def certificateRevocationRecapture45_3_30_2 (c : Context)
    (priorListedCredit qualificationCertificateRevokedInTaxYear certificateLinkedToClaimYear : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.30.2" ∧
    (priorListedCredit ∧ qualificationCertificateRevokedInTaxYear ∧ certificateLinkedToClaimYear)

/-- Section 1129.45.3.30.3. Models the claimant refund-triggered recovery route for a previous credit under sections 1029.8.36.72.82.2. -/
def creditRecoveryOnRefund45_3_30_3 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.30.3" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.45.3.30.4. Models deemed assistance repayment for tax paid under the applicable Part in relation to salaries or wages paid in the course of carrying on a recognized business. -/
def taxDeemedAssistanceRepaid45_3_30_4 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.30.4" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.45.3.30.5. Models application with necessary modifications of the first paragraph of section 549 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_3_30_5 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.30.5" ∧
    (source = "the first paragraph of section 549" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.3.30.6. Models the definitional route to section 1029.8.36.72.82.13. -/
def importsDefinedTerm45_3_30_6 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.30.6" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.72.82.13")

/-- Section 1129.45.3.30.7. Models a certificate-revocation recapture gate for credits under section 1029.8.36.72.82.14 or 1029.8.36.72.82.15. -/
def certificateRevocationRecapture45_3_30_7 (c : Context)
    (priorListedCredit qualificationCertificateRevokedInTaxYear certificateLinkedToClaimYear : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.30.7" ∧
    (priorListedCredit ∧ qualificationCertificateRevokedInTaxYear ∧ certificateLinkedToClaimYear)

/-- Section 1129.45.3.30.8. Models the claimant refund-triggered recovery route for a previous credit under section 1029.8.36.72.82.14. -/
def creditRecoveryOnRefund45_3_30_8 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.30.8" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.45.3.30.9. Models deemed assistance repayment for tax paid under the applicable Part in relation to salaries or wages paid in the course of carrying on a recognized business. -/
def taxDeemedAssistanceRepaid45_3_30_9 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.30.9" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.45.3.30.10. Models application with necessary modifications of the first paragraph of section 549 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_3_30_10 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.30.10" ∧
    (source = "the first paragraph of section 549" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.3.31. Models the definitional route to section 1029.8.36.72.83. -/
def importsDefinedTerm45_3_31 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.31" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.72.83")

/-- Section 1129.45.3.32. Models a certificate-revocation recapture gate for credits under section 1029.8.36.72.84 or 1029.8.36.72.85. -/
def certificateRevocationRecapture45_3_32 (c : Context)
    (priorListedCredit qualificationCertificateRevokedInTaxYear certificateLinkedToClaimYear : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.32" ∧
    (priorListedCredit ∧ qualificationCertificateRevokedInTaxYear ∧ certificateLinkedToClaimYear)

/-- Section 1129.45.3.33. Models the 40% recapture rate for the applicable wage credit under 1029.8.36.72.84 or 1029.8.36.72.85. -/
def recaptureRate45_3_33 (c : Context)
    (priorListedCredit exceptionCleared : Prop)
    (tax verifiedAggregate : Nat)
    : Prop :=
  c.sectionApplies "1129.45.3.33" ∧
    (priorListedCredit ∧ exceptionCleared ∧ 100 * tax = 40 * verifiedAggregate)

/-- Section 1129.45.3.34. Models deemed assistance repayment for tax paid under the applicable Part in relation to salaries or wages paid in the course of carrying on a recognized business. -/
def taxDeemedAssistanceRepaid45_3_34 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.34" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.45.3.35. Models application with necessary modifications of the first paragraph of section 549 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_3_35 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.35" ∧
    (source = "the first paragraph of section 549" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.3.36. Models the definitional route to section 1029.8.36.0.94. -/
def importsDefinedTerm45_3_36 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.36" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.0.94")

/-- Section 1129.45.3.37. Models tax recapture after credit under section 1029.8.36.0.95 on qualifying later receipt or third-party benefit. -/
def ethanolEligibleProductionRecapture (c : Context)
    (priorMonthlyProductionCredit qualifyingLaterCorporateReceipt qualifyingLaterThirdPartyBenefit : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.37" ∧
    (priorMonthlyProductionCredit ∧ (qualifyingLaterCorporateReceipt ∨ qualifyingLaterThirdPartyBenefit))

/-- Section 1129.45.3.38. Models deemed assistance repayment for tax paid under section 1129.45.3.37 in relation to an eligible production of ethanol. -/
def taxDeemedAssistanceRepaid45_3_38 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.38" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.45.3.39. Models application with necessary modifications of section 6 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_3_39 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.39" ∧
    (source = "section 6" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.3.39.1. Models the definitional route to section 1029.8.36.0.106.1. -/
def importsDefinedTerm45_3_39_1 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.39.1" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.0.106.1")

/-- Section 1129.45.3.39.2. Models tax recapture after credit under section 1029.8.36.0.106.2 on qualifying later receipt or third-party benefit. -/
def biodieselEligibleProductionRecapture (c : Context)
    (priorMonthlyProductionCredit qualifyingLaterCorporateReceipt qualifyingLaterThirdPartyBenefit : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.39.2" ∧
    (priorMonthlyProductionCredit ∧ (qualifyingLaterCorporateReceipt ∨ qualifyingLaterThirdPartyBenefit))

/-- Section 1129.45.3.39.3. Models deemed assistance repayment for tax paid under section 1129.45.3.39.2 in relation to an eligible production of biodiesel fuel. -/
def taxDeemedAssistanceRepaid45_3_39_3 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.39.3" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.45.3.39.4. Models application with necessary modifications of section 6 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_3_39_4 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.39.4" ∧
    (source = "section 6" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.3.39.5. Models the definitional route to section 1029.8.36.0.106.7. -/
def importsDefinedTerm45_3_39_5 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.39.5" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.0.106.7")

/-- Section 1129.45.3.39.6. Models tax recapture after credit under section 1029.8.36.0.106.9 on qualifying later receipt or third-party benefit. -/
def pyrolysisOilEligibleProductionRecapture (c : Context)
    (priorMonthlyProductionCredit qualifyingLaterCorporateReceipt qualifyingLaterThirdPartyBenefit : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.39.6" ∧
    (priorMonthlyProductionCredit ∧ (qualifyingLaterCorporateReceipt ∨ qualifyingLaterThirdPartyBenefit))

/-- Section 1129.45.3.39.7. Models deemed assistance repayment for tax paid under section 1129.45.3.39.6 in relation to an eligible production of pyrolysis oil. -/
def taxDeemedAssistanceRepaid45_3_39_7 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.39.7" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.45.3.39.8. Models application with necessary modifications of section 6 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_3_39_8 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.39.8" ∧
    (source = "section 6" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.3.39.9. Models the definitional route to section 1029.8.36.0.106.15. -/
def importsDefinedTerm45_3_39_9 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.39.9" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.0.106.15")

/-- Section 1129.45.3.39.10. Models tax recapture after credit under section 1029.8.36.0.106.17 on qualifying later receipt or third-party benefit. -/
def biofuelEligibleProductionRecapture (c : Context)
    (priorMonthlyProductionCredit qualifyingLaterCorporateReceipt qualifyingLaterThirdPartyBenefit : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.39.10" ∧
    (priorMonthlyProductionCredit ∧ (qualifyingLaterCorporateReceipt ∨ qualifyingLaterThirdPartyBenefit))

/-- Section 1129.45.3.39.11. Models deemed assistance repayment for tax paid under section 1129.45.3.39.10 in relation to an eligible production of biofuel. -/
def taxDeemedAssistanceRepaid45_3_39_11 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.39.11" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.45.3.39.12. Models application with necessary modifications of section 6 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_3_39_12 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.39.12" ∧
    (source = "section 6" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.3.40. Models the definitional route to section 1029.8.36.0.107. -/
def importsDefinedTerm45_3_40 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.40" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.0.107")

/-- Section 1129.45.3.41. Models the claimant refund-triggered recovery route for a previous credit under Division II.6.0.10 of Chapter III.1 of Title III of Book IX of Part I. -/
def creditRecoveryOnRefund45_3_41 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.41" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.45.3.42. Models deemed assistance repayment for tax paid under the applicable Part in relation to a qualified expenditure of the corporation or of a partnership. -/
def taxDeemedAssistanceRepaid45_3_42 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.42" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.45.3.43. Models application with necessary modifications of the first paragraph of section 549 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_3_43 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.43" ∧
    (source = "the first paragraph of section 549" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.3.44. Models the definitional route to section 1029.8.36.0.119. -/
def importsDefinedTerm45_3_44 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.44" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.0.119")

/-- Section 1129.45.3.45. Models the claimant refund-triggered recovery route for a previous credit under section 1029.8.36.0.120. -/
def creditRecoveryOnRefund45_3_45 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.45" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.45.3.46. Models deemed assistance repayment for tax paid under section 1129.45.3.45 in relation to eligible certification costs. -/
def taxDeemedAssistanceRepaid45_3_46 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.45.3.46" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.45.3.47. Models application with necessary modifications of the first paragraph of section 549 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_3_47 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.3.47" ∧
    (source = "the first paragraph of section 549" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.4. Models the definitional route to section 1029.8.36.73. -/
def importsDefinedTerm45_4 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.4" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.73")

/-- Section 1129.45.5. Models the 20% recapture rate for the applicable wage credit under 1029.8.36.76 or 1029.8.36.78. -/
def recaptureRate45_5 (c : Context)
    (priorListedCredit exceptionCleared : Prop)
    (tax verifiedAggregate : Nat)
    : Prop :=
  c.sectionApplies "1129.45.5" ∧
    (priorListedCredit ∧ exceptionCleared ∧ 100 * tax = 20 * verifiedAggregate)

/-- Section 1129.45.6. Models the 20% recapture rate for the applicable wage credit under 1029.8.36.77 or 1029.8.36.79. -/
def recaptureRate45_6 (c : Context)
    (priorListedCredit exceptionCleared : Prop)
    (tax verifiedAggregate : Nat)
    : Prop :=
  c.sectionApplies "1129.45.6" ∧
    (priorListedCredit ∧ exceptionCleared ∧ 100 * tax = 20 * verifiedAggregate)

/-- Section 1129.45.7. Models treating covered assistance as attributable to partnership wages. -/
def clothingWagesPartnerAssistanceAttributed (c : Context)
    (partner receivedEntitledOrReasonablyExpectingListedAssistance attributableToPartnershipWages : Prop)
    : Prop :=
  c.sectionApplies "1129.45.7" ∧
    (partner ∧ receivedEntitledOrReasonablyExpectingListedAssistance ∧ attributableToPartnershipWages)

/-- Section 1129.45.7.1. Models deemed assistance repayment for tax paid under the applicable Part in relation to the covered expense or activity. -/
def taxDeemedAssistanceRepaid45_7_1 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase : Prop)
    : Prop :=
  c.sectionApplies "1129.45.7.1" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase)

/-- Section 1129.45.8. Models application with necessary modifications of the first paragraph of section 549 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_8 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.8" ∧
    (source = "the first paragraph of section 549" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.9. Models the definitional route to section 1029.8.36.89. -/
def importsDefinedTerm45_9 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.9" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.89")

/-- Section 1129.45.10. Models the claimant refund-triggered recovery route for a previous credit under section 1029.8.36.90. -/
def creditRecoveryOnRefund45_10 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.45.10" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.45.11. Models deemed assistance repayment for tax paid under the applicable Part in relation to an expenditure in respect of a qualified investment fund. -/
def taxDeemedAssistanceRepaid45_11 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.45.11" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.45.12. Models application with necessary modifications of the first paragraph of section 549 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_12 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.12" ∧
    (source = "the first paragraph of section 549" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.13. Models the definitional route to section 1029.8.36.95. -/
def importsDefinedTerm45_13 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.13" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.95")

/-- Section 1129.45.14. Models the claimant refund-triggered recovery route for a previous credit under section 1029.8.36.96. -/
def creditRecoveryOnRefund45_14 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.45.14" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.45.15. Models deemed assistance repayment for tax paid under the applicable Part in relation to qualified wages. -/
def taxDeemedAssistanceRepaid45_15 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase excludedCreditPurpose : Prop)
    : Prop :=
  c.sectionApplies "1129.45.15" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase ∧ ¬ excludedCreditPurpose)

/-- Section 1129.45.16. Models application with necessary modifications of the first paragraph of section 549 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_16 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.16" ∧
    (source = "the first paragraph of section 549" ∧ ¬ inconsistentOrDisplaced)

/-- Section 1129.45.17. Models the definitional route to section 1029.8.36.102. -/
def importsDefinedTerm45_17 (c : Context)
    (partDefinitionPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.17" ∧
    (partDefinitionPurpose ∧ source = "section 1029.8.36.102")

/-- Section 1129.45.18. Models the claimant refund-triggered recovery route for a previous credit under section 1029.8.36.104. -/
def creditRecoveryOnRefund45_18 (c : Context)
    (priorCredit taxpayerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.45.18" ∧
    (priorCredit ∧ taxpayerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.45.19. Models the partnership refund-triggered recovery route for a previous credit under section 1029.8.36.105. -/
def creditRecoveryOnRefund45_19 (c : Context)
    (priorCredit partnerRefundRouteVerified coveredRefundInRelevantPeriod : Prop)
    : Prop :=
  c.sectionApplies "1129.45.19" ∧
    (priorCredit ∧ partnerRefundRouteVerified ∧ coveredRefundInRelevantPeriod)

/-- Section 1129.45.20. Models deemed assistance repayment for tax paid under section 1129.45.18 in relation to a qualified solicitation expenditure. -/
def taxDeemedAssistanceRepaid45_20 (c : Context)
    (taxPaidUnderSourceRule inRelationToCoveredBase : Prop)
    : Prop :=
  c.sectionApplies "1129.45.20" ∧
    (taxPaidUnderSourceRule ∧ inRelationToCoveredBase)

/-- Section 1129.45.21. Models application with necessary modifications of section 6 to this Part, subject to the Part’s governing exception. -/
def administrationApplies45_21 (c : Context)
    (inconsistentOrDisplaced : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1129.45.21" ∧
    (source = "section 6" ∧ ¬ inconsistentOrDisplaced)

end QuebecLaw.TaxationAct.Provisions8041To8290
