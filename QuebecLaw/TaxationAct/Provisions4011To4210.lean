namespace QuebecLaw.TaxationAct.Provisions4011To4210

/-- Verify the controlling legal edition, dates and historical or transitional applicability. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 785.4.1. Models succession of the first four instants as discrete event positions. -/
def qualifyingExchangeTimeOrder (c : Context)
    (transfer first second third : Nat)
    : Prop :=
  c.sectionApplies "785.4.1" ∧
    (first = transfer + 1 ∧ second = first + 1 ∧ third = second + 1)

/-- Section 785.5. Models the fund-property disposition trigger. -/
def fundPropertyDeemedDisposition (c : Context)
    (qualifyingExchange coveredFundProperty excludedTransfer : Prop)
    : Prop :=
  c.sectionApplies "785.5" ∧
    (qualifyingExchange ∧ coveredFundProperty ∧ ¬ excludedTransfer)

/-- Section 785.5.1. Routes nondepreciable property to its own deemed transfer rules. -/
def nondepreciableExchangeProperty (c : Context)
    (qualifyingTransfer depreciable : Prop)
    : Prop :=
  c.sectionApplies "785.5.1" ∧
    (qualifyingTransfer ∧ ¬ depreciable)

/-- Section 785.5.2. Routes depreciable property to its own deemed transfer rules. -/
def depreciableExchangeProperty (c : Context)
    (qualifyingTransfer depreciable : Prop)
    : Prop :=
  c.sectionApplies "785.5.2" ∧
    (qualifyingTransfer ∧ depreciable)

/-- Section 785.6. Selects the nondepreciable property branch for the cross-referenced amount. -/
def nondepreciableAmountRoute (c : Context)
    (propertyUnder78551 : Prop)
    : Prop :=
  c.sectionApplies "785.6" ∧
    (propertyUnder78551)

/-- Section 786. Models the time limit for a deductible patronage dividend. -/
def patronageDividendTiming (c : Context)
    (paidInYear paidWithinFollowing12Months remainingRules : Prop)
    : Prop :=
  c.sectionApplies "786" ∧
    ((paidInYear ∨ paidWithinFollowing12Months) ∧ remainingRules)

/-- Section 786.1. Models a cooperative qualification gate on non-arm’s-length patronage deductions. -/
def nonArmsLengthPatronageCooperativeGate (c : Context)
    (nonArmsLengthCustomer describedCooperative otherConditions : Prop)
    : Prop :=
  c.sectionApplies "786.1" ∧
    (nonArmsLengthCustomer ∧ describedCooperative ∧ otherConditions)

/-- Section 787. Models the prospect-of-entitlement criterion for deduction. -/
def customersHadDividendProspect (c : Context)
    (prospectHeldForthToCustomersForYear : Prop)
    : Prop :=
  c.sectionApplies "787" ∧
    (prospectHeldForthToCustomersForYear)

/-- Section 788. Models one way to meet section 787. -/
def charterEstablishesDividendProspect (c : Context)
    (prospectInIncorporatingInstrument : Prop)
    : Prop :=
  c.sectionApplies "788" ∧
    (prospectInIncorporatingInstrument)

/-- Section 789. Models the same-rate rule with adjustment for categories and qualities. -/
def samePatronageRateByComparableGoods (c : Context)
    (sameRateForComparableCategoriesAndQualities : Prop)
    : Prop :=
  c.sectionApplies "789" ∧
    (sameRateForComparableCategoriesAndQualities)

/-- Section 790. Models the prerequisite route for board-mediated sales. -/
def marketingBoardPatronageScope (c : Context)
    (statutoryBoard sellerDelivered boardResold otherConditions : Prop)
    : Prop :=
  c.sectionApplies "790" ∧
    (statutoryBoard ∧ sellerDelivered ∧ boardResold ∧ otherConditions)

/-- Section 791. Models contemplated instrument forms. -/
def patronageDividendInstrumentForm (c : Context)
    (certificateOfIndebtedness share qualifyingIssuer : Prop)
    : Prop :=
  c.sectionApplies "791" ∧
    ((certificateOfIndebtedness ∨ share) ∧ qualifyingIssuer)

/-- Section 792. Models the lesser-of rule for differing member rates. -/
def differentMemberRateDividendCap (c : Context)
    (differentMemberRate : Prop)
    (deduction allPatronageDividends memberBusinessIncome nonmemberDividends : Nat)
    : Prop :=
  c.sectionApplies "792" ∧
    (differentMemberRate ∧ deduction = min allPatronageDividends (memberBusinessIncome + nonmemberDividends))

/-- Section 792.1. Models applicability of the non-deductible dividend treatment. -/
def nondeductibleMemberPatronageRoute (c : Context)
    (yearEndsAfter1985 amountNotDeductible paidToMembers : Prop)
    : Prop :=
  c.sectionApplies "792.1" ∧
    (yearEndsAfter1985 ∧ amountNotDeductible ∧ paidToMembers)

/-- Section 793. Models attribution from pre-deduction income. -/
def memberBusinessIncomeBasis (c : Context)
    (forSection792 beforePatronageDeduction : Prop)
    : Prop :=
  c.sectionApplies "793" ∧
    (forSection792 ∧ beforePatronageDeduction)

/-- Section 795. Models ordinary recipient inclusion with externally checked exceptions. -/
def receivedPatronageDividendInclusion (c : Context)
    (receivedDuringTaxYear exceptionApplies : Prop)
    : Prop :=
  c.sectionApplies "795" ∧
    (receivedDuringTaxYear ∧ ¬ exceptionApplies)

/-- Section 796. Models the exclusion route for eligible property or services. -/
def nonIncomePurchaseDividendExclusion (c : Context)
    (qualifyingPropertyOrServices dividendBasedOnVolumeOfWorkForCoveredCooperative : Prop)
    : Prop :=
  c.sectionApplies "796" ∧
    (qualifyingPropertyOrServices ∧ ¬ dividendBasedOnVolumeOfWorkForCoveredCooperative)

/-- Section 796.1. Routes the continuance application to its defined reference. -/
def wheatBoardApplicationReference (c : Context)
    (isContinuanceApplicationUnderDefinition : Prop)
    : Prop :=
  c.sectionApplies "796.1" ∧
    (isContinuanceApplicationUnderDefinition)

/-- Section 796.2. Models noninclusion of eligible debt principal on acquisition. -/
def eligibleDebtPrincipalExcluded (c : Context)
    (eligibleTrust acquiresEligibleDebt : Prop)
    : Prop :=
  c.sectionApplies "796.2" ∧
    (eligibleTrust ∧ acquiresEligibleDebt)

/-- Section 796.3. Models the scope of special debt exchange treatment. -/
def eligibleDebtDispositionScope (c : Context)
    (eligibleTrust disposesOfEligibleDebt considerationIncludesEligibleShares : Prop)
    : Prop :=
  c.sectionApplies "796.3" ∧
    (eligibleTrust ∧ disposesOfEligibleDebt ∧ considerationIncludesEligibleShares)

/-- Section 796.4. Models the section 657 deduction restriction. -/
def eligibleTrustSection657DeductionDenied (c : Context)
    (eligibleTrustAtTimeInYear deductionUnder657 : Prop)
    : Prop :=
  c.sectionApplies "796.4" ∧
    (eligibleTrustAtTimeInYear ∧ deductionUnder657)

/-- Section 796.5. Models noninclusion on qualifying acquisition. -/
def farmerEligibleUnitNoImmediateInclusion (c : Context)
    (participatingFarmer eligibleUnitIssuedByEligibleTrust : Prop)
    : Prop :=
  c.sectionApplies "796.5" ∧
    (participatingFarmer ∧ eligibleUnitIssuedByEligibleTrust)

/-- Section 796.6. Models the eligible-unit transition trigger on death. -/
def farmerDeathBeforeUnitReceived (c : Context)
    (participatingFarmer entitledImmediatelyBeforeDeath notYetReceived : Prop)
    : Prop :=
  c.sectionApplies "796.6" ∧
    (participatingFarmer ∧ entitledImmediatelyBeforeDeath ∧ notYetReceived)

/-- Section 796.7. Models the disposition scope. -/
def eligibleUnitDispositionScope (c : Context)
    (disposesOfEligibleUnit trustEligibleAtDisposition : Prop)
    : Prop :=
  c.sectionApplies "796.7" ∧
    (disposesOfEligibleUnit ∧ trustEligibleAtDisposition)

/-- Section 796.8. Models the scope of the special death rules. -/
def farmerDeathWhileHoldingUnit (c : Context)
    (ownsEligibleUnitImmediatelyBeforeDeath acquiredAsParticipatingFarmerFromTrust : Prop)
    : Prop :=
  c.sectionApplies "796.8" ∧
    (ownsEligibleUnitImmediatelyBeforeDeath ∧ acquiredAsParticipatingFarmerFromTrust)

/-- Section 796.9. Models the ordinary disposition route. -/
def farmerOrdinaryEligibleUnitDisposition (c : Context)
    (acquiredFromEligibleTrustAsParticipatingFarmer disposedExcludedRoute : Prop)
    : Prop :=
  c.sectionApplies "796.9" ∧
    (acquiredFromEligibleTrustAsParticipatingFarmer ∧ ¬ disposedExcludedRoute)

/-- Section 796.10. Models exclusion of section 688.1 on eligible wind-up. -/
def eligibleWindUpExcludes6881 (c : Context)
    (eligibleTrust distributesEligibleWindUpProperty : Prop)
    : Prop :=
  c.sectionApplies "796.10" ∧
    (eligibleTrust ∧ distributesEligibleWindUpProperty)

/-- Section 796.11. Routes cessation to section 999.1 on the stated deeming. -/
def eligibleTrustCessationRoutes9991 (c : Context)
    (ceasedEligibleTrust : Prop)
    : Prop :=
  c.sectionApplies "796.11" ∧
    (ceasedEligibleTrust)

/-- Section 796.12. Models share eligibility within the statutory event. -/
def eligibleShareHoldingGate (c : Context)
    (holdsEligibleShareOrPriorBoardStockDividendShare otherConditions : Prop)
    : Prop :=
  c.sectionApplies "796.12" ∧
    (holdsEligibleShareOrPriorBoardStockDividendShare ∧ otherConditions)

/-- Section 796.13. Models the exchange route to section 796.14. -/
def allSharesExchangeScope (c : Context)
    (eligibleTrust disposedAllCoveredShares conditionsForNewShares : Prop)
    : Prop :=
  c.sectionApplies "796.13" ∧
    (eligibleTrust ∧ disposedAllCoveredShares ∧ conditionsForNewShares)

/-- Section 796.14. Models the old-share disposition deeming. -/
def oldShareDeemedDisposed (c : Context)
    (section79613Exchange oldShareExchanged : Prop)
    : Prop :=
  c.sectionApplies "796.14" ∧
    (section79613Exchange ∧ oldShareExchanged)

/-- Section 796.15. Models the federal cessation cross-reference. -/
def federalCessationDeemingTrigger (c : Context)
    (ceasedUnderFederal1352Subsection16b : Prop)
    : Prop :=
  c.sectionApplies "796.15" ∧
    (ceasedUnderFederal1352Subsection16b)

/-- Section 797. Models the legal constitution gate on the basic definition. -/
def creditUnionConstitutionGate (c : Context)
    (incorporatedOrOrganizedAsCreditUnion otherDefinitionConditions : Prop)
    : Prop :=
  c.sectionApplies "797" ∧
    (incorporatedOrOrganizedAsCreditUnion ∧ otherDefinitionConditions)

/-- Section 798. Models the record-and-entitlements route. -/
def recordedCreditUnionMemberRoute (c : Context)
    (recordedAsMember entitledToParticipateAndUseServices : Prop)
    : Prop :=
  c.sectionApplies "798" ∧
    (recordedAsMember ∧ entitledToParticipateAndUseServices)

/-- Section 800. Models the deductible payment timing gate for member payments. -/
def creditUnionMemberPaymentTiming (c : Context)
    (member qualifyingBonusOrAllocation paidInYear paidWithinFollowing12Months : Prop)
    : Prop :=
  c.sectionApplies "800" ∧
    (member ∧ qualifyingBonusOrAllocation ∧ (paidInYear ∨ paidWithinFollowing12Months))

/-- Section 801. Models the eligibility route to interest deeming. -/
def creditUnionShareInterestTreatmentScope (c : Context)
    (sharePaymentReceivedOrReceivable creditUnion qualifyingShareAndPayment : Prop)
    : Prop :=
  c.sectionApplies "801" ∧
    (sharePaymentReceivedOrReceivable ∧ creditUnion ∧ qualifyingShareAndPayment)

/-- Section 802. Models exclusion from dividend characterization for amounts deemed interest. -/
def deemedInterestIsNotDividend (c : Context)
    (deemedInterestUnder801 : Prop)
    : Prop :=
  c.sectionApplies "802" ∧
    (deemedInterestUnder801)

/-- Section 803. Models income inclusion for a borrowing-based allocation on income-earning borrowing. -/
def borrowingAllocationIncomeInclusion (c : Context)
    (receivedCreditUnionAllocation borrowingToEarnIncome : Prop)
    : Prop :=
  c.sectionApplies "803" ∧
    (receivedCreditUnionAllocation ∧ borrowingToEarnIncome)

/-- Section 803.1. Models validity and timing of the federal election. -/
def creditUnionFederalElectionDateGate (c : Context)
    (validFederal13751Election electionAfterDecember192006 : Prop)
    : Prop :=
  c.sectionApplies "803.1" ∧
    (validFederal13751Election ∧ electionAfterDecember192006)

/-- Section 803.2. Models entry into the election consequences. -/
def electedCreditUnionTaxYearScope (c : Context)
    (electionUnder8031 forRelevantYear : Prop)
    : Prop :=
  c.sectionApplies "803.2" ∧
    (electionUnder8031 ∧ forRelevantYear)

/-- Section 804. Models the federal incorporation route. -/
def federalDepositInsuranceCorporation (c : Context)
    (incorporatedByFederalDepositInsuranceAct : Prop)
    : Prop :=
  c.sectionApplies "804" ∧
    (incorporatedByFederalDepositInsuranceAct)

/-- Section 805. Models an annual qualification gate on the alternative corporation route. -/
def depositInsurancePrimaryPurposeGate (c : Context)
    (paragraph804bCorporation primaryStatutoryStabilizationPurpose otherConditions : Prop)
    : Prop :=
  c.sectionApplies "805" ∧
    (paragraph804bCorporation ∧ primaryStatutoryStabilizationPurpose ∧ otherConditions)

/-- Section 806. Models the insured-deposit membership definition. -/
def insuredDepositsMemberInstitution (c : Context)
    (depositLiabilitiesInsuredByCorporation : Prop)
    : Prop :=
  c.sectionApplies "806" ∧
    (depositLiabilitiesInsuredByCorporation)

/-- Section 806.1. Models scope of the supplemental statutory rule. -/
def depositInstitutionSupplementaryScope (c : Context)
    (withinTitle outsideListedExceptions : Prop)
    : Prop :=
  c.sectionApplies "806.1" ∧
    (withinTitle ∧ outsideListedExceptions)

/-- Section 807. Models deeming the deposit insurer neither a private corporation nor a savings and credit union. -/
def depositInsurerExcludedCorporationClasses (c : Context)
    (depositInsuranceCorporation : Prop)
    : Prop :=
  c.sectionApplies "807" ∧
    (depositInsuranceCorporation)

/-- Section 808. Models the default income computation route. -/
def depositInsurerGeneralIncomeComputation (c : Context)
    (depositInsuranceCorporation noSpecialTitleRule : Prop)
    : Prop :=
  c.sectionApplies "808" ∧
    (depositInsuranceCorporation ∧ noSpecialTitleRule)

/-- Section 809. Models inclusion of profits or gains from disposed owned obligations. -/
def depositInsurerOwnedObligationGainsIncluded (c : Context)
    (depositInsuranceCorporation ownedObligation disposedForGainInYear : Prop)
    : Prop :=
  c.sectionApplies "809" ∧
    (depositInsuranceCorporation ∧ ownedObligation ∧ disposedForGainInYear)

/-- Section 810. Models one deductible loss category. -/
def nonmemberObligationLossDeduction (c : Context)
    (depositInsuranceCorporation ownedObligation nonmemberIssuer lossOnDispositionInYear : Prop)
    : Prop :=
  c.sectionApplies "810" ∧
    (depositInsuranceCorporation ∧ ownedObligation ∧ nonmemberIssuer ∧ lossOnDispositionInYear)

/-- Section 813. Models denial of the deduction for member assistance. -/
def depositInsurerMemberAssistanceDeductionDenied (c : Context)
    (depositInsuranceCorporation assistanceToMemberInstitution : Prop)
    : Prop :=
  c.sectionApplies "813" ∧
    (depositInsuranceCorporation ∧ assistanceToMemberInstitution)

/-- Section 814. Models inclusion of listed assistance and related receipts. -/
def memberInstitutionAssistanceInclusion (c : Context)
    (memberInstitution receivedCoveredAmountInYear : Prop)
    : Prop :=
  c.sectionApplies "814" ∧
    (memberInstitution ∧ receivedCoveredAmountInYear)

/-- Section 815. Models the premium and assessment deduction route. -/
def memberInstitutionPremiumDeductionGate (c : Context)
    (memberInstitution section808PremiumOrAssessment otherConditions : Prop)
    : Prop :=
  c.sectionApplies "815" ∧
    (memberInstitution ∧ section808PremiumOrAssessment ∧ otherConditions)

/-- Section 815.1. Models the repayment route for previously included receipts. -/
def memberInstitutionRepaymentGate (c : Context)
    (memberInstitution repaidDepositInsurerInYear previouslyIncludedUnderListedRule : Prop)
    : Prop :=
  c.sectionApplies "815.1" ∧
    (memberInstitution ∧ repaidDepositInsurerInYear ∧ previouslyIncludedUnderListedRule)

/-- Section 816. Models the insurer scope including mutual corporations. -/
def quebecForProfitInsuranceScope (c : Context)
    (corporation quebecInsuranceBusinessForPecuniaryGain inTaxationYear : Prop)
    : Prop :=
  c.sectionApplies "816" ∧
    (corporation ∧ quebecInsuranceBusinessForPecuniaryGain ∧ inTaxationYear)

/-- Section 817. Models deeming insurance business based on covered contractual participation. -/
def insuranceBusinessContractDeemingGate (c : Context)
    (corporation partyDuringYear qualifyingInsuranceArrangement : Prop)
    : Prop :=
  c.sectionApplies "817" ∧
    (corporation ∧ partyDuringYear ∧ qualifyingInsuranceArrangement)

/-- Section 818. Models the insurer-class scope of designated insurance property. -/
def designatedInsurancePropertyScopeGate (c : Context)
    (insurer canadianResident neverLifeBusinessInYear : Prop)
    : Prop :=
  c.sectionApplies "818" ∧
    (insurer ∧ ¬ (canadianResident ∧ neverLifeBusinessInYear))

/-- Section 818.1. Models the affected class for specified private corporation deeming. -/
def otherwisePrivateNonlifeInsurerGate (c : Context)
    (insurer lifeInsuranceCorporation otherwisePrivate listedPurpose : Prop)
    : Prop :=
  c.sectionApplies "818.1" ∧
    (insurer ∧ ¬ lifeInsuranceCorporation ∧ otherwisePrivate ∧ listedPurpose)

/-- Section 822. Models the threshold for deemed receipt character in insurer income. -/
def insuranceArrangementReceiptCharacterGate (c : Context)
    (receivedUnderSection817Arrangement : Prop)
    : Prop :=
  c.sectionApplies "822" ∧
    (receivedUnderSection817Arrangement)

/-- Section 823. Models applicability of sections 824–829. -/
def internationalInsurerRulesScope (c : Context)
    (insurer canadianResident carriesOnLifeInsurance : Prop)
    : Prop :=
  c.sectionApplies "823" ∧
    (insurer ∧ (¬ canadianResident ∨ carriesOnLifeInsurance))

/-- Section 824. Models entry to the resident life insurer branch. -/
def residentLifeInsurerCrossBorderBranch (c : Context)
    (residentCanadianLifeInsurer insuranceInCanadaAndElsewhere : Prop)
    : Prop :=
  c.sectionApplies "824" ∧
    (residentCanadianLifeInsurer ∧ insuranceInCanadaAndElsewhere)

/-- Section 825. Models scope of Canadian insurance income additions. -/
def crossBorderInsuranceIncomeScope (c : Context)
    (insurer carriesInsuranceInCanadaAndElsewhere : Prop)
    : Prop :=
  c.sectionApplies "825" ∧
    (insurer ∧ carriesInsuranceInCanadaAndElsewhere)

/-- Section 825.0.1. Models scope of the override of listed financial institution debt rules. -/
def crossBorderInsuranceDebtOverrideScope (c : Context)
    (insurer carriesInsuranceInCanadaAndElsewhere : Prop)
    : Prop :=
  c.sectionApplies "825.0.1" ∧
    (insurer ∧ carriesInsuranceInCanadaAndElsewhere)

/-- Section 832. Models the route for qualifying credited amounts. -/
def nonlifeInsuranceCreditDeductionGate (c : Context)
    (nonlifeInsuranceBusiness amountCredited qualifyingCredit : Prop)
    : Prop :=
  c.sectionApplies "832" ∧
    (nonlifeInsuranceBusiness ∧ amountCredited ∧ qualifyingCredit)

/-- Section 832.0.1. Models annual timing of historical income inclusion. -/
def historicalInsurerTransitionInclusionDateGate (c : Context)
    (firstYearCommencesAfterJune171987 endsAfterDecember311987 : Prop)
    : Prop :=
  c.sectionApplies "832.0.1" ∧
    (firstYearCommencesAfterJune171987 ∧ endsAfterDecember311987)

/-- Section 832.1. Models the disposition deeming threshold subject to statutory displacement. -/
def insurerPropertyChangeDispositionScope (c : Context)
    (eligibleLifeOrNonresidentInsurer qualifyingPropertyChange section83211Exception : Prop)
    : Prop :=
  c.sectionApplies "832.1" ∧
    (eligibleLifeOrNonresidentInsurer ∧ qualifyingPropertyChange ∧ ¬ section83211Exception)

/-- Section 832.1.1. Models preventing the section 832.1 duplicate deeming. -/
def priorDeemedDispositionAvoidsDuplicate (c : Context)
    (deemedDisposedUnder8512215InPrecedingYear : Prop)
    : Prop :=
  c.sectionApplies "832.1.1" ∧
    (deemedDisposedUnder8512215InPrecedingYear)

/-- Section 832.2. Models the eligibility gate for the special loss rule. -/
def insurerNonSpecifiedLossRuleGate (c : Context)
    (hasLossOn8321Disposition specifiedProperty : Prop)
    : Prop :=
  c.sectionApplies "832.2" ∧
    (hasLossOn8321Disposition ∧ ¬ specifiedProperty)

/-- Section 832.3. Models entry to the transfer rules. -/
def nonresidentInsuranceTransferBranch (c : Context)
    (nonresidentTransferor qualifyingInsuranceTransfer remainingConditions : Prop)
    : Prop :=
  c.sectionApplies "832.3" ∧
    (nonresidentTransferor ∧ qualifyingInsuranceTransfer ∧ remainingConditions)

/-- Section 832.4. Models the scope of special capital cost treatment. -/
def insuranceTransferDepreciationScope (c : Context)
    (section8323Applies listedDepreciationPurpose : Prop)
    : Prop :=
  c.sectionApplies "832.4" ∧
    (section8323Applies ∧ listedDepreciationPurpose)

/-- Section 832.5. Models the paragraph 504(2)(d) routing for the covered transfer. -/
def insurerTransfer504Scope (c : Context)
    (afterDecember151987 listedRolloverSectionsApply section8323Applies : Prop)
    : Prop :=
  c.sectionApplies "832.5" ∧
    (afterDecember151987 ∧ listedRolloverSectionsApply ∧ section8323Applies)

/-- Section 832.6. Models the start-of-business temporal trigger. -/
def nonresidentInsuranceCanadianEntryScope (c : Context)
    (nonresidentInsurer insuranceInCanadaNow notImmediatelyBefore : Prop)
    : Prop :=
  c.sectionApplies "832.6" ∧
    (nonresidentInsurer ∧ insuranceInCanadaNow ∧ notImmediatelyBefore)

/-- Section 832.7. Models the disposal threshold. -/
def insurerBusinessDispositionScope (c : Context)
    (insurer soldAllOrSubstantiallyAll qualifyingInsuranceBusiness : Prop)
    : Prop :=
  c.sectionApplies "832.7" ∧
    (insurer ∧ soldAllOrSubstantiallyAll ∧ qualifyingInsuranceBusiness)

/-- Section 832.8. Models the beneficial-ownership recovery gate. -/
def insurerReacquiresFollowingNonpayment (c : Context)
    (acquiresOrReacquiresBeneficialOwnership dueToQualifyingNonpayment : Prop)
    : Prop :=
  c.sectionApplies "832.8" ∧
    (acquiresOrReacquiresBeneficialOwnership ∧ dueToQualifyingNonpayment)

/-- Section 832.9. Models routing to specified nonresident-transfer rules by analogy. -/
def residentInsurerAnalogousTransferScope (c : Context)
    (canadianResidentInsurer qualifyingTransferUnderParagraphB remainingConditions : Prop)
    : Prop :=
  c.sectionApplies "832.9" ∧
    (canadianResidentInsurer ∧ qualifyingTransferUnderParagraphB ∧ remainingConditions)

/-- Section 832.10. Models the payment trigger on mutualization. -/
def mutualizationShareAcquisitionScope (c : Context)
    (canadianInsuranceCorporation paysForOwnAcquiredShares qualifyingMutualization : Prop)
    : Prop :=
  c.sectionApplies "832.10" ∧
    (canadianInsuranceCorporation ∧ paysForOwnAcquiredShares ∧ qualifyingMutualization)

/-- Section 832.11. Models the conversion-benefit connection. -/
def conversionBenefitInterestLink (c : Context)
    (benefitConnectedToDemutualization arisesFromRequiredPriorInterest : Prop)
    : Prop :=
  c.sectionApplies "832.11" ∧
    (benefitConnectedToDemutualization ∧ arisesFromRequiredPriorInterest)

/-- Section 832.12. Models scope of the default benefit characterization rule. -/
def demutualizationBenefitProvisionGate (c : Context)
    (corporationProvidesDemutualizationBenefit listedPurpose exceptionsCleared : Prop)
    : Prop :=
  c.sectionApplies "832.12" ∧
    (corporationProvidesDemutualizationBenefit ∧ listedPurpose ∧ exceptionsCleared)

/-- Section 832.13. Models the policy-enhancement route. -/
def policyEnhancementRoute (c : Context)
    (insurancePolicyBenefitsEnhanced excludedAmendment : Prop)
    : Prop :=
  c.sectionApplies "832.13" ∧
    (insurancePolicyBenefitsEnhanced ∧ ¬ excludedAmendment)

/-- Section 832.14. Models scope of the disposition rule. -/
def demutualizationDispositionScope (c : Context)
    (insuranceCorporationDemutualizes coveredDisposition : Prop)
    : Prop :=
  c.sectionApplies "832.14" ∧
    (insuranceCorporationDemutualizes ∧ coveredDisposition)

/-- Section 832.15. Models the announcement trigger for listed purposes. -/
def demutualizationPublicAnnouncementGate (c : Context)
    (insurerPubliclyAnnouncesIntent listedPurpose : Prop)
    : Prop :=
  c.sectionApplies "832.15" ∧
    (insurerPubliclyAnnouncesIntent ∧ listedPurpose)

/-- Section 832.16. Models routing to special treatment for taxable conversion dividends. -/
def taxableConversionPolicyDividendScope (c : Context)
    (policyDividendIsTaxableConversionBenefit coveredPurpose : Prop)
    : Prop :=
  c.sectionApplies "832.16" ∧
    (policyDividendIsTaxableConversionBenefit ∧ coveredPurpose)

/-- Section 832.17. Models the counterfactual gate. -/
def counterfactualConversionBenefitScope (c : Context)
    (wouldReceiveUnderSpecifiedCounterfactual otherConditions : Prop)
    : Prop :=
  c.sectionApplies "832.17" ∧
    (wouldReceiveUnderSpecifiedCounterfactual ∧ otherConditions)

/-- Section 832.18. Models the qualifying stakeholder receipt gate. -/
def taxableNonSpecifiedConversionBenefit (c : Context)
    (demutualization stakeholderReceivedTaxableBenefit specifiedInsuranceBenefit : Prop)
    : Prop :=
  c.sectionApplies "832.18" ∧
    (demutualization ∧ stakeholderReceivedTaxableBenefit ∧ ¬ specifiedInsuranceBenefit)

/-- Section 832.19. Models displacement of sections 111 and 112. -/
def conversionBenefitExcludes111112 (c : Context)
    (conversionBenefit : Prop)
    : Prop :=
  c.sectionApplies "832.19" ∧
    (conversionBenefit)

/-- Section 832.20. Models scope of special registered-plan treatment. -/
def registeredPlanConversionTreatmentScope (c : Context)
    (listedRegisteredPlanPurpose exceptionUnder83221 paragraph83217cPurpose : Prop)
    : Prop :=
  c.sectionApplies "832.20" ∧
    (listedRegisteredPlanPurpose ∧ ¬ exceptionUnder83221 ∧ ¬ paragraph83217cPurpose)

/-- Section 832.21. Models the listed trust-plan trigger. -/
def registeredTrustPolicyConversionBenefitGate (c : Context)
    (conversionBenefitFromLifePolicy trustHoldsPolicy governedByListedPlan : Prop)
    : Prop :=
  c.sectionApplies "832.21" ∧
    (conversionBenefitFromLifePolicy ∧ trustHoldsPolicy ∧ governedByListedPlan)

/-- Section 832.22. Models the group policy route. -/
def groupPolicyStakeholderBenefitGate (c : Context)
    (stakeholderConversionBenefit basedOnGroupPolicyInterest furtherConditions : Prop)
    : Prop :=
  c.sectionApplies "832.22" ∧
    (stakeholderConversionBenefit ∧ basedOnGroupPolicyInterest ∧ furtherConditions)

/-- Section 832.23. Models the conversion benefit interest gate. -/
def relevantConversionBenefitGate (c : Context)
    (receivedRelevantConversionBenefit qualifyingInterest otherConditions : Prop)
    : Prop :=
  c.sectionApplies "832.23" ∧
    (receivedRelevantConversionBenefit ∧ qualifyingInterest ∧ otherConditions)

/-- Section 832.24. Models the nontaxable benefit route. -/
def nontaxablePolicyBenefitGate (c : Context)
    (policyInterest stakeholderReceivesConversionBenefit taxableConversionBenefit otherConditions : Prop)
    : Prop :=
  c.sectionApplies "832.24" ∧
    (policyInterest ∧ stakeholderReceivesConversionBenefit ∧ ¬ taxableConversionBenefit ∧ otherConditions)

/-- Section 832.25. Models applicability of the cross-reference rule. -/
def demutualizationCrossReferenceScope (c : Context)
    (listedStatutoryPurpose coveredRelationship : Prop)
    : Prop :=
  c.sectionApplies "832.25" ∧
    (listedStatutoryPurpose ∧ coveredRelationship)

/-- Section 832.26. Models the policyholder distribution trigger. -/
def mutualHoldingDistributionTrigger (c : Context)
    (mutualHoldingCorporation distributesPropertyToInsurerPolicyholder : Prop)
    : Prop :=
  c.sectionApplies "832.26" ∧
    (mutualHoldingCorporation ∧ distributesPropertyToInsurerPolicyholder)

/-- Section 833. Models public-corporation deeming. -/
def canadianLifeInsurerDeemedPublic (c : Context)
    (lifeInsuranceCorporation residentInCanada : Prop)
    : Prop :=
  c.sectionApplies "833" ∧
    (lifeInsuranceCorporation ∧ residentInCanada)

/-- Section 833.1. Models the holding corporation gate. -/
def canadianHoldingCorporationDemutualizationGate (c : Context)
    (residentCanada definedHoldingCorporation qualifyingDemutualizationAcquisition : Prop)
    : Prop :=
  c.sectionApplies "833.1" ∧
    (residentCanada ∧ definedHoldingCorporation ∧ qualifyingDemutualizationAcquisition)

/-- Section 833.2. Models designated exchange listing deeming. -/
def listedShareDeemingScope (c : Context)
    (section1095PurposeRefersTo1094c qualifyingCorporation noListedShares noLaterThanSixMonthsAfterDemutualization : Prop)
    : Prop :=
  c.sectionApplies "833.2" ∧
    (section1095PurposeRefersTo1094c ∧ qualifyingCorporation ∧ noListedShares ∧ noLaterThanSixMonthsAfterDemutualization)

/-- Section 835. Models scope of the segregated fund definition. -/
def segregatedFundDefinitionGate (c : Context)
    (specifiedGroupOfAssets listedPurpose : Prop)
    : Prop :=
  c.sectionApplies "835" ∧
    (specifiedGroupOfAssets ∧ listedPurpose)

/-- Section 835.1. Models scope of the contract liability calculation rule. -/
def ifrsInsuranceLiabilityCalculationScope (c : Context)
    (determinesListedMarginOrLiability qualifyingContractGroup : Prop)
    : Prop :=
  c.sectionApplies "835.1" ∧
    (determinesListedMarginOrLiability ∧ qualifyingContractGroup)

/-- Section 835.2. Models the default adoption gate for IFRS usage. -/
def ifrsDefinitionAdoptionGate (c : Context)
    (adoptedAccountingStandards noAlternativeDefinition : Prop)
    : Prop :=
  c.sectionApplies "835.2" ∧
    (adoptedAccountingStandards ∧ noAlternativeDefinition)

/-- Section 835.3. Models the designated scope of the reference rule. -/
def regulatoryInsuranceReferenceScope (c : Context)
    (listedChapterOrRegulationPurpose : Prop)
    : Prop :=
  c.sectionApplies "835.3" ∧
    (listedChapterOrRegulationPurpose)

/-- Section 836. Models the nonidentity deeming exclusively for section 259. -/
def lifeInsurerPropertiesDeemedNonidentical (c : Context)
    (section259Purpose lifeInsurer otherwiseIdentical : Prop)
    : Prop :=
  c.sectionApplies "836" ∧
    (section259Purpose ∧ lifeInsurer ∧ otherwiseIdentical)

/-- Section 837. Models the historical special basis trigger. -/
def legacyLifeInsurerDepreciableCapitalCostGate (c : Context)
    (capitalGainCalculation lifeInsurer acquiredDepreciableBefore1969 : Prop)
    : Prop :=
  c.sectionApplies "837" ∧
    (capitalGainCalculation ∧ lifeInsurer ∧ acquiredDepreciableBefore1969)

/-- Section 838. Models the historic cross-border scope. -/
def historicalCrossBorderLifeInsurerScope (c : Context)
    (yearEndsAfter1968Before1978 lifeInsuranceInCanada insuranceBusinessAbroad : Prop)
    : Prop :=
  c.sectionApplies "838" ∧
    (yearEndsAfter1968Before1978 ∧ lifeInsuranceInCanada ∧ insuranceBusinessAbroad)

/-- Section 838.1. Models the resident life insurer’s designated foreign business branch. -/
def designatedForeignInsuranceBusinessScope (c : Context)
    (lifeInsurerResidentInCanada designatedForeignBusinessInYear : Prop)
    : Prop :=
  c.sectionApplies "838.1" ∧
    (lifeInsurerResidentInCanada ∧ designatedForeignBusinessInYear)

/-- Section 838.2. Models the geographic and insurer scope of the risk deeming. -/
def foreignInsuredRiskDeemingGate (c : Context)
    (listedChapterPurpose canadianResidentLifeInsurer risksInsuredAbroad remainingCriteria : Prop)
    : Prop :=
  c.sectionApplies "838.2" ∧
    (listedChapterPurpose ∧ canadianResidentLifeInsurer ∧ risksInsuredAbroad ∧ remainingCriteria)

/-- Section 838.3. Models the arrangement trigger. -/
def foreignRiskAgreementTreatmentGate (c : Context)
    (canadianResidentLifeInsurer coveredRiskArrangement conditionsMet : Prop)
    : Prop :=
  c.sectionApplies "838.3" ∧
    (canadianResidentLifeInsurer ∧ coveredRiskArrangement ∧ conditionsMet)

/-- Section 838.4. Models scope of the income or loss inclusion. -/
def canadianLifeInsuranceIncomeAdjustmentScope (c : Context)
    (residentLifeInsurerInYear computingCanadianInsuranceProfitOrLoss : Prop)
    : Prop :=
  c.sectionApplies "838.4" ∧
    (residentLifeInsurerInYear ∧ computingCanadianInsuranceProfitOrLoss)

/-- Section 838.5. Models scope of the specified Canadian risk deeming. -/
def canadianRiskDeemingScope (c : Context)
    (listedChapterPurpose statutoryRiskTest : Prop)
    : Prop :=
  c.sectionApplies "838.5" ∧
    (listedChapterPurpose ∧ statutoryRiskTest)

/-- Section 839. Models statutory deduction scope. -/
def canadianLifeInsuranceDivisionDeductionGate (c : Context)
    (canadianLifeInsuranceIncome deductibleUnderDivision : Prop)
    : Prop :=
  c.sectionApplies "839" ∧
    (canadianLifeInsuranceIncome ∧ deductibleUnderDivision)

/-- Section 840. Models the policy reserve route. -/
def lifePolicyReserveDeductionScope (c : Context)
    (lifeInsurer claimsReserveForQualifyingGroups statutoryLimitVerified : Prop)
    : Prop :=
  c.sectionApplies "840" ∧
    (lifeInsurer ∧ claimsReserveForQualifyingGroups ∧ statutoryLimitVerified)

/-- Section 841. Models segregated fund exclusion from one deduction branch. -/
def policyDividendDeductionScope (c : Context)
    (lifeInsurer policyDividendWithinEligibleAmount notPaidFromSegregatedFund : Prop)
    : Prop :=
  c.sectionApplies "841" ∧
    (lifeInsurer ∧ policyDividendWithinEligibleAmount ∧ notPaidFromSegregatedFund)

/-- Section 842. Models the section 140 prohibition. -/
def section140InsurerDeductionDenied (c : Context)
    (insurer canadianInsuranceIncome deductionUnder140 : Prop)
    : Prop :=
  c.sectionApplies "842" ∧
    (insurer ∧ canadianInsuranceIncome ∧ deductionUnder140)

/-- Section 842.1. Models access to the enumerated deductions. -/
def insurerBadDebtDeductionRoute (c : Context)
    (purposeOf842b canadianInsuranceIncome deductionUnder160Or163 otherConditions : Prop)
    : Prop :=
  c.sectionApplies "842.1" ∧
    (purposeOf842b ∧ canadianInsuranceIncome ∧ deductionUnder160Or163 ∧ otherConditions)

/-- Section 843. Models bar on deducting attributable foreign tax under section 146.1. -/
def foreignInsuranceTaxDeductionDenied (c : Context)
    (residentCanadianLifeInsurer attributableForeignInsuranceTax deductionUnder1461 : Prop)
    : Prop :=
  c.sectionApplies "843" ∧
    (residentCanadianLifeInsurer ∧ attributableForeignInsuranceTax ∧ deductionUnder1461)

/-- Section 844. Models inclusion of covered amounts. -/
def canadianLifeInsurerInclusionsScope (c : Context)
    (insurer canadianLifeInsuranceYearIncome coveredAmount : Prop)
    : Prop :=
  c.sectionApplies "844" ∧
    (insurer ∧ canadianLifeInsuranceYearIncome ∧ coveredAmount)

/-- Section 844.0.1. Models group benefit inclusion for specified sections. -/
def groupBenefitsIncludedAsLifePolicy (c : Context)
    (purpose840841Or844 groupLifeBenefitOrGroupAnnuityBenefit : Prop)
    : Prop :=
  c.sectionApplies "844.0.1" ∧
    (purpose840841Or844 ∧ groupLifeBenefitOrGroupAnnuityBenefit)

/-- Section 844.3. Models the land or right holding threshold. -/
def lifeInsurerLandHoldingScope (c : Context)
    (lifeInsurer coveredLandInterestHeldForPeriod : Prop)
    : Prop :=
  c.sectionApplies "844.3" ∧
    (lifeInsurer ∧ coveredLandInterestHeldForPeriod)

/-- Section 844.4. Models transfer or loan scope including indirect transfers. -/
def indirectPropertyTransferScope (c : Context)
    (lifeInsurer transferredOrLentProperty qualifyingTransferee remainingConditions : Prop)
    : Prop :=
  c.sectionApplies "844.4" ∧
    (lifeInsurer ∧ transferredOrLentProperty ∧ qualifyingTransferee ∧ remainingConditions)

/-- Section 844.5. Models the earlier of actual completion and qualifying use. -/
def buildingCompletionDate (c : Context)
    (forSection8443 : Prop)
    (completion actualCompletion substantialUse : Nat)
    : Prop :=
  c.sectionApplies "844.5" ∧
    (forSection8443 ∧ completion = min actualCompletion substantialUse)

/-- Section 844.6. Models positive reserve transition inclusion. -/
def positiveReserveTransitionInclusion (c : Context)
    (insuranceBusinessInTransitionYear : Prop)
    (transitionAmount included : Int)
    : Prop :=
  c.sectionApplies "844.6" ∧
    (insuranceBusinessInTransitionYear ∧ 0 < transitionAmount ∧ included = transitionAmount)

/-- Section 844.7. Models deduction of the positive equivalent of a negative transition amount. -/
def negativeReserveTransitionDeduction (c : Context)
    (insuranceBusinessInTransitionYear : Prop)
    (transitionAmount deducted : Int)
    : Prop :=
  c.sectionApplies "844.7" ∧
    (insuranceBusinessInTransitionYear ∧ transitionAmount < 0 ∧ deducted = -transitionAmount)

/-- Section 844.8. Models the offset deduction trigger. -/
def priorPositiveTransitionDeductionTrigger (c : Context)
    (priorInclusionUnder8446 coveredBusinessAndYear : Prop)
    : Prop :=
  c.sectionApplies "844.8" ∧
    (priorInclusionUnder8446 ∧ coveredBusinessAndYear)

/-- Section 844.9. Models the offset inclusion trigger. -/
def priorNegativeTransitionInclusionTrigger (c : Context)
    (priorDeductionUnder8447 coveredBusinessAndYear : Prop)
    : Prop :=
  c.sectionApplies "844.9" ∧
    (priorDeductionUnder8447 ∧ coveredBusinessAndYear)

/-- Section 844.9.1. Models applicability of IFRS-specific modifications. -/
def ifrsTransitionAdjustmentScope (c : Context)
    (applicationOf8448Or8449 ifrsTaxYear : Prop)
    : Prop :=
  c.sectionApplies "844.9.1" ∧
    (applicationOf8448Or8449 ∧ ifrsTaxYear)

/-- Section 844.10. Models the parent continuity gate. -/
def insurerWindingUpContinuityGate (c : Context)
    (section556WindingUp immediatelyContinuedQualifyingBusiness : Prop)
    : Prop :=
  c.sectionApplies "844.10" ∧
    (section556WindingUp ∧ immediatelyContinuedQualifyingBusiness)

/-- Section 844.11. Models section 844.12 routing. -/
def insuranceTransferRoutes84412 (c : Context)
    (insurerTransferredToCorporation qualifyingTransferConditions : Prop)
    : Prop :=
  c.sectionApplies "844.11" ∧
    (insurerTransferredToCorporation ∧ qualifyingTransferConditions)

/-- Section 844.12. Models scope of transferee identity continuity. -/
def insuranceTransferDeemedContinuation (c : Context)
    (section84411Applies listedContinuityPurpose : Prop)
    : Prop :=
  c.sectionApplies "844.12" ∧
    (section84411Applies ∧ listedContinuityPurpose)

/-- Section 844.13. Models the cessation gate and amalgamation exception. -/
def insuranceBusinessCessationScope (c : Context)
    (ceasedAllOrSubstantiallyAll statutoryAmalgamation additionalConditions : Prop)
    : Prop :=
  c.sectionApplies "844.13" ∧
    (ceasedAllOrSubstantiallyAll ∧ ¬ statutoryAmalgamation ∧ additionalConditions)

/-- Section 844.14. Models closure scope outside listed wind-up and amalgamation. -/
def insuranceCorporateExtinctionScope (c : Context)
    (formerlyCarriedInsurance ceasedToExist coveredWindupOrAmalgamation : Prop)
    : Prop :=
  c.sectionApplies "844.14" ∧
    (formerlyCarriedInsurance ∧ ceasedToExist ∧ ¬ coveredWindupOrAmalgamation)

/-- Section 845. Models the prohibition for the listed deductions. -/
def lifeInsurerLossDeductionRestriction (c : Context)
    (lifeInsurer deductionUnder738To745 : Prop)
    : Prop :=
  c.sectionApplies "845" ∧
    (lifeInsurer ∧ deductionUnder738To745)

/-- Section 851.1. Models applicability of segregated fund trust rules. -/
def segregatedFundReserveScope (c : Context)
    (lifePolicyReservesVaryWithCoveredFund outsideExceptions : Prop)
    : Prop :=
  c.sectionApplies "851.1" ∧
    (lifePolicyReservesVaryWithCoveredFund ∧ outsideExceptions)

/-- Section 851.2. Models the later date for deemed creation. -/
def segregatedFundTrustCreationDay (c : Context)
    (insurerHasSegregatedFund : Prop)
    (creation fundCreated year1978Begins : Nat)
    : Prop :=
  c.sectionApplies "851.2" ∧
    (insurerHasSegregatedFund ∧ creation = max fundCreated year1978Begins)

/-- Section 851.3. Models scope of taxable-income payability deeming. -/
def segregatedFundIncomeDeemedPayableScope (c : Context)
    (segregatedFundTrust listedPurpose : Prop)
    : Prop :=
  c.sectionApplies "851.3" ∧
    (segregatedFundTrust ∧ listedPurpose)

/-- Section 851.3.1. Models the temporal gate on loss use. -/
def segregatedFundNoncapitalLossScope (c : Context)
    (segregatedFundTrust taxYearStartsAfter2017 qualifyingTrustLoss : Prop)
    : Prop :=
  c.sectionApplies "851.3.1" ∧
    (segregatedFundTrust ∧ taxYearStartsAfter2017 ∧ qualifyingTrustLoss)

/-- Section 851.4. Models inclusion of policy terms in trust terms. -/
def segregatedPolicyTermsReadIntoTrust (c : Context)
    (sections646To681Purpose segregatedFundPolicy : Prop)
    : Prop :=
  c.sectionApplies "851.4" ∧
    (sections646To681Purpose ∧ segregatedFundPolicy)

/-- Section 851.5. Models the gate on insurer-beneficiary deeming. -/
def insurerSegregatedFundBeneficiaryGate (c : Context)
    (trustPropertyUsedOrHeldInCanadianLifeBusiness : Prop)
    : Prop :=
  c.sectionApplies "851.5" ∧
    (trustPropertyUsedOrHeldInCanadianLifeBusiness)

/-- Section 851.6. Models the scope of the special rule for unfunded property. -/
def unfundedSegregatedPropertyScope (c : Context)
    (segregatedFundTrustProperty notFundedFromRelatedPolicyPremiums : Prop)
    : Prop :=
  c.sectionApplies "851.6" ∧
    (segregatedFundTrustProperty ∧ notFundedFromRelatedPolicyPremiums)

/-- Section 851.7. Models the variable benefit segment. -/
def segregatedBenefitsVariablePortionGate (c : Context)
    (benefitsPayable varyWithFundPropertyFairValueAtPayment : Prop)
    : Prop :=
  c.sectionApplies "851.7" ∧
    (benefitsPayable ∧ varyWithFundPropertyFairValueAtPayment)

/-- Section 851.8. Models transfer-to-fund scope. -/
def segregatedTransferReserveIncreaseGate (c : Context)
    (insurerTransfersToFund fairValueTransferIncreasesRelevantReserve otherConditions : Prop)
    : Prop :=
  c.sectionApplies "851.8" ∧
    (insurerTransfersToFund ∧ fairValueTransferIncreasesRelevantReserve ∧ otherConditions)

/-- Section 851.9. Models transfer-from-fund scope. -/
def segregatedTransferReserveDecreaseGate (c : Context)
    (insurerTransfersFromFund fairValueTransferDecreasesRelevantReserve otherConditions : Prop)
    : Prop :=
  c.sectionApplies "851.9" ∧
    (insurerTransfersFromFund ∧ fairValueTransferDecreasesRelevantReserve ∧ otherConditions)

/-- Section 851.10. Models the historical property disposition trigger. -/
def segregatedFundLegacyOwnershipGate (c : Context)
    (insurerHoldsPropertyAtTaxYear1977End connectedToSegregatedFund : Prop)
    : Prop :=
  c.sectionApplies "851.10" ∧
    (insurerHoldsPropertyAtTaxYear1977End ∧ connectedToSegregatedFund)

/-- Section 851.11. Models funded-property scope. -/
def priorPremiumFundedTrustPropertyScope (c : Context)
    (segregatedFundTrustProperty fundedByEarlierRelatedPremiumPortion : Prop)
    : Prop :=
  c.sectionApplies "851.11" ∧
    (segregatedFundTrustProperty ∧ fundedByEarlierRelatedPremiumPortion)

/-- Section 851.12. Models scope of the premium adjustment. -/
def segregatedPolicyCostBaseScope (c : Context)
    (holderPolicyInterest relatedFund computingAdjustedCostBase : Prop)
    : Prop :=
  c.sectionApplies "851.12" ∧
    (holderPolicyInterest ∧ relatedFund ∧ computingAdjustedCostBase)

/-- Section 851.13. Models the receipt or entitlement trigger under a variable policy. -/
def variablePolicyProceedsReceiptGate (c : Context)
    (caseUnder8517 holderReceivesOrCanClaimConformingPayment : Prop)
    : Prop :=
  c.sectionApplies "851.13" ∧
    (caseUnder8517 ∧ holderReceivesOrCanClaimConformingPayment)

/-- Section 851.14. Models the disposition trigger. -/
def segregatedInterestDispositionTrigger (c : Context)
    (policyholder disposesOfAllOrPartOfRelatedInterest : Prop)
    : Prop :=
  c.sectionApplies "851.14" ∧
    (policyholder ∧ disposesOfAllOrPartOfRelatedInterest)

/-- Section 851.15. Models the exact proportional excess for representable amounts. -/
def segregatedInterestDispositionFeeRatio (c : Context)
    (for85114 : Prop)
    (amount acquisitionFee aggregate fractionNumerator fractionDenominator : Nat)
    : Prop :=
  c.sectionApplies "851.15" ∧
    (for85114 ∧ 0 < fractionDenominator ∧ amount * fractionDenominator = (acquisitionFee - aggregate) * fractionNumerator)

/-- Section 851.16. Models holder attribution of eligible gains or losses. -/
def segregatedTrustGainLossAttributionGate (c : Context)
    (trustDisposesOfProperty holderOfRelatedPolicy allocationQualifies : Prop)
    : Prop :=
  c.sectionApplies "851.16" ∧
    (trustDisposesOfProperty ∧ holderOfRelatedPolicy ∧ allocationQualifies)

/-- Section 851.17. Models fee net of verified historical interest amounts. -/
def segregatedPolicyAcquisitionFee (c : Context)
    (forChapter : Prop)
    (fee section85118Aggregate pre1978DisposedInterestPortions : Nat)
    : Prop :=
  c.sectionApplies "851.17" ∧
    (forChapter ∧ fee = section85118Aggregate - pre1978DisposedInterestPortions)

/-- Section 851.18. Models one applicable premium-portion route. -/
def nonRiskPremiumAcquisitionFeeComponent (c : Context)
    (relatedPolicyPremium portionNotReasonablyInListedRiskCategory : Prop)
    : Prop :=
  c.sectionApplies "851.18" ∧
    (relatedPolicyPremium ∧ portionNotReasonablyInListedRiskCategory)

/-- Section 851.19. Models exclusion of prescribed provisions for holders under specified plans. -/
def registeredPolicyHolderExclusion (c : Context)
    (holderIssuedOrEffectedUnderListedPlan listedExcludedProvision : Prop)
    : Prop :=
  c.sectionApplies "851.19" ∧
    (holderIssuedOrEffectedUnderListedPlan ∧ listedExcludedProvision)

/-- Section 851.20. Models the withdrawal and trustee election route. -/
def segregatedWithdrawalElectionScope (c : Context)
    (holderWithdrawsAllOrPart trusteeMakesQualifiedElection : Prop)
    : Prop :=
  c.sectionApplies "851.20" ∧
    (holderWithdrawsAllOrPart ∧ trusteeMakesQualifiedElection)

/-- Section 851.21. Models the duty to allocate to covered recipients. -/
def electedSegregatedFundAllocationDuty (c : Context)
    (trusteeElectedUnder85120 qualifyingRecipient : Prop)
    : Prop :=
  c.sectionApplies "851.21" ∧
    (trusteeElectedUnder85120 ∧ qualifyingRecipient)

/-- Section 851.22. Models the asset scope of the adjusted cost base deeming. -/
def segregatedTrustAdjustedCostBaseScope (c : Context)
    (capitalPropertyOfSegregatedFundTrust : Prop)
    : Prop :=
  c.sectionApplies "851.22" ∧
    (capitalPropertyOfSegregatedFundTrust)

/-- Section 851.22.0.1. Models the all-property threshold. -/
def segregatedQualifyingTransferPropertyGate (c : Context)
    (transferredAllPreviouslyHeldProperty qualifyingFunds otherConditions : Prop)
    : Prop :=
  c.sectionApplies "851.22.0.1" ∧
    (transferredAllPreviouslyHeldProperty ∧ qualifyingFunds ∧ otherConditions)

/-- Section 851.22.0.2. Models the transfer-time deemed end of both funds’ relevant taxation years. -/
def qualifyingTransferFundsYearEnd (c : Context)
    (qualifyingTransfer lastYearsBeganBeforeTransfer : Prop)
    : Prop :=
  c.sectionApplies "851.22.0.2" ∧
    (qualifyingTransfer ∧ lastYearsBeganBeforeTransfer)

/-- Section 851.22.0.3. Models transferor-side property deeming scope. -/
def transferorPropertyDeemingTrigger (c : Context)
    (qualifyingTransfer propertyHeldByTransferorImmediatelyBefore : Prop)
    : Prop :=
  c.sectionApplies "851.22.0.3" ∧
    (qualifyingTransfer ∧ propertyHeldByTransferorImmediatelyBefore)

/-- Section 851.22.0.4. Models transferee-side property deeming scope. -/
def transfereePropertyDeemingTrigger (c : Context)
    (qualifyingTransfer propertyHeldByTransfereeImmediatelyBefore : Prop)
    : Prop :=
  c.sectionApplies "851.22.0.4" ∧
    (qualifyingTransfer ∧ propertyHeldByTransfereeImmediatelyBefore)

/-- Section 851.22.0.5. Models displacement of section 851.16 for the eligible extent of transfer losses. -/
def fundCapitalLossAttributionDisplaced (c : Context)
    (coveredTransferDisposition capitalLoss extentQualifies : Prop)
    : Prop :=
  c.sectionApplies "851.22.0.5" ∧
    (coveredTransferDisposition ∧ capitalLoss ∧ extentQualifies)

/-- Section 851.22.1. Models the immediately previous taxation year using year ordinals. -/
def financialInstitutionBaseYear (c : Context)
    (forTitle : Prop)
    (baseYear transitionYear : Nat)
    : Prop :=
  c.sectionApplies "851.22.1" ∧
    (forTitle ∧ baseYear + 1 = transitionYear)

/-- Section 851.22.2. Models purposes of the significant-interest test. -/
def significantInterestDefinitionScope (c : Context)
    (excludedPropertyOrSpecifiedDebtDefinitionPurpose section85122236Purpose legalThresholdMet : Prop)
    : Prop :=
  c.sectionApplies "851.22.2" ∧
    ((excludedPropertyOrSpecifiedDebtDefinitionPurpose ∨ section85122236Purpose) ∧ legalThresholdMet)

/-- Section 851.22.4. Models applicability of debt holding income computation. -/
def financialInstitutionDebtHoldingScope (c : Context)
    (financialInstitutionInYear holdsSpecifiedDebtDuringYear sections851225ConditionsCleared : Prop)
    : Prop :=
  c.sectionApplies "851.22.4" ∧
    (financialInstitutionInYear ∧ holdsSpecifiedDebtDuringYear ∧ sections851225ConditionsCleared)

/-- Section 851.22.4.1. Models scope of the debt interaction rule. -/
def financialInstitutionDebtRulesInteractionScope (c : Context)
    (financialInstitutionInYear holdsSpecifiedDebtDuringYear section851225Exception : Prop)
    : Prop :=
  c.sectionApplies "851.22.4.1" ∧
    (financialInstitutionInYear ∧ holdsSpecifiedDebtDuringYear ∧ ¬ section851225Exception)

/-- Section 851.22.5. Models two exclusion routes from the division. -/
def markToMarketDebtExcluded (c : Context)
    (specifiedDebt markToMarketForYear indexedDebt : Prop)
    : Prop :=
  c.sectionApplies "851.22.5" ∧
    (specifiedDebt ∧ (markToMarketForYear ∨ indexedDebt))

/-- Section 851.22.5.1. Models the impairment-period gate to the section 851.22.4 exception. -/
def impairedDebtComputationException (c : Context)
    (specifiedDebt impairedThroughoutRelevantPart otherConditions : Prop)
    : Prop :=
  c.sectionApplies "851.22.5.1" ∧
    (specifiedDebt ∧ impairedThroughoutRelevantPart ∧ otherConditions)

/-- Section 851.22.6. Models division scope on qualifying disposals. -/
def specifiedDebtDispositionScope (c : Context)
    (financialInstitution disposesSpecifiedDebt markToMarketForDispositionYear otherConditions : Prop)
    : Prop :=
  c.sectionApplies "851.22.6" ∧
    (financialInstitution ∧ disposesSpecifiedDebt ∧ ¬ markToMarketForDispositionYear ∧ otherConditions)

/-- Section 851.22.7. Models the excess of verified statutory additions over deductions. -/
def specifiedDebtTaxBasis (c : Context)
    (specifiedDebt : Prop)
    (basis additions requiredDeductions : Nat)
    : Prop :=
  c.sectionApplies "851.22.7" ∧
    (specifiedDebt ∧ basis = additions - requiredDeductions)

/-- Section 851.22.8. Models aggregation for the required tax basis deductions. -/
def specifiedDebtBasisDeductionAggregate (c : Context)
    (specifiedDebt : Prop)
    (deducted verifiedAggregate : Nat)
    : Prop :=
  c.sectionApplies "851.22.8" ∧
    (specifiedDebt ∧ deducted = verifiedAggregate)

/-- Section 851.22.9. Models signed gain or loss calculation. -/
def specifiedDebtDispositionSignedResult (c : Context)
    (specifiedDebtDisposed : Prop)
    (signedResult proceeds basis transition : Int)
    : Prop :=
  c.sectionApplies "851.22.9" ∧
    (specifiedDebtDisposed ∧ signedResult = proceeds - (basis + transition))

/-- Section 851.22.10. Models the general override gate for qualifying dispositions. -/
def postFebruary1994DebtOverrideScope (c : Context)
    (disposedSpecifiedDebtAfterFebruary221994 outsideDivisionAnd48412d : Prop)
    : Prop :=
  c.sectionApplies "851.22.10" ∧
    (disposedSpecifiedDebtAfterFebruary221994 ∧ outsideDivisionAnd48412d)

/-- Section 851.22.11. Models annual scope for the transition calculation. -/
def post1994SpecifiedDebtDispositionScope (c : Context)
    (disposedInYearAfterDecember311994 section8512213Exception : Prop)
    : Prop :=
  c.sectionApplies "851.22.11" ∧
    (disposedInYearAfterDecember311994 ∧ ¬ section8512213Exception)

/-- Section 851.22.12. Models the context for present gain or loss. -/
def currentDebtGainLossAmountScope (c : Context)
    (purpose8512211Or8512212 specifiedDebtDisposed : Prop)
    : Prop :=
  c.sectionApplies "851.22.12" ∧
    (purpose8512211Or8512212 ∧ specifiedDebtDisposed)

/-- Section 851.22.13. Models scope of an exception to section 851.22.11. -/
def debtTransitionRuleDisplacedScope (c : Context)
    (specifiedDebtDisposedAfterFebruary221994 statutoryException secondParagraphOverride : Prop)
    : Prop :=
  c.sectionApplies "851.22.13" ∧
    (specifiedDebtDisposedAfterFebruary221994 ∧ statutoryException ∧ ¬ secondParagraphOverride)

/-- Section 851.22.13.1. Models gate for the early repayment override of section 175.1.1. -/
def prematurityPenaltyOrBonusScope (c : Context)
    (holdsSpecifiedDebt receivedPenaltyOrBonusDueToEarlyRepayment : Prop)
    : Prop :=
  c.sectionApplies "851.22.13.1" ∧
    (holdsSpecifiedDebt ∧ receivedPenaltyOrBonusDueToEarlyRepayment)

end QuebecLaw.TaxationAct.Provisions4011To4210
