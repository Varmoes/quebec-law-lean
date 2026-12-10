namespace QuebecLaw.TaxationAct.Provisions7641To7740

/-- Verify the controlling legal edition, dates and historical or transitional applicability. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1086.19. Models the eligible-amount definition cross-reference. -/
def replacementEligibleAmountDefinition (c : Context)
    (partPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1086.19" ∧
    (partPurpose ∧ source = "776.1.5.0.6")

/-- Section 1086.20. Models the shortfall gate in the second replacement-share regime. -/
def secondOrdinaryShareShortfall (c : Context)
    (participationYear exemptUnder1086_24 : Prop)
    (timelyPurchases required : Nat)
    : Prop :=
  c.sectionApplies "1086.20" ∧
    (participationYear ∧ ¬ exemptUnder1086_24 ∧ timelyPurchases < required)

/-- Section 1086.21. Models exact cross-multiplied arithmetic for the statutory rate on verified inputs with positive denominator. -/
def ordinaryReplacementShareTaxFormula (c : Context)
    (section108620Applies : Prop)
    (tax eligible priorPurchases elapsed currentPurchases : Int)
    : Prop :=
  c.sectionApplies "1086.21" ∧
    (section108620Applies ∧ 0 < 10 - elapsed ∧ 100 * tax * (10 - elapsed) = 15 * (eligible - priorPurchases - currentPurchases * (10 - elapsed)))

/-- Section 1086.22. Models the acquisition shortfall when Canadian residence ceases in the second replacement-share regime. -/
def secondResidenceCessationShareShortfall (c : Context)
    (ceasedCanadianResidence exemptUnder1086_24 : Prop)
    (residentPeriodPurchases required : Nat)
    : Prop :=
  c.sectionApplies "1086.22" ∧
    (ceasedCanadianResidence ∧ ¬ exemptUnder1086_24 ∧ residentPeriodPurchases < required)

/-- Section 1086.23. Models the share-acquisition shortfall trigger on death in the second replacement-share regime. -/
def secondDeathShareShortfall (c : Context)
    (died exceptionUnder776_1_5_0_10 exemptUnder1086_24 : Prop)
    (sharePurchases required : Nat)
    : Prop :=
  c.sectionApplies "1086.23" ∧
    (died ∧ ¬ exceptionUnder776_1_5_0_10 ∧ ¬ exemptUnder1086_24 ∧ sharePurchases < required)

/-- Section 1086.23.1. Models trigger for separate calculations on the special original-share cohort. -/
def replacementShareSpecialTreatmentScope (c : Context)
    (coveredReplacementShareMissing correspondingOriginalShareUnder77611b acquiredInSpecialPeriod : Prop)
    : Prop :=
  c.sectionApplies "1086.23.1" ∧
    (coveredReplacementShareMissing ∧ correspondingOriginalShareUnder77611b ∧ acquiredInSpecialPeriod)

/-- Section 1086.24. Models disapplication of sections 1086.20, 1086.22 and 1086.23. -/
def redemptionRightDisplacesShareTax (c : Context)
    (canRequestOriginalShareRedemptionByDay60 otherwiseThanListedDivision secondParagraphTaxYear : Prop)
    : Prop :=
  c.sectionApplies "1086.24" ∧
    (canRequestOriginalShareRedemptionByDay60 ∧ otherwiseThanListedDivision ∧ ¬ secondParagraphTaxYear)

/-- Section 1086.25. Models payment on or before the individual’s balance-due day. -/
def balanceDuePayment7 (c : Context)
    (paymentDay balanceDueDay : Nat)
    : Prop :=
  c.sectionApplies "1086.25" ∧
    (paymentDay ≤ balanceDueDay)

/-- Section 1086.26. Models application of section 1000 with necessary modifications. -/
def replacementShareAdministrationApplies (c : Context)
    (inconsistentWithPart : Prop)
    (sourceSection : String)
    : Prop :=
  c.sectionApplies "1086.26" ∧
    (sourceSection = "1000" ∧ ¬ inconsistentWithPart)

/-- Section 1086.27. Models the filing-due-date definition by cross-reference. -/
def securityElectionFilingDueDateDefinition (c : Context)
    (partPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1086.27" ∧
    (partPurpose ∧ source = "1")

/-- Section 1086.28. Models the pre-2015 disposition or exchange election gateway. -/
def pre2015SecurityElectionGate (c : Context)
    (year : Nat)
    (disposedOrExchangedQualifyingSecurity priorElectionValid prescribedElectionTimely : Prop)
    : Prop :=
  c.sectionApplies "1086.28" ∧
    (year < 2015 ∧ disposedOrExchangedQualifyingSecurity ∧ priorElectionValid ∧ prescribedElectionTimely)

/-- Section 1086.29. Models default application of section 1002 with necessary modifications. -/
def securityElectionAdministrationApplies (c : Context)
    (otherwiseProvided : Prop)
    (sourceSection : String)
    : Prop :=
  c.sectionApplies "1086.29" ∧
    (sourceSection = "1002" ∧ ¬ otherwiseProvided)

/-- Section 1087. Models Part I as the starting point for nonresident income determination. -/
def partOneComputesNonResidentIncome (c : Context)
    (nonResidentQuebec subjectToPartTwoQualifications : Prop)
    : Prop :=
  c.sectionApplies "1087" ∧
    (nonResidentQuebec ∧ subjectToPartTwoQualifications)

/-- Section 1088. Models net business income attributed to the Québec establishment for an individual under section 25. -/
def quebecEstablishmentNetBusinessIncome (c : Context)
    (attributableIncome attributableLoss reportedIncome : Int)
    : Prop :=
  c.sectionApplies "1088" ∧
    (reportedIncome = attributableIncome - attributableLoss)

/-- Section 1089. Models restriction of section 28 computation to the listed Québec items. -/
def section26QuebecIncomeRestriction (c : Context)
    (section26Individual consideredSourceListedForQuebec : Prop)
    : Prop :=
  c.sectionApplies "1089" ∧
    (section26Individual ∧ consideredSourceListedForQuebec)

/-- Section 1090. Models restriction of section 28 computation to listed Canadian items. -/
def section26CanadianIncomeRestriction (c : Context)
    (section26Individual consideredSourceListedForCanada : Prop)
    : Prop :=
  c.sectionApplies "1090" ∧
    (section26Individual ∧ consideredSourceListedForCanada)

/-- Section 1090.1. Models the deemed Canadian business in respect of the disposition during the year. -/
def deemedCanadianBusinessOnDisposition (c : Context)
    (individualUnder26OrCorporationUnder27 listedPropertyDisposition : Prop)
    : Prop :=
  c.sectionApplies "1090.1" ∧
    (individualUnder26OrCorporationUnder27 ∧ listedPropertyDisposition)

/-- Section 1090.2. Models inclusion of rights and options without requiring an existing immovable. -/
def immovableOrTimberRightIncluded (c : Context)
    (rightInOrOptionOnProperty immovableOrTimberProperty : Prop)
    : Prop :=
  c.sectionApplies "1090.2" ∧
    (rightInOrOptionOnProperty ∧ immovableOrTimberProperty)

/-- Section 1091. Models aggregate income and deduction arithmetic using verified components. -/
def taxableCanadianIncomeNetCalculation (c : Context)
    (section26Individual : Prop)
    (net section1090Income hypothetical3138 allowedDeductions : Int)
    : Prop :=
  c.sectionApplies "1091" ∧
    (section26Individual ∧ net = section1090Income + hypothetical3138 - allowedDeductions)

/-- Section 1091.0.1. Models departure timing for special Canadian income deduction. -/
def ceasedCanadianResidenceSpecialDeductionScope (c : Context)
    (ceasedResidenceAfterFebruary272000 yearEndsAfterCessation nonresidentThroughoutRemainingPeriod : Prop)
    : Prop :=
  c.sectionApplies "1091.0.1" ∧
    (ceasedResidenceAfterFebruary272000 ∧ yearEndsAfterCessation ∧ nonresidentThroughoutRemainingPeriod)

/-- Section 1091.2. Models the knowledge criterion for the investor definition relative to a nonresident. -/
def canadianInvestorKnowledge (c : Context)
    (investorResidentKnownOrKnowableAfterInquiry : Prop)
    : Prop :=
  c.sectionApplies "1091.2" ∧
    (investorResidentKnownOrKnowableAfterInquiry)

/-- Section 1091.3. Models the non-affiliated individual route against business deeming from designated services alone. -/
def investmentServiceIndividualBusinessSafeHarbour (c : Context)
    (nonresidentIndividualNotTrust onlyCanadianNexusDesignatedServices qualifyingCanadianProvider affiliatedAtRelevantTime : Prop)
    : Prop :=
  c.sectionApplies "1091.3" ∧
    (nonresidentIndividualNotTrust ∧ onlyCanadianNexusDesignatedServices ∧ qualifyingCanadianProvider ∧ ¬ affiliatedAtRelevantTime)

/-- Section 1091.4. Models the attributed non-arm’s-length relationship for the specified Title. -/
def serviceProviderDeemedNotAtArmsLength (c : Context)
    (s1091_3Applies coveredEntity providerNotAtArmsLengthWithPromoter : Prop)
    : Prop :=
  c.sectionApplies "1091.4" ∧
    (s1091_3Applies ∧ coveredEntity ∧ providerNotAtArmsLengthWithPromoter)

/-- Section 1092. Models employment deeming for section 26. -/
def deemedEmployedInQuebec (c : Context)
    (nonResidentCanada eligibleUnder1093 : Prop)
    : Prop :=
  c.sectionApplies "1092" ∧
    (nonResidentCanada ∧ eligibleUnder1093)

/-- Section 1093. Models the full-time Québec student branch. -/
def fullTimeQuebecStudentBranch (c : Context)
    (nonResidentCanada fullTimeQuebecPostSecondaryAttendance : Prop)
    : Prop :=
  c.sectionApplies "1093" ∧
    (nonResidentCanada ∧ fullTimeQuebecPostSecondaryAttendance)

/-- Section 1094. Models the immovable-property branch of taxable Québec property. -/
def taxableQuebecImmovableBranch (c : Context)
    (immovable situatedInQuebec : Prop)
    : Prop :=
  c.sectionApplies "1094" ∧
    (immovable ∧ situatedInQuebec)

/-- Section 1095. Models the territorial substitution to the section 1094 definition. -/
def taxableCanadianPropertyGeographicSubstitution (c : Context)
    (computingTaxableCanadianProperty replacesQuebecWithCanada otherSubstitutionsVerified : Prop)
    : Prop :=
  c.sectionApplies "1095" ∧
    (computingTaxableCanadianProperty ∧ replacesQuebecWithCanada ∧ otherSubstitutionsVerified)

/-- Section 1096. Models inclusion of a right or option whether or not the property exists. -/
def propertyIncludesRightOrOption (c : Context)
    (rightInProperty optionOnProperty : Prop)
    : Prop :=
  c.sectionApplies "1096" ∧
    (rightInProperty ∨ optionOnProperty)

/-- Section 1096.1. Models deemed end and immediate restart of the individual’s year. -/
def nonresidentFixedPlaceBusinessCessationYearEnd (c : Context)
    (nonresident ceasedListedFixedPlaceBusiness noResumptionSameYear resourcePropertyDisposedWhileInactive personIsIndividualOtherThanGraduatedEstate : Prop)
    : Prop :=
  c.sectionApplies "1096.1" ∧
    (nonresident ∧ ceasedListedFixedPlaceBusiness ∧ (noResumptionSameYear ∨ resourcePropertyDisposedWhileInactive) ∧ personIsIndividualOtherThanGraduatedEstate)

/-- Section 1096.2. Models scope of special cessation-year income computation. -/
def cessationYearIncomeComputationScope (c : Context)
    (coveredNonresident under10961 yearEndingAtCessation : Prop)
    : Prop :=
  c.sectionApplies "1096.2" ∧
    (coveredNonresident ∧ under10961 ∧ yearEndingAtCessation)

/-- Section 1097. Models the optional advance notice window and property exclusion gate. -/
def advanceDispositionNoticeAllowed (c : Context)
    (nonResidentIndividual taxableQuebecProperty excludedFrom1097 : Prop)
    (noticeDay dispositionDay : Nat)
    : Prop :=
  c.sectionApplies "1097" ∧
    (nonResidentIndividual ∧ taxableQuebecProperty ∧ ¬ excludedFrom1097 ∧ noticeDay < dispositionDay)

/-- Section 1098. Models issuance on receipt of notice and payment or acceptable surety. -/
def advanceDispositionCertificate (c : Context)
    (noticeUnder1097 requiredPayment acceptableSurety : Prop)
    : Prop :=
  c.sectionApplies "1098" ∧
    (noticeUnder1097 ∧ (requiredPayment ∨ acceptableSurety))

/-- Section 1099. Models ten-day registered-mail notice when required. -/
def dispositionNoticeTenDays (c : Context)
    (registeredMail : Prop)
    (dispositionDay noticeDay : Nat)
    : Prop :=
  c.sectionApplies "1099" ∧
    (registeredMail ∧ dispositionDay ≤ noticeDay ∧ noticeDay ≤ dispositionDay + 10)

/-- Section 1100. Models issuance on receipt of notice and payment or acceptable surety following disposition. -/
def actualDispositionCertificate (c : Context)
    (noticeUnder1099 requiredPayment acceptableSurety : Prop)
    : Prop :=
  c.sectionApplies "1100" ∧
    (noticeUnder1099 ∧ (requiredPayment ∨ acceptableSurety))

/-- Section 1101. Models 12.875% on excess over the certified amount for the ordinary purchaser route. -/
def nonresidentVendorPurchaserTaxBase (c : Context)
    (coveredPurchase exceptionsCleared : Prop)
    (tax purchasePrice certifiedAmount : Nat)
    : Prop :=
  c.sectionApplies "1101" ∧
    (coveredPurchase ∧ exceptionsCleared ∧ 800 * tax = 103 * (purchasePrice - certifiedAmount))

/-- Section 1101.1. Models all three conditions for the treaty-based purchaser exception. -/
def reasonableTreatyResidencePurchaserException (c : Context)
    (nonresidentVendor purchaserReasonablyConcludesTreatyResidence propertyWouldBeTreatyProtected section11012Notice : Prop)
    : Prop :=
  c.sectionApplies "1101.1" ∧
    (nonresidentVendor ∧ purchaserReasonablyConcludesTreatyResidence ∧ propertyWouldBeTreatyProtected ∧ section11012Notice)

/-- Section 1101.2. Models the outer 30-day purchaser-notice deadline. -/
def purchaserNoticeTimely (c : Context)
    (acquisitionDay noticeDay : Nat)
    : Prop :=
  c.sectionApplies "1101.2" ∧
    (noticeDay ≤ acquisitionDay + 30)

/-- Section 1102. Models one specified disposition category. -/
def nonresidentInsuranceDispositionScope (c : Context)
    (nonresident disposedOrProposesDisposal coveredLifePolicy excludedProperty : Prop)
    : Prop :=
  c.sectionApplies "1102" ∧
    (nonresident ∧ disposedOrProposesDisposal ∧ coveredLifePolicy ∧ ¬ excludedProperty)

/-- Section 1102.1. Models one covered property route to special disposition treatment. -/
def nonresidentPropertyDispositionToTaxpayerScope (c : Context)
    (nonresident dispositionOrProposalToTaxpayer coveredLifePolicy excludedProperty : Prop)
    : Prop :=
  c.sectionApplies "1102.1" ∧
    (nonresident ∧ dispositionOrProposalToTaxpayer ∧ coveredLifePolicy ∧ ¬ excludedProperty)

/-- Section 1102.2. Models payment rule scope. -/
def specialNonresidentPurchaserPaymentScope (c : Context)
    (taxpayer acquiresFromNonresident propertyUnder11021 : Prop)
    : Prop :=
  c.sectionApplies "1102.2" ∧
    (taxpayer ∧ acquiresFromNonresident ∧ propertyUnder11021)

/-- Section 1102.3. Models insurer deemed acquirer for sections 1102.1 and 1102.2 using verified proceeds under sections 966–977.1. -/
def policyInsurerDeemedAcquirer (c : Context)
    (nonresidentDisposesCoveredPolicy listedDispositionEvent : Prop)
    (deemedConsideration statutoryProceeds : Nat)
    : Prop :=
  c.sectionApplies "1102.3" ∧
    (nonresidentDisposesCoveredPolicy ∧ listedDispositionEvent ∧ deemedConsideration = statutoryProceeds)

/-- Section 1102.4. Models first listed exclusion route. -/
def dispositionExcludedPropertyScope (c : Context)
    (nonresident propertyTaxableQuebecSolelyUnderListedBasis : Prop)
    : Prop :=
  c.sectionApplies "1102.4" ∧
    (nonresident ∧ propertyTaxableQuebecSolelyUnderListedBasis)

/-- Section 1102.5. Models treaty-protected property status and the notice requirement for related purchasers. -/
def treatyExemptPropertyPurchaseNotice (c : Context)
    (nonresidentVendor treatyProtectedProperty relatedPurchaser purchaserNotice : Prop)
    : Prop :=
  c.sectionApplies "1102.5" ∧
    (nonresidentVendor ∧ treatyProtectedProperty ∧ (relatedPurchaser → purchaserNotice))

/-- Section 1103. Models deduction of taxed capital gains for section 771(1). -/
def investmentCorporationCapitalGainDeduction (c : Context)
    (investmentCorporation : Prop)
    (taxedCapitalGains deduction : Int)
    : Prop :=
  c.sectionApplies "1103" ∧
    (investmentCorporation ∧ deduction = taxedCapitalGains)

/-- Section 1104. Models the 80% qualifying-property threshold at a checked point in time. -/
def investmentCorporationPropertyThreshold (c : Context)
    (eligibleProperty totalProperty : Nat)
    : Prop :=
  c.sectionApplies "1104" ∧
    (80 * totalProperty ≤ 100 * eligibleProperty)

/-- Section 1104.0.1. Models excess of taxable gains over allowable losses and section 729 deduction. -/
def taxedCapitalGainsAmount (c : Context)
    (taxableGains allowableLosses deductionUnder729 taxedCapitalGains : Nat)
    : Prop :=
  c.sectionApplies "1104.0.1" ∧
    (taxedCapitalGains = taxableGains - (allowableLosses + deductionUnder729))

/-- Section 1104.1. Models the election and asset scope. -/
def investmentCorporationReturnElectionScope (c : Context)
    (validReturnElection coveredShareOrDebt remainingConditions : Prop)
    : Prop :=
  c.sectionApplies "1104.1" ∧
    (validReturnElection ∧ coveredShareOrDebt ∧ remainingConditions)

/-- Section 1105. Models exact arithmetic of the two components. -/
def investmentCorporationAggregate (c : Context)
    (covered1104hPurpose : Prop)
    (aggregate taxableIncomeExcess dividendsExcess : Int)
    : Prop :=
  c.sectionApplies "1105" ∧
    (covered1104hPurpose ∧ 3 * aggregate = 2 * taxableIncomeExcess + 3 * dividendsExcess)

/-- Section 1106. Models the dividend election gate. -/
def investmentCorporationDividendElectionScope (c : Context)
    (dividendPayable investmentCorporationThroughoutYear validPrescribedElection : Prop)
    : Prop :=
  c.sectionApplies "1106" ∧
    (dividendPayable ∧ investmentCorporationThroughoutYear ∧ validPrescribedElection)

/-- Section 1106.1. Models the override of restricted financial institution status. -/
def investmentCorporationNotRestrictedInstitution (c : Context)
    (investmentCorporation otherwiseRestrictedFinancialInstitution : Prop)
    : Prop :=
  c.sectionApplies "1106.1" ∧
    (investmentCorporation ∧ otherwiseRestrictedFinancialInstitution)

/-- Section 1106.2. Models disapplication of the listed rules. -/
def investmentFundShareExchangeRulesDisplaced (c : Context)
    (coveredFundClassShare exchangeOrDispositionForInvestmentCorporationShare statutoryException : Prop)
    : Prop :=
  c.sectionApplies "1106.2" ∧
    (coveredFundClassShare ∧ exchangeOrDispositionForInvestmentCorporationShare ∧ ¬ statutoryException)

/-- Section 1107. Models the default Part I application with necessary modifications. -/
def investmentCorporationPartOneApplies (c : Context)
    (investmentCorporation bookProvidesOtherwise : Prop)
    : Prop :=
  c.sectionApplies "1107" ∧
    (investmentCorporation ∧ ¬ bookProvidesOtherwise)

/-- Section 1108. Models taxed capital gains cross-reference. -/
def mortgageCorporationTaxedGainsDefinition (c : Context)
    (bookPurpose : Prop)
    (source : String)
    : Prop :=
  c.sectionApplies "1108" ∧
    (bookPurpose ∧ source = "1104.0.1")

/-- Section 1109. Models dividend class and payment timing. -/
def mortgageCorporationOrdinaryDividendDeductionTiming (c : Context)
    (mortgageInvestmentCorporation taxableDividend capitalGainsDividend paidDuringYear paidWithin90DaysAfter : Prop)
    : Prop :=
  c.sectionApplies "1109" ∧
    (mortgageInvestmentCorporation ∧ taxableDividend ∧ ¬ capitalGainsDividend ∧ (paidDuringYear ∨ paidWithin90DaysAfter))

/-- Section 1110. Models half-deduction for verified capital gains dividends. -/
def mortgageCorporationCapitalDividendHalfDeduction (c : Context)
    (mortgageInvestmentCorporation qualifyingPeriod secondParagraphCleared : Prop)
    (deducted qualifyingDividends : Nat)
    : Prop :=
  c.sectionApplies "1110" ∧
    (mortgageInvestmentCorporation ∧ qualifyingPeriod ∧ secondParagraphCleared ∧ 2 * deducted = qualifyingDividends)

/-- Section 1111. Models the range of deductions barred to a mortgage investment corporation. -/
def mortgageInvestmentDeductionBar (c : Context)
    (mortgageInvestmentCorporation : Prop)
    (deductionSection : Nat)
    : Prop :=
  c.sectionApplies "1111" ∧
    (mortgageInvestmentCorporation ∧ 738 ≤ deductionSection ∧ deductionSection ≤ 745)

/-- Section 1112. Models deemed interest treatment of ordinary taxable dividend receipts. -/
def mortgageDividendDeemedInterest (c : Context)
    (shareholderReceivedTaxableDividend mortgageInvestmentCorporation capitalGainsDividend : Prop)
    : Prop :=
  c.sectionApplies "1112" ∧
    (shareholderReceivedTaxableDividend ∧ mortgageInvestmentCorporation ∧ ¬ capitalGainsDividend)

/-- Section 1113. Models election gate for dividend treatment. -/
def mortgageCapitalGainsDividendElectionScope (c : Context)
    (mortgageInvestmentCorporation dividendPaidWithin1110Period prescribedElection : Prop)
    : Prop :=
  c.sectionApplies "1113" ∧
    (mortgageInvestmentCorporation ∧ dividendPaidWithin1110Period ∧ prescribedElection)

/-- Section 1114. Models the statutory deeming of a mortgage investment corporation as public. -/
def mortgageInvestmentDeemedPublic (c : Context)
    (mortgageInvestmentCorporation : Prop)
    : Prop :=
  c.sectionApplies "1114" ∧
    (mortgageInvestmentCorporation)

/-- Section 1115. Models default application of Part I with necessary modifications. -/
def mortgageInvestmentCorporationPartOneApplies (c : Context)
    (mortgageInvestmentCorporation bookProvidesOtherwise : Prop)
    : Prop :=
  c.sectionApplies "1115" ∧
    (mortgageInvestmentCorporation ∧ ¬ bookProvidesOtherwise)

/-- Section 1116. Models dividend election scope. -/
def mutualFundCorporationDividendElectionScope (c : Context)
    (dividendPayable mutualFundCorporationThroughoutYear validPrescribedElection : Prop)
    : Prop :=
  c.sectionApplies "1116" ∧
    (dividendPayable ∧ mutualFundCorporationThroughoutYear ∧ validPrescribedElection)

/-- Section 1117. Models the prescribed corporation qualification branch. -/
def mutualFundCorporationPrescribedBranch (c : Context)
    (prescribedCorporation section11171Exclusion : Prop)
    : Prop :=
  c.sectionApplies "1117" ∧
    (prescribedCorporation ∧ ¬ section11171Exclusion)

/-- Section 1117.0.1. Models the interior of the historical deemed status period using YYYYMMDD. -/
def legacyMutualFundCorporateDeemingUntilDeadline (c : Context)
    (validFederal131Election : Prop)
    (incorporation day qualificationDate : Nat)
    : Prop :=
  c.sectionApplies "1117.0.1" ∧
    (validFederal131Election ∧ incorporation ≤ day ∧ day < min 20171231 qualificationDate)

/-- Section 1117.1. Models the purpose-based corporate exclusion subject to externally verified exceptions. -/
def mutualFundCorporationNonresidentBenefitExclusionScope (c : Context)
    (reasonableNonresidentBenefitConclusion statutoryException : Prop)
    : Prop :=
  c.sectionApplies "1117.1" ∧
    (reasonableNonresidentBenefitConclusion ∧ ¬ statutoryException)

/-- Section 1118. Models displacement of the listed dividend presumption. -/
def mutualFundCorporationReorganizationDividendPresumptionExcluded (c : Context)
    (mutualFundCorporationAtRelevantTime sections504To510DividendPresumption : Prop)
    : Prop :=
  c.sectionApplies "1118" ∧
    (mutualFundCorporationAtRelevantTime ∧ sections504To510DividendPresumption)

/-- Section 1118.1. Models the override of restricted financial institution status. -/
def mutualFundCorporationNotRestrictedInstitution (c : Context)
    (mutualFundCorporation otherwiseRestrictedFinancialInstitution : Prop)
    : Prop :=
  c.sectionApplies "1118.1" ∧
    (mutualFundCorporation ∧ otherwiseRestrictedFinancialInstitution)

/-- Section 1118.2. Models displacement of the enumerated share exchange rules. -/
def mutualFundCorporationShareExchangeRulesDisplaced (c : Context)
    (coveredShare exchangeOrDispositionForAnotherShare statutoryException : Prop)
    : Prop :=
  c.sectionApplies "1118.2" ∧
    (coveredShare ∧ exchangeOrDispositionForAnotherShare ∧ ¬ statutoryException)

/-- Section 1119. Models application of section 1103 with necessary modifications. -/
def mutualFundCorporationUses1103 (c : Context)
    (mutualFundCorporationThroughoutYear : Prop)
    : Prop :=
  c.sectionApplies "1119" ∧
    (mutualFundCorporationThroughoutYear)

/-- Section 1120. Models principal qualification gates. -/
def mutualFundTrustQualification (c : Context)
    (canadianResidentUnitTrust onlyPermittedUndertaking prescribedConditions section11201Exclusion : Prop)
    : Prop :=
  c.sectionApplies "1120" ∧
    (canadianResidentUnitTrust ∧ onlyPermittedUndertaking ∧ prescribedConditions ∧ ¬ section11201Exclusion)

/-- Section 1120.0.0.1. Models the ordinary-income portion disallowance. -/
def redemptionAllocationNonGainDeductionBar (c : Context)
    (mutualFundTrustThroughoutYear allocationForBeneficiaryRedemption outsideDispositionProceeds nonGainIncomePortion : Prop)
    : Prop :=
  c.sectionApplies "1120.0.0.1" ∧
    (mutualFundTrustThroughoutYear ∧ allocationForBeneficiaryRedemption ∧ outsideDispositionProceeds ∧ nonGainIncomePortion)

/-- Section 1120.0.0.2. Models override in the ETF-only route. -/
def exchangeTradedOnlyRedemptionsDisplaceOrdinaryFormula (c : Context)
    (section1120001Redemption allOfferedUnitsListedOnDesignatedCanadianExchange allContinuouslyDistributed : Prop)
    : Prop :=
  c.sectionApplies "1120.0.0.2" ∧
    (section1120001Redemption ∧ allOfferedUnitsListedOnDesignatedCanadianExchange ∧ allContinuouslyDistributed)

/-- Section 1120.0.1. Models temporal and federal election gates. -/
def firstYearMutualFundTrustElectionGate (c : Context)
    (becameMutualFundTrust validFederalElection : Prop)
    (firstYearEnd qualification : Nat)
    : Prop :=
  c.sectionApplies "1120.0.1" ∧
    (becameMutualFundTrust ∧ validFederalElection ∧ qualification < firstYearEnd + 91)

/-- Section 1120.0.2. Models the continuity deeming’s initial cessation gate. -/
def calendarYearMutualFundTrustContinuityScope (c : Context)
    (wouldCeaseDuringCalendarYear furtherStatutoryConditions : Prop)
    : Prop :=
  c.sectionApplies "1120.0.2" ∧
    (wouldCeaseDuringCalendarYear ∧ furtherStatutoryConditions)

/-- Section 1120.1. Models purpose-based trust exclusion subject to verified exceptions. -/
def mutualFundTrustNonresidentBenefitExclusionScope (c : Context)
    (reasonableNonresidentBenefitConclusion statutoryException : Prop)
    : Prop :=
  c.sectionApplies "1120.1" ∧
    (reasonableNonresidentBenefitConclusion ∧ ¬ statutoryException)

/-- Section 1121. Models substitution of capital dividend for dividend other than a taxable dividend in section 667. -/
def mutualFundTrustDividendTerminology (c : Context)
    (mutualFundTrust applyingSection667 : Prop)
    : Prop :=
  c.sectionApplies "1121" ∧
    (mutualFundTrust ∧ applyingSection667)

/-- Section 1121.1. Models designation gate. -/
def mutualFundTrustReturnDesignationGate (c : Context)
    (mutualFundTrustThroughoutYear designationInFiscalReturn qualifyingUnitAmount : Prop)
    : Prop :=
  c.sectionApplies "1121.1" ∧
    (mutualFundTrustThroughoutYear ∧ designationInFiscalReturn ∧ qualifyingUnitAmount)

/-- Section 1121.2. Models sum of verified statutory components. -/
def mutualFundTrustUnitDesignationAggregate (c : Context)
    (coveredUnitAmount : Prop)
    (designated componentA componentB : Nat)
    : Prop :=
  c.sectionApplies "1121.2" ∧
    (coveredUnitAmount ∧ designated = componentA + componentB)

/-- Section 1121.3. Models eligibility for cost base addition. -/
def unitCostBaseAdditionScope (c : Context)
    (mutualFundTrustUnit applicableAmountIncludedInIncome : Prop)
    : Prop :=
  c.sectionApplies "1121.3" ∧
    (mutualFundTrustUnit ∧ applicableAmountIncludedInIncome)

/-- Section 1121.4. Models aggregate cap against income computed before listed deductions. -/
def mutualFundTrustDesignationDeductionCap (c : Context)
    (aggregateUnder11211a : Prop)
    (deduction preDeductionIncome : Nat)
    : Prop :=
  c.sectionApplies "1121.4" ∧
    (aggregateUnder11211a ∧ deduction ≤ preDeductionIncome)

/-- Section 1121.5. Models next-year designation deeming of verified excess. -/
def mutualFundTrustExcessDesignationCarryForward (c : Context)
    (listedPurpose : Prop)
    (carryForward designated deductible : Nat)
    : Prop :=
  c.sectionApplies "1121.5" ∧
    (listedPurpose ∧ carryForward = designated - deductible)

/-- Section 1121.6. Models loss of designation effect when exempt status changes the calculated amount. -/
def taxExemptHolderDesignationDisregarded (c : Context)
    (coveredDesignation exemptHolderOwnedDuringYear reasonableCounterfactualAmountDiffers : Prop)
    : Prop :=
  c.sectionApplies "1121.6" ∧
    (coveredDesignation ∧ exemptHolderOwnedDuringYear ∧ reasonableCounterfactualAmountDiffers)

/-- Section 1121.7. Models Québec year-end deeming on the federal December 15 date. -/
def federalDecember15TrustYearEndDeeming (c : Context)
    (validFederal13211Election excludedApplication federalYearEndsDecember15BecauseOfElection : Prop)
    : Prop :=
  c.sectionApplies "1121.7" ∧
    (validFederal13211Election ∧ ¬ excludedApplication ∧ federalYearEndsDecember15BecauseOfElection)

/-- Section 1121.7.1. Models the return-to-ordinary-year gate using YYYYMMDD. -/
def returnToOrdinaryTrustTaxYearGate (c : Context)
    (trustYearEndsDecember15Under11217 grantedSpecifiedFederalApplication : Prop)
    (grantedDate : Nat)
    : Prop :=
  c.sectionApplies "1121.7.1" ∧
    (trustYearEndsDecember15Under11217 ∧ grantedSpecifiedFederalApplication ∧ 20061219 < grantedDate)

/-- Section 1121.8. Models attribution of covered section 600 amounts to the earlier trust year. -/
def partnershipResultsAttributedToDecember15TrustYear (c : Context)
    (trustIsPartner partnershipPeriodEndsAfterDecember15 trustYearEndsDecember15Under11217 amountOtherwiseForSubsequentYear : Prop)
    : Prop :=
  c.sectionApplies "1121.8" ∧
    (trustIsPartner ∧ partnershipPeriodEndsAfterDecember15 ∧ trustYearEndsDecember15Under11217 ∧ amountOtherwiseForSubsequentYear)

/-- Section 1121.9. Models attribution of listed amounts from another trust to the earlier beneficiary trust year. -/
def otherTrustResultsAttributedToDecember15TrustYear (c : Context)
    (trustIsBeneficiary otherTrustYearEndsAfterDecember15 beneficiaryTrustYearEndsDecember15Under11217 listedAmountOtherwiseForSubsequentYear : Prop)
    : Prop :=
  c.sectionApplies "1121.9" ∧
    (trustIsBeneficiary ∧ otherTrustYearEndsAfterDecember15 ∧ beneficiaryTrustYearEndsDecember15Under11217 ∧ listedAmountOtherwiseForSubsequentYear)

end QuebecLaw.TaxationAct.Provisions7641To7740
