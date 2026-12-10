import Std

namespace QuebecLaw.TaxationAct.Provisions511To610

/-- I-3, s. 83.0.5. Models fair-market-value cost at entry to qualifying inventory. -/
def nonresidentNewCanadianInventoryCost (verifiedApplicableVersion : Prop)
    (becomesCanadianBusinessInventory nonresident notOtherwiseAcquiredAtThatTime : Prop) (fairValue deemedCost : Nat) : Prop :=
  verifiedApplicableVersion ∧ (becomesCanadianBusinessInventory ∧ nonresident ∧ notOtherwiseAcquiredAtThatTime → deemedCost = fairValue)

/-- I-3, s. 83.0.7. Models scoped exclusion of derivative agreements from inventory. -/
def derivativesOutsideInventory (verifiedApplicableVersion : Prop)
    (isListedOrSimilarDerivative treatedAsInventoryForSections83To85point6 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (isListedOrSimilarDerivative → ¬ treatedAsInventoryForSections83To85point6)

/-- I-3, s. 83.1. Models inclusion of established statutory amounts in inventory land cost. -/
def landInventoryCostInclusion (verifiedApplicableVersion : Prop)
    (landInBusinessInventory verifiedStatutoryAmount includedInLandCost : Prop) : Prop :=
  verifiedApplicableVersion ∧ (landInBusinessInventory ∧ verifiedStatutoryAmount → includedInLandCost)

/-- I-3, s. 84. Models continuity of opening and closing inventory value. -/
def openingInventoryMatchesPriorClosing (verifiedApplicableVersion : Prop)
    (openingValue priorYearClosingValue : Nat) : Prop :=
  verifiedApplicableVersion ∧ (openingValue = priorYearClosingValue)

/-- I-3, s. 84.1. Models continuity of the chosen valuation method subject to authority to change it. -/
def consistentInventoryValuationMethod (verifiedApplicableVersion : Prop)
    (ordinaryBusiness permittedMethodUsedAtYearEnd ministerAuthorizedChange sameMethodNextYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ordinaryBusiness ∧ permittedMethodUsedAtYearEnd ∧ ¬ ministerAuthorizedChange → sameMethodNextYear)

/-- I-3, s. 85. Models correction trigger for nonconforming opening valuation. -/
def adjustIncorrectOpeningInventory (verifiedApplicableVersion : Prop)
    (openingInventoryValuationNotAsRequired adjustmentRequired : Prop) : Prop :=
  verifiedApplicableVersion ∧ (openingInventoryValuationNotAsRequired → adjustmentRequired)

/-- I-3, s. 85.1. Models the work-in-progress branch scope. -/
def professionalWorkInProgressValuationScope (verifiedApplicableVersion : Prop)
    (professionalBusiness yearEndWorkInProgress : Prop) : Prop :=
  verifiedApplicableVersion ∧ (professionalBusiness ∧ yearEndWorkInProgress)

/-- I-3, s. 85.2. Models one inventory valuation exclusion class. -/
def excludeObsoleteDamagedOrDefectiveItems (verifiedApplicableVersion : Prop)
    (obsoleteDamagedOrDefective section85point1Applies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (obsoleteDamagedOrDefective → ¬ section85point1Applies)

/-- I-3, s. 85.3. Models the professional work-in-progress classification. -/
def noncapitalWorkInProgressTreatedAsInventory (verifiedApplicableVersion : Prop)
    (noncapital professionalWorkInProgress includedInInventory : Prop) : Prop :=
  verifiedApplicableVersion ∧ (noncapital ∧ professionalWorkInProgress → includedInInventory)

/-- I-3, s. 85.3.1. Models nil cost absent the documentation required for the supplier class. -/
def undocumentedMetalRecyclingInventoryNil (verifiedApplicableVersion : Prop)
    (coveredMetalRecyclingInventory acquiredFromRegisteredSupplier obtainedQSTNumber signedRequiredDocument : Prop) (deemedCost : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredMetalRecyclingInventory ∧ ¬ ((acquiredFromRegisteredSupplier ∧ obtainedQSTNumber) ∨ (¬ acquiredFromRegisteredSupplier ∧ signedRequiredDocument)) → deemedCost = 0)

/-- I-3, s. 85.3.2. Models one requirement for acquisition records. -/
def metalAcquisitionRecordIdentityFields (verifiedApplicableVersion : Prop)
    (recordUnderSection85point3point1B hasRequiredSellerIdentityFields : Prop) : Prop :=
  verifiedApplicableVersion ∧ (recordUnderSection85point3point1B → hasRequiredSellerIdentityFields)

/-- I-3, s. 85.4. Models the creator and type of activity requirement. -/
def artisticEndeavourCreationGate (verifiedApplicableVersion : Prop)
    (businessOfCreatingListedOrSimilarWorks createdByIndividual : Prop) : Prop :=
  verifiedApplicableVersion ∧ (businessOfCreatingListedOrSimilarWorks ∧ createdByIndividual)

/-- I-3, s. 85.5. Models the nil inventory election effect. -/
def electedArtisticInventoryNil (verifiedApplicableVersion : Prop)
    (individualNotTrust validCoveredFederalElection artisticInventory : Prop) (inventoryValue : Nat) : Prop :=
  verifiedApplicableVersion ∧ (individualNotTrust ∧ validCoveredFederalElection ∧ artisticInventory → inventoryValue = 0)

/-- I-3, s. 85.6. Models continuing treatment absent applicable valid federal revocation. -/
def artisticInventoryElectionContinuation (verifiedApplicableVersion : Prop)
    (priorSection85point5Election validFederalRevocationForYear continuesNilTreatment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (priorSection85point5Election ∧ ¬ validFederalRevocationForYear → continuesNilTreatment)

/-- I-3, s. 85.7. Models the financial-institution branch of mark-to-market deeming. -/
def institutionEligibleDerivativeMarkToMarket (verifiedApplicableVersion : Prop)
    (validFederalElection financialInstitution coveredYear eligibleDerivativeHeld deemedMarkToMarket : Prop) : Prop :=
  verifiedApplicableVersion ∧ (validFederalElection ∧ financialInstitution ∧ coveredYear ∧ eligibleDerivativeHeld → deemedMarkToMarket)

/-- I-3, s. 85.8. Models agreement classification as an entry prerequisite. -/
def eligibleDerivativeAgreementClass (verifiedApplicableVersion : Prop)
    (listedOrSimilarAgreement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (listedOrSimilarAgreement)

/-- I-3, s. 85.9. Models the opening fair-value disposition amount. -/
def firstElectionYearOpeningDeemedDisposition (verifiedApplicableVersion : Prop)
    (holdsEligibleDerivativeAtStartOfFirstElectionYear noSubstantiallySimilarPriorMethod : Prop) (fairValue deemedDispositionAmount : Int) : Prop :=
  verifiedApplicableVersion ∧ (holdsEligibleDerivativeAtStartOfFirstElectionYear ∧ noSubstantiallySimilarPriorMethod → deemedDispositionAmount = fairValue)

/-- I-3, s. 85.10. Models the prohibition when section 85.7 does not apply. -/
def nonElectionDerivativeMethodProhibition (verifiedApplicableVersion : Prop)
    (taxpayerInSection85point7BClass yearWithoutElection substantiallySimilarMethodAllowed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxpayerInSection85point7BClass ∧ yearWithoutElection → ¬ substantiallySimilarMethodAllowed)

/-- I-3, s. 85.11. Models holding during participation despite lack of property status. -/
def holdingDeemingForNonPropertyDerivative (verifiedApplicableVersion : Prop)
    (eligibleDerivativeNotProperty partyToAgreement deemedHeld : Prop) : Prop :=
  verifiedApplicableVersion ∧ (eligibleDerivativeNotProperty ∧ partyToAgreement → deemedHeld)

/-- I-3, s. 85.12. Models scope gate for predecessor treatment. -/
def amalgamationDerivativeContinuityScope (verifiedApplicableVersion : Prop)
    (qualifyingSection544Amalgamation predecessorWithin85point7B : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingSection544Amalgamation ∧ predecessorWithin85point7B)

/-- I-3, s. 86. Models alignment to a verified qualifying fiscal-period amount. -/
def proprietorsBusinessIncomeAlignedToFiscalPeriod (verifiedApplicableVersion : Prop)
    (individualProprietor noException : Prop) (fiscalIncome deemedIncome : Int) : Prop :=
  verifiedApplicableVersion ∧ (individualProprietor ∧ noException → deemedIncome = fiscalIncome)

/-- I-3, s. 87. Models a receipt inclusion category for services not yet rendered. -/
def advanceServiceReceiptsIncluded (verifiedApplicableVersion : Prop)
    (receivedInBusinessForServicesNotYetRendered includedInBusinessIncome : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receivedInBusinessForServicesNotYetRendered → includedInBusinessIncome)

/-- I-3, s. 87.0.1. Models A × B − C with verified values, exact before rounding. -/
def partnershipInterestIncomeInclusionFormula (verifiedApplicableVersion : Prop)
    (interestAggregate proportionNumerator proportionDenominator section580Offset included : Int) : Prop :=
  verifiedApplicableVersion ∧ (0 < proportionDenominator ∧ (included + section580Offset) * proportionDenominator = interestAggregate * proportionNumerator)

/-- I-3, s. 87.0.2. Models (A × B − C − D) × E with fractional factors represented exactly before rounding. -/
def partnershipFinanceExpenseInclusionFormula (verifiedApplicableVersion : Prop)
    (amountA numeratorB denominatorB amountC amountD numeratorE denominatorE inclusion : Int) : Prop :=
  verifiedApplicableVersion ∧ (0 < denominatorB ∧ 0 < denominatorE ∧ inclusion * denominatorB * denominatorE = (amountA * numeratorB - (amountC + amountD) * denominatorB) * numeratorE)

/-- I-3, s. 87.2. Models corporate business-status scope and inclusion of verified deemed amounts. -/
def personalServicesBusinessInclusionGate (verifiedApplicableVersion : Prop)
    (carriesOrPreviouslyCarriedPersonalServicesBusiness amountDeemedUnderApplicableRule included : Prop) : Prop :=
  verifiedApplicableVersion ∧ (carriesOrPreviouslyCarriedPersonalServicesBusiness ∧ amountDeemedUnderApplicableRule → included)

/-- I-3, s. 87.2.1. Models exception to deferral for the covered amounts. -/
def section87GDoesNotDeferSpecifiedIncome (verifiedApplicableVersion : Prop)
    (otherwiseIncludedUnderSpecifiedRule deferredBySection87G : Prop) : Prop :=
  verifiedApplicableVersion ∧ (otherwiseIncludedUnderSpecifiedRule → ¬ deferredBySection87G)

/-- I-3, s. 87.2.2. Models source or place attribution. -/
def deemedTaxSourceOfIncludedPartnershipAmount (verifiedApplicableVersion : Prop)
    (includedUnderParagraphM1OrM2 relatedPartnershipDeductionFromSource sameSourceDeemed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (includedUnderParagraphM1OrM2 ∧ relatedPartnershipDeductionFromSource → sameSourceDeemed)

/-- I-3, s. 87.3. Models scope trigger for the section 87(w) rule. -/
def partnershipOrTrustAssistanceScope (verifiedApplicableVersion : Prop)
    (beneficiaryOrPartner receivedInRespectOfCoveredActivities : Prop) : Prop :=
  verifiedApplicableVersion ∧ (beneficiaryOrPartner ∧ receivedInRespectOfCoveredActivities)

/-- I-3, s. 87.3.1. Models limits on the expense category and receipt scope. -/
def assistanceAmountEligibleExpenseScope (verifiedApplicableVersion : Prop)
    (amountRelatesToListedEligibleExpense qualifyingReceipt : Prop) : Prop :=
  verifiedApplicableVersion ∧ (amountRelatesToListedEligibleExpense ∧ qualifyingReceipt)

/-- I-3, s. 87.4. Models basic applicability threshold for a verified assistance receipt. -/
def assistanceElectionScope (verifiedApplicableVersion : Prop)
    (otherwiseIncludedUnder87W amountRelatesToOutlayOrExpense : Prop) : Prop :=
  verifiedApplicableVersion ∧ (otherwiseIncludedUnder87W ∧ amountRelatesToOutlayOrExpense)

/-- I-3, s. 87.5. Models treatment of a verified federal deemed payment for paragraph 87(w). -/
def federalDeemedPaymentAssistanceScope (verifiedApplicableVersion : Prop)
    (deemedPaidUnderFederal127point421Paragraph2Or3 classifiedAsGovernmentAssistance : Prop) : Prop :=
  verifiedApplicableVersion ∧ (deemedPaidUnderFederal127point421Paragraph2Or3 → classifiedAsGovernmentAssistance)

/-- I-3, s. 88. Models the half-inclusion as interest from a qualifying Québec or Canada savings bond bonus, before rounding. -/
def governmentSavingsBondBonusInterest (verifiedApplicableVersion : Prop)
    (eligibleCashBonusNotAgreedAtIssue : Prop) (bonus interest : Nat) : Prop :=
  verifiedApplicableVersion ∧ (eligibleCashBonusNotAgreedAtIssue → 2 * interest = bonus)

/-- I-3, s. 89. Models historical time cutoff for inclusion of the specified receivable. -/
def pre2007ReceivableIncomeScope (verifiedApplicableVersion : Prop)
    (eligibleAmountBecomesReceivable : Prop) (taxYearStartDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (eligibleAmountBecomesReceivable ∧ taxYearStartDate < 20070101)

/-- I-3, s. 90. Models specified government and mandatary categories for section 89. -/
def coveredPublicReceivableEntity (verifiedApplicableVersion : Prop)
    (stateOrCanadianOrOtherProvincialCrown qualifyingMandatary : Prop) : Prop :=
  verifiedApplicableVersion ∧ (stateOrCanadianOrOtherProvincialCrown ∨ qualifyingMandatary)

/-- I-3, s. 91. Models one exclusion class. -/
def excludeSchoolOrMunicipalTaxFromSection89 (verifiedApplicableVersion : Prop)
    (reasonablySchoolOrMunicipalTax section89Applies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reasonablySchoolOrMunicipalTax → ¬ section89Applies)

/-- I-3, s. 91.1. Models inclusion of the verified production tax amount. -/
def foreignOilGasProductionTaxInclusion (verifiedApplicableVersion : Prop)
    (verifiedForeignOilAndGasBusiness : Prop) (productionTaxAmount included : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedForeignOilAndGasBusiness → included = productionTaxAmount)

/-- I-3, s. 91.2. Models the business deeming for qualifying dispositions. -/
def flippedPropertyDispositionAsBusiness (verifiedApplicableVersion : Prop)
    (qualifyingFlippedPropertyGain after2022 : Prop) (deemedBusiness : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingFlippedPropertyGain ∧ after2022 → deemedBusiness)

/-- I-3, s. 91.3. Models ordinary holding-period and property conditions subject to a verified exception. -/
def ordinaryFlippedPropertyDefinition (verifiedApplicableVersion : Prop)
    (canadianHousingOrAcquisitionRight alreadyInventory lifeEventException : Prop) (consecutiveOwnershipDays : Nat) : Prop :=
  verifiedApplicableVersion ∧ (canadianHousingOrAcquisitionRight ∧ ¬ alreadyInventory ∧ ¬ lifeEventException ∧ consecutiveOwnershipDays < 365)

/-- I-3, s. 91.4. Models nil loss treatment. -/
def flippedPropertyBusinessLossNil (verifiedApplicableVersion : Prop)
    (lossFromBusinessForFlippedProperty : Prop) (deemedLoss : Nat) : Prop :=
  verifiedApplicableVersion ∧ (lossFromBusinessForFlippedProperty → deemedLoss = 0)

/-- I-3, s. 92. Models scope of interest accrual rule subject to impairment exception. -/
def specifiedEntityAccruedInterestGate (verifiedApplicableVersion : Prop)
    (coveredEntity accruedDebtInterest section92point1point1Exception : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredEntity ∧ accruedDebtInterest ∧ ¬ section92point1point1Exception)

/-- I-3, s. 92.1. Models entry gates to the anniversary-interest inclusion. -/
def investmentContractInterestAnniversaryGate (verifiedApplicableVersion : Prop)
    (notSubjectToSection92 holdsRightOnAnniversary impairmentException : Prop) : Prop :=
  verifiedApplicableVersion ∧ (notSubjectToSection92 ∧ holdsRightOnAnniversary ∧ ¬ impairmentException)

/-- I-3, s. 92.1.1. Models the impairment-period exclusion from specified rules. -/
def impairedDebtInterestRuleException (verifiedApplicableVersion : Prop)
    (debtImpairedThroughoutRelevantPart meetsStatutoryDeductionCondition affectedInterestRulesApply : Prop) : Prop :=
  verifiedApplicableVersion ∧ (debtImpairedThroughoutRelevantPart ∧ meetsStatutoryDeductionCondition → ¬ affectedInterestRulesApply)

/-- I-3, s. 92.5. Models prescribed-debt accrual deeming. -/
def prescribedDebtInterestAccrual (verifiedApplicableVersion : Prop)
    (acquiredRightInPrescribedDebt interestComputedAsPrescribed deemedAccrued : Prop) : Prop :=
  verifiedApplicableVersion ∧ (acquiredRightInPrescribedDebt ∧ interestComputedAsPrescribed → deemedAccrued)

/-- I-3, s. 92.5.1. Models threshold for the disposition rule. -/
def debtRightDispositionUnequalProportions (verifiedApplicableVersion : Prop)
    (disposedOfDebtRight unequalPrincipalAndInterestShares : Prop) : Prop :=
  verifiedApplicableVersion ∧ (disposedOfDebtRight ∧ unequalPrincipalAndInterestShares)

/-- I-3, s. 92.5.2. Models A−B for each verified property-income component. -/
def nisaPropertyIncomeInclusionComponent (verifiedApplicableVersion : Prop)
    (verifiedA verifiedB component : Nat) : Prop :=
  verifiedApplicableVersion ∧ (component = verifiedA - verifiedB)

/-- I-3, s. 92.5.2.1. Models payment of Fund No. 2 balance immediately before acquisition. -/
def corporateControlAcquisitionNisaPayment (verifiedApplicableVersion : Prop)
    (controlAcquired : Prop) (nisaFund2Balance deemedPaid : Nat) : Prop :=
  verifiedApplicableVersion ∧ (controlAcquired → deemedPaid = nisaFund2Balance)

/-- I-3, s. 92.5.3. Models restriction on inclusion based solely on the credit. -/
def nisaCreditAloneNotIncome (verifiedApplicableVersion : Prop)
    (soleGroundIsAddingOrCreditingNisaFund2 incomeIncluded : Prop) : Prop :=
  verifiedApplicableVersion ∧ (soleGroundIsAddingOrCreditingNisaFund2 → ¬ incomeIncluded)

/-- I-3, s. 92.5.3.1. Models A−B for each verified business-income component. -/
def farmStabilizationBusinessIncomeComponent (verifiedApplicableVersion : Prop)
    (verifiedA verifiedB component : Nat) : Prop :=
  verifiedApplicableVersion ∧ (component = verifiedA - verifiedB)

/-- I-3, s. 92.5.3.2. Models the sole-ground limitation. -/
def stabilizationCreditAloneNotIncome (verifiedApplicableVersion : Prop)
    (soleGroundIsAddingOrCreditingStabilizationAccount incomeIncluded : Prop) : Prop :=
  verifiedApplicableVersion ∧ (soleGroundIsAddingOrCreditingStabilizationAccount → ¬ incomeIncluded)

/-- I-3, s. 92.5.3.3. Models continuing deemed Québec activity until verified account termination. -/
def formerFarmerDeemedContinuingBusiness (verifiedApplicableVersion : Prop)
    (ceasedQuebecFarm stillHasCoveredAccount notYetTerminated deemedStillCarriesOn : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ceasedQuebecFarm ∧ stillHasCoveredAccount ∧ notYetTerminated → deemedStillCarriesOn)

/-- I-3, s. 92.7. Models first date branch with verified calendar input. -/
def firstInvestmentContractAnniversary (verifiedApplicableVersion : Prop)
    (oneYearAfterDayBeforeIssue anniversaryDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (anniversaryDay = oneYearAfterDayBeforeIssue)

/-- I-3, s. 92.11. Models date and holding gates subject to verified exceptions. -/
def lifeInsuranceAnniversaryIncomeTrigger (verifiedApplicableVersion : Prop)
    (lastAcquiredAfter1989 holdsOnAnniversary policyException : Prop) : Prop :=
  verifiedApplicableVersion ∧ (lastAcquiredAfter1989 ∧ holdsOnAnniversary ∧ ¬ policyException)

/-- I-3, s. 92.13. Models statutory entry condition for the special annuity computation. -/
def annuityContractAdjustmentScope (verifiedApplicableVersion : Prop)
    (section92point11AppliesOrWouldWithAnniversary : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section92point11AppliesOrWouldWithAnniversary)

/-- I-3, s. 92.16. Models principal transition gate and separate contract treatment. -/
def legacyAnnuityPremiumSeparateContract (verifiedApplicableVersion : Prop)
    (lastAcquiredBefore1990 firstPremiumNotFixedBefore1990 firstPremiumPaidAfter1989 exceptionApplies deemedSeparateContract : Prop) : Prop :=
  verifiedApplicableVersion ∧ (lastAcquiredBefore1990 ∧ firstPremiumNotFixedBefore1990 ∧ firstPremiumPaidAfter1989 ∧ ¬ exceptionApplies → deemedSeparateContract)

/-- I-3, s. 92.18. Models the scope and separate-policy deeming. -/
def legacyLifePolicyRiderSeparatePolicy (verifiedApplicableVersion : Prop)
    (lastAcquiredBefore1990 riderAddedAfter1989 providesAdditionalLifeInsurance separatePolicy : Prop) : Prop :=
  verifiedApplicableVersion ∧ (lastAcquiredBefore1990 ∧ riderAddedAfter1989 ∧ providesAdditionalLifeInsurance → separatePolicy)

/-- I-3, s. 92.19. Models prescription of exempt policy status. -/
def exemptLifePolicyRegulatoryDefinition (verifiedApplicableVersion : Prop)
    (qualifiesUnderPrescribedExemptPolicyDefinition : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifiesUnderPrescribedExemptPolicyDefinition)

/-- I-3, s. 92.22. Models entry condition for inventory disposition inclusion. -/
def inventoryDispositionDeductionInclusionGate (verifiedApplicableVersion : Prop)
    (disposedOfInventoryInYear section141AmountDeductedForProperty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (disposedOfInventoryInYear ∧ section141AmountDeductedForProperty)

/-- I-3, s. 92.23. Models base year as immediately preceding taxation year using consecutive year ordinals. -/
def insurerBaseYearPrecedesTransitionYear (verifiedApplicableVersion : Prop)
    (baseYear transitionYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (baseYear + 1 = transitionYear)

/-- I-3, s. 92.24. Models inclusion of reserve transition amount where positive. -/
def positiveReserveTransitionAmountIncluded (verifiedApplicableVersion : Prop)
    (canadianInsuranceBusinessTransitionYear : Prop) (verifiedReserveTransitionAmount included : Int) : Prop :=
  verifiedApplicableVersion ∧ (canadianInsuranceBusinessTransitionYear ∧ 0 < verifiedReserveTransitionAmount → included = verifiedReserveTransitionAmount)

/-- I-3, s. 92.25. Models threshold for the later income inclusion. -/
def transitionDeductionCreatesLaterInclusion (verifiedApplicableVersion : Prop)
    (deductedUnder175point2point17InTransitionYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (deductedUnder175point2point17InTransitionYear)

/-- I-3, s. 92.26. Models threshold for transitional treatment of a covered winding-up. -/
def insuranceWindingUpContinuityScope (verifiedApplicableVersion : Prop)
    (woundUpIntoParentUnder556 parentCarriesInsuranceBusinessImmediatelyAfter : Prop) : Prop :=
  verifiedApplicableVersion ∧ (woundUpIntoParentUnder556 ∧ parentCarriesInsuranceBusinessImmediatelyAfter)

/-- I-3, s. 92.27. Models threshold for section 92.28. -/
def insuranceTransferRuleGateway (verifiedApplicableVersion : Prop)
    (insurerTransfersCoveredProperty toQualifyingCorporation statutoryConditionsMet : Prop) : Prop :=
  verifiedApplicableVersion ∧ (insurerTransfersCoveredProperty ∧ toQualifyingCorporation ∧ statutoryConditionsMet)

/-- I-3, s. 92.28. Models continuity of corporate identity for the covered provisions. -/
def insuranceTransferContinuity (verifiedApplicableVersion : Prop)
    (transferUnderSection92point27 transfereeDeemedContinuation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (transferUnderSection92point27 → transfereeDeemedContinuation)

/-- I-3, s. 92.29. Models scope of business cessation transition. -/
def insuranceBusinessCessationAdjustmentGate (verifiedApplicableVersion : Prop)
    (ceasesAllOrSubstantiallyAllCoveredBusiness notExcludedAmalgamation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ceasesAllOrSubstantiallyAllCoveredBusiness ∧ notExcludedAmalgamation)

/-- I-3, s. 92.30. Models statutory cessation gate and transaction exclusions. -/
def insurerCeasesToExistAdjustmentGate (verifiedApplicableVersion : Prop)
    (insurerCeasesToExist excludedWindingUpOrAmalgamation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (insurerCeasesToExist ∧ ¬ excludedWindingUpOrAmalgamation)

/-- I-3, s. 92.31. Models core conditions for the restapling rule. -/
def restapledSecurityRuleScope (verifiedApplicableVersion : Prop)
    (restaplingInYear relevantPriorUnstapling section158point18DenialRenewed noInterveningStapling : Prop) : Prop :=
  verifiedApplicableVersion ∧ (restaplingInYear ∧ relevantPriorUnstapling ∧ section158point18DenialRenewed ∧ noInterveningStapling)

/-- I-3, s. 92.32. Models triggering inclusion for section 1037 purposes. -/
def section1037RestapledIncomeScope (verifiedApplicableVersion : Prop)
    (inclusionUnder9231SecondParagraphA : Prop) : Prop :=
  verifiedApplicableVersion ∧ (inclusionUnder9231SecondParagraphA)

/-- I-3, s. 92.33. Models alignment of amount and source. -/
def federalHybridMismatchInclusionAlignment (verifiedApplicableVersion : Prop)
    (requiredFederalInclusionUnder12point7Paragraph3 : Prop) (federalAmount quebecAmount : Int) (sameSourceAsPayment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requiredFederalInclusionUnder12point7Paragraph3 → quebecAmount = federalAmount ∧ sameSourceAsPayment)

/-- I-3, s. 93. Models the classification context for total depreciation allowed. -/
def allowedDepreciationTotalScope (verifiedApplicableVersion : Prop)
    (computedForPrescribedClass allowedAmountsWithinStatutoryRule : Prop) : Prop :=
  verifiedApplicableVersion ∧ (computedForPrescribedClass ∧ allowedAmountsWithinStatutoryRule)

/-- I-3, s. 93.1. Models triggering the special building disposition regime. -/
def buildingDispositionSpecificRulesGate (verifiedApplicableVersion : Prop)
    (qualifyingDispositionInYear section932Or933RegimeApplies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingDispositionInYear → section932Or933RegimeApplies)

/-- I-3, s. 93.2. Models the qualifying land disposition gate. -/
def buildingAndLandDispositionScope (verifiedApplicableVersion : Prop)
    (coveredBuildingDisposition taxpayerOrNonArmLengthPersonDisposesQualifyingLandInYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredBuildingDisposition ∧ taxpayerOrNonArmLengthPersonDisposesQualifyingLandInYear)

/-- I-3, s. 93.3. Models the fallback ownership gate. -/
def buildingWithoutLandDispositionScope (verifiedApplicableVersion : Prop)
    (section932Inapplicable taxpayerOrNonArmLengthPersonOwnedLandBeforeDisposition : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section932Inapplicable ∧ taxpayerOrNonArmLengthPersonOwnedLandBeforeDisposition)

/-- I-3, s. 93.3.1. Models transferor and exclusion gateway. -/
def coveredTransferorDispositionGateway (verifiedApplicableVersion : Prop)
    (dispositionByPersonOrPartnership notListedExcludedDisposition : Prop) : Prop :=
  verifiedApplicableVersion ∧ (dispositionByPersonOrPartnership ∧ notListedExcludedDisposition)

/-- I-3, s. 93.4. Models the 12-month entry gate from verified period information. -/
def lossRestrictionEventAcquisitionWindow (verifiedApplicableVersion : Prop)
    (lossRestrictionEvent : Prop) (monthsSinceQualifyingAcquisition : Nat) : Prop :=
  verifiedApplicableVersion ∧ (lossRestrictionEvent ∧ monthsSinceQualifyingAcquisition ≤ 12)

/-- I-3, s. 93.5. Models formation timing condition. -/
def recentlyFormedTaxpayerDeemingScope (verifiedApplicableVersion : Prop)
    (formedOrCreatedDuringSection934Window : Prop) : Prop :=
  verifiedApplicableVersion ∧ (formedOrCreatedDuringSection934Window)

/-- I-3, s. 93.6. Models the availability limitation for undepreciated capital cost. -/
def capitalCostAvailabilityPrerequisite (verifiedApplicableVersion : Prop)
    (coveredCapitalCostRule exceptedProperty propertyNotYetAvailable includeCapitalCostInUCC : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredCapitalCostRule ∧ ¬ exceptedProperty ∧ propertyNotYetAvailable → ¬ includeCapitalCostInUCC)

/-- I-3, s. 93.7. Models earliest date among three triggers in the case where none of the remaining triggers applies. -/
def nonbuildingEarliestAvailableUseSubset (verifiedApplicableVersion : Prop)
    (onlyModeledTriggersApplicable : Prop) (firstIncomeUse post357DayYearStart beforeDisposition availability : Nat) : Prop :=
  verifiedApplicableVersion ∧ (onlyModeledTriggersApplicable → availability = min firstIncomeUse (min post357DayYearStart beforeDisposition))

/-- I-3, s. 93.8. Models earliest of four triggers when the replacement-property trigger is inapplicable. -/
def buildingEarliestAvailableUseSubset (verifiedApplicableVersion : Prop)
    (onlyModeledTriggersApplicable : Prop) (firstSubstantiallyAllUse completion post357DayYearStart beforeDisposition availability : Nat) : Prop :=
  verifiedApplicableVersion ∧ (onlyModeledTriggersApplicable → availability = min firstSubstantiallyAllUse (min completion (min post357DayYearStart beforeDisposition)))

/-- I-3, s. 93.9. Models special property class and principal use criterion. -/
def specialNonbuildingUseScope (verifiedApplicableVersion : Prop)
    (qualifyingAcquiredProperty otherThanBuilding specialGrossRevenuePurpose : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingAcquiredProperty ∧ otherThanBuilding ∧ specialGrossRevenuePurpose)

/-- I-3, s. 93.10. Models earlier-of timing where a prescribed date applies. -/
def nonArmLengthOrReorganizationEarlierAvailability (verifiedApplicableVersion : Prop)
    (verifiedConditions : Prop) (acquiredDate prescribedDate availability : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedConditions → availability = min acquiredDate prescribedDate)

/-- I-3, s. 93.11. Models the scope of the acquisition look-through rule. -/
def priorOwnerAcquisitionTimingScope (verifiedApplicableVersion : Prop)
    (propertyAcquiredFromPerson eligibleReferencedAvailabilityBranch : Prop) : Prop :=
  verifiedApplicableVersion ∧ (propertyAcquiredFromPerson ∧ eligibleReferencedAvailabilityBranch)

/-- I-3, s. 93.12. Models Class 13 characterization of the verified statutory excess. -/
def nonArmLengthLeaseCapitalization (verifiedApplicableVersion : Prop)
    (leasedDepreciablePropertyFromNonArmLengthPerson : Prop) (verifiedExcess deemedClass13Cost : Nat) : Prop :=
  verifiedApplicableVersion ∧ (leasedDepreciablePropertyFromNonArmLengthPerson → deemedClass13Cost = verifiedExcess)

end QuebecLaw.TaxationAct.Provisions511To610
