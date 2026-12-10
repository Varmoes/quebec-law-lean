namespace QuebecLaw.TaxationAct.Provisions2541To2690

/-- Verify the controlling legal edition, dates and historical or transitional applicability. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 642. Routes a residual interest at partnership fiscal-period end to paragraph 618(c). -/
def residualInterestPeriodRule (c : Context)
    (atPartnershipPeriodEnd : Prop)
    : Prop :=
  c.sectionApplies "642" ∧
    (atPartnershipPeriodEnd)

/-- Section 643. Models the non-membership deeming on the section 641 route and its listed exceptions. -/
def residualHolderDeemedNonMember (c : Context)
    (holdsResidualInterest section714Or752Exception : Prop)
    : Prop :=
  c.sectionApplies "643" ∧
    (holdsResidualInterest ∧ ¬ section714Or752Exception)

/-- Section 644. Models the section 640 continuity route for agreed satisfaction of dissolution rights. -/
def dissolvedPartnershipContinues (c : Context)
    (actualOrButForDissolution rightsAtDissolution membersAgreeToSatisfy : Prop)
    : Prop :=
  c.sectionApplies "644" ∧
    (actualOrButForDissolution ∧ rightsAtDissolution ∧ membersAgreeToSatisfy)

/-- Section 645. Models cost of the treated right using verified death proceeds. -/
def deathAcquiredInterestCost (c : Context)
    (acquiredByDeath precedingRulesApplied : Prop)
    (cost deemedProceeds : Nat)
    : Prop :=
  c.sectionApplies "645" ∧
    (acquiredByDeath ∧ precedingRulesApplied ∧ cost = deemedProceeds)

/-- Section 646. Models representative inclusion. -/
def trustIncludesPropertyRepresentative (c : Context)
    (contextPermits thirdParagraphPermits representativeControlsOrPossesses : Prop)
    : Prop :=
  c.sectionApplies "646" ∧
    (contextPermits ∧ thirdParagraphPermits ∧ representativeControlsOrPossesses)

/-- Section 646.0.1. Models principal graduated-rate-estate gates. -/
def graduatedRateEstateQualification (c : Context)
    (aroseFromDeath within36Months testamentary identificationReported firstReturnDesignated exclusiveDesignation : Prop)
    : Prop :=
  c.sectionApplies "646.0.1" ∧
    (aroseFromDeath ∧ within36Months ∧ testamentary ∧ identificationReported ∧ firstReturnDesignated ∧ exclusiveDesignation)

/-- Section 646.1. Models one future succession interest exclusion. -/
def futureWillInterestDisregard (c : Context)
    (listedPurpose qualifyingFutureSuccessionInterestOnly : Prop)
    : Prop :=
  c.sectionApplies "646.1" ∧
    (listedPurpose ∧ qualifyingFutureSuccessionInterestOnly)

/-- Section 647. Models the individual deeming for trust property. -/
def trustTreatedAsIndividual (c : Context)
    (coveredTrust inRespectOfProperty : Prop)
    : Prop :=
  c.sectionApplies "647" ∧
    (coveredTrust ∧ inRespectOfProperty)

/-- Section 649. Models the 95 percent value route. -/
def unitTrustSurrenderableUnitsRoute (c : Context)
    (interVivos interestsDefinedByUnits qualifyingUnits : Prop)
    (qualifyingValue totalValue : Nat)
    : Prop :=
  c.sectionApplies "649" ∧
    (interVivos ∧ interestsDefinedByUnits ∧ qualifyingUnits ∧ 95 * totalValue ≤ 100 * qualifyingValue)

/-- Section 649.0.1. Models source deeming for qualifying debt-related interest-risk agreements. -/
def interestHedgeIncomePropertySource (c : Context)
    (incomeOrDispositionOfAgreement qualifiesDebtRiskLink : Prop)
    : Prop :=
  c.sectionApplies "649.0.1" ∧
    (incomeOrDispositionOfAgreement ∧ qualifiesDebtRiskLink)

/-- Section 649.1. Models the unit-trust exclusion and alternative estate or no-consideration routes. -/
def personalTrustQualification (c : Context)
    (unitTrustNowOrPost1999 graduatedRateEstate anyDisqualifyingConsideration : Prop)
    : Prop :=
  c.sectionApplies "649.1" ∧
    (¬ unitTrustNowOrPost1999 ∧ (graduatedRateEstate ∨ ¬ anyDisqualifyingConsideration))

/-- Section 650. Models routing to income computed without this Part. -/
def trustIncomeWithoutPart (c : Context)
    (listedStatutoryPurpose : Prop)
    : Prop :=
  c.sectionApplies "650" ∧
    (listedStatutoryPurpose)

/-- Section 651. Models the limit on treating death-duty payments as trust enjoyment. -/
def deathDutyPaymentInsufficient (c : Context)
    (listedPurpose soleGroundIsDeathDutyPaymentOrProvision : Prop)
    : Prop :=
  c.sectionApplies "651" ∧
    (listedPurpose ∧ soleGroundIsDeathDutyPaymentOrProvision)

/-- Section 651.1. Models source deeming on listed beneficiary inclusions. -/
def trustInterestIncomeDeeming (c : Context)
    (listedInclusion noOverridingProvision : Prop)
    : Prop :=
  c.sectionApplies "651.1" ∧
    (listedInclusion ∧ noOverridingProvision)

/-- Section 651.2. Models trust continuity for sections 653–656.2. -/
def variedTermsSameTrust (c : Context)
    (termsVaried noSecondParagraphException : Prop)
    : Prop :=
  c.sectionApplies "651.2" ∧
    (termsVaried ∧ noSecondParagraphException)

/-- Section 651.3. Models the limit on finding consideration from satisfaction of an enforceable payment right alone. -/
def paymentRightSatisfactionNotConsideration (c : Context)
    (listedPurpose satisfactionOfEnforceablePaymentRightOnly : Prop)
    : Prop :=
  c.sectionApplies "651.3" ∧
    (listedPurpose ∧ satisfactionOfEnforceablePaymentRightOnly)

/-- Section 652. Models the payment-or-enforceability threshold for listed purposes. -/
def beneficiaryAmountPayable (c : Context)
    (listedPurpose paidWithinYear enforceableWithinYear : Prop)
    : Prop :=
  c.sectionApplies "652" ∧
    (listedPurpose ∧ (paidWithinYear ∨ enforceableWithinYear))

/-- Section 652.1. Models the defined exempt-property tax-effect input. -/
def exemptPropertyTaxEffect (c : Context)
    (meetsNonresidencyOrAgreementTaxEffectTest : Prop)
    : Prop :=
  c.sectionApplies "652.1" ∧
    (meetsNonresidencyOrAgreementTaxEffectTest)

/-- Section 653. Models end-of-day disposition and immediate reacquisition. -/
def deemedTrustDispositionAndReacquisition (c : Context)
    (qualifyingDay nonexemptCapitalPropertyOrInventoryLand : Prop)
    : Prop :=
  c.sectionApplies "653" ∧
    (qualifyingDay ∧ nonexemptCapitalPropertyOrInventoryLand)

/-- Section 654. Models equal deemed proceeds and cost using verified fair market value. -/
def deemedDispositionValuation (c : Context)
    (section653Disposition : Prop)
    (proceeds reacquisitionCost statutoryFairValue : Nat)
    : Prop :=
  c.sectionApplies "654" ∧
    (section653Disposition ∧ proceeds = statutoryFairValue ∧ reacquisitionCost = proceeds)

/-- Section 656. Models retention of capital cost and the deemed depreciation difference. -/
def priorDepreciableCostPreserved (c : Context)
    (prescribedDepreciableClass listedPurpose : Prop)
    (priorCost section654Cost retainedCost depreciation : Nat)
    : Prop :=
  c.sectionApplies "656" ∧
    (prescribedDepreciableClass ∧ listedPurpose ∧ section654Cost < priorCost ∧ retainedCost = priorCost ∧ depreciation = priorCost - section654Cost)

/-- Section 656.1. Models routing to the section 94 wording substitutions. -/
def prescribedClassTimingSubstitution (c : Context)
    (section653To656Purpose applyingSection94 : Prop)
    : Prop :=
  c.sectionApplies "656.1" ∧
    (section653To656Purpose ∧ applyingSection94)

/-- Section 656.2. Models deemed year-end and next-day start. -/
def resourceTrustYearEnds (c : Context)
    (section653Day nonexemptResourceProperty listedPurpose : Prop)
    : Prop :=
  c.sectionApplies "656.2" ∧
    (section653Day ∧ nonexemptResourceProperty ∧ listedPurpose)

/-- Section 656.3. Models route to deemed payment at the end of the death day for transferred NISA Fund No. -/
def nisaFundDeathDayPayment (c : Context)
    (holdsTransferredFund qualifyingSection4411Transfer relevantDeath : Prop)
    : Prop :=
  c.sectionApplies "656.3" ∧
    (holdsTransferredFund ∧ qualifyingSection4411Transfer ∧ relevantDeath)

/-- Section 656.3.1. Models route to deemed payment at the end of the death day for a transferred stabilization account. -/
def stabilizationAccountDeathDayPayment (c : Context)
    (holdsTransferredAccount qualifyingSection4412Transfer relevantDeath : Prop)
    : Prop :=
  c.sectionApplies "656.3.1" ∧
    (holdsTransferredAccount ∧ qualifyingSection4412Transfer ∧ relevantDeath)

/-- Section 656.9. Models preserving the relevant disposition date on qualifying transfers. -/
def transferorTrustDatePreserved (c : Context)
    (listedProperty listedTransferProvision noException : Prop)
    : Prop :=
  c.sectionApplies "656.9" ∧
    (listedProperty ∧ listedTransferProvision ∧ noException)

/-- Section 657. Models the cap on the paragraph (a) deduction. -/
def trustDeductionCap (c : Context)
    (deductionRoute : Prop)
    (deducted statutoryCeiling : Nat)
    : Prop :=
  c.sectionApplies "657" ∧
    (deductionRoute ∧ deducted ≤ statutoryCeiling)

/-- Section 657.1. Models the employee trust deduction computation using verified inputs. -/
def employeeTrustDeduction (c : Context)
    (employeeTrust : Prop)
    (deduction otherwiseIncome netBusinessIncome : Nat)
    : Prop :=
  c.sectionApplies "657.1" ∧
    (employeeTrust ∧ deduction = otherwiseIncome - netBusinessIncome)

/-- Section 657.1.0.1. Models the deduction ceiling where a federal beneficiary designation is made. -/
def designationLimitsDeduction (c : Context)
    (federalDesignation : Prop)
    (deducted remainingCeiling : Nat)
    : Prop :=
  c.sectionApplies "657.1.0.1" ∧
    (federalDesignation ∧ deducted ≤ remainingCeiling)

/-- Section 657.1.1. Models the Canadian residence gate for deducting payments to designated beneficiaries. -/
def designatedBeneficiaryResidencyGate (c : Context)
    (federalDesignatedBeneficiary trustResidentThroughout : Prop)
    : Prop :=
  c.sectionApplies "657.1.1" ∧
    (federalDesignatedBeneficiary ∧ trustResidentThroughout)

/-- Section 657.1.2. Models the federal cap on deductions for deemed-resident trusts. -/
def deemedResidentDeductionCap (c : Context)
    (section595DeemedResident : Prop)
    (deducted federalCeiling : Nat)
    : Prop :=
  c.sectionApplies "657.1.2" ∧
    (section595DeemedResident ∧ deducted ≤ federalCeiling)

/-- Section 657.1.3. Models the denial to the extent the amount supports an enumerated gift deduction. -/
def estateGiftDoubleDeductionBar (c : Context)
    (estate sameAmountUsedForListedGiftDeduction : Prop)
    : Prop :=
  c.sectionApplies "657.1.3" ∧
    (estate ∧ sameAmountUsedForListedGiftDeduction)

/-- Section 657.2. Models the main-purpose denial for differential capital and income shares. -/
def differentialTrustSharingBar (c : Context)
    (nonpersonal differentialShareMainPurpose section6571Override : Prop)
    : Prop :=
  c.sectionApplies "657.2" ∧
    (nonpersonal ∧ differentialShareMainPurpose ∧ ¬ section6571Override)

/-- Section 657.3. Models income inclusion for excess proceeds in the qualifying avoidance route. -/
def avoidanceTrustRightIncome (c : Context)
    (qualifyingAcquisitionAndDisposal avoidancePurpose : Prop)
    (included proceeds cost : Nat)
    : Prop :=
  c.sectionApplies "657.3" ∧
    (qualifyingAcquisitionAndDisposal ∧ avoidancePurpose ∧ included = proceeds - cost)

/-- Section 657.4. Models the deduction of current-year federal Part XII.2 tax paid. -/
def federalTrustTaxDeducted (c : Context)
    (paidUnderPartXII2ForYear : Prop)
    (deducted paidTax : Nat)
    : Prop :=
  c.sectionApplies "657.4" ∧
    (paidUnderPartXII2ForYear ∧ deducted = paidTax)

/-- Section 658. Models the instruction to maximize the deduction disregarding section 657.1.0.1. -/
def accumulatingIncomeAdjustment (c : Context)
    (computingAccumulatingIncome maximumParagraph657aDeductionIgnoringDesignation : Prop)
    : Prop :=
  c.sectionApplies "658" ∧
    (computingAccumulatingIncome ∧ maximumParagraph657aDeductionIgnoringDesignation)

/-- Section 659. Models the allocation cap. -/
def preferredBeneficiaryElectionAmount (c : Context)
    (validJointFederalElection : Prop)
    (allocated designated attributable : Nat)
    : Prop :=
  c.sectionApplies "659" ∧
    (validJointFederalElection ∧ allocated = min designated attributable)

/-- Section 659.1. Models documentary compliance for the joint election. -/
def preferredElectionDocumentsTimely (c : Context)
    (section659Applies documentsSuppliedByApplicableDeadline : Prop)
    : Prop :=
  c.sectionApplies "659.1" ∧
    (section659Applies ∧ documentsSuppliedByApplicableDeadline)

/-- Section 660. Models full allocation for the listed living beneficiary. -/
def allocableIncomeRelevantLivingBeneficiary (c : Context)
    (specifiedTrust relevantBeneficiaryAliveAtYearEnd claimantIsRelevantBeneficiary : Prop)
    (allocated accumulated : Nat)
    : Prop :=
  c.sectionApplies "660" ∧
    (specifiedTrust ∧ relevantBeneficiaryAliveAtYearEnd ∧ claimantIsRelevantBeneficiary ∧ allocated = accumulated)

/-- Section 661. Models inclusion of trust benefits and principal exclusions. -/
def trustBenefitInclusion (c : Context)
    (benefitReceived independentlyIncluded listedCostBaseException : Prop)
    : Prop :=
  c.sectionApplies "661" ∧
    (benefitReceived ∧ ¬ independentlyIncluded ∧ ¬ listedCostBaseException)

/-- Section 662. Models beneficiary inclusion of covered property outlays funded by trust income. -/
def lifeEnjoymentMaintenanceInclusion (c : Context)
    (reasonableTrustIncomeOutlay qualifyingLifeEnjoyment : Prop)
    : Prop :=
  c.sectionApplies "662" ∧
    (reasonableTrustIncomeOutlay ∧ qualifyingLifeEnjoyment)

/-- Section 663. Models the ordinary trust beneficiary income route. -/
def ordinaryTrustPayableIncomeIncluded (c : Context)
    (ordinaryCoveredTrust sharePayable matchingYearEnd : Prop)
    : Prop :=
  c.sectionApplies "663" ∧
    (ordinaryCoveredTrust ∧ sharePayable ∧ matchingYearEnd)

/-- Section 663.0.1. Models trust year-end at listed death, with next-day restart and deemed payability subject to checked scope. -/
def trustDeathYearEnd (c : Context)
    (listedDeathInTrustYear noSecondParagraphException : Prop)
    : Prop :=
  c.sectionApplies "663.0.1" ∧
    (listedDeathInTrustYear ∧ noSecondParagraphException)

/-- Section 663.1. Models the subsection 104(13.1) designation’s limited payability exclusion. -/
def designationThirteenOneExcludesPayability (c : Context)
    (validDesignation noSection6717Override : Prop)
    (excluded calculated designated : Nat)
    : Prop :=
  c.sectionApplies "663.1" ∧
    (validDesignation ∧ noSection6717Override ∧ excluded = min calculated designated)

/-- Section 663.2. Models the subsection 104(13.2) designation’s limited payability exclusion. -/
def designationThirteenTwoExcludesPayability (c : Context)
    (validDesignation noSections6717Or668Override : Prop)
    (excluded calculated designated : Nat)
    : Prop :=
  c.sectionApplies "663.2" ∧
    (validDesignation ∧ noSections6717Or668Override ∧ excluded = min calculated designated)

/-- Section 663.2.1. Models denial of Québec effect where the specified federal rule invalidates the designation. -/
def invalidDesignationNoQuebecEffect (c : Context)
    (invalidUnderFederal10413Point3 : Prop)
    : Prop :=
  c.sectionApplies "663.2.1" ∧
    (invalidUnderFederal10413Point3)

/-- Section 663.3. Models deemed payability at the end of the trust year for section 663. -/
def federalAmountPayableAtYearEnd (c : Context)
    (federal10431Amount : Prop)
    : Prop :=
  c.sectionApplies "663.3" ∧
    (federal10431Amount)

/-- Section 663.4. Models dividend characterization of the eligible portion, with allocation calculations open. -/
def siftDistributionDividendCharacter (c : Context)
    (qualifyingNondeductibleDistribution payableToRecipient : Prop)
    : Prop :=
  c.sectionApplies "663.4" ∧
    (qualifyingNondeductibleDistribution ∧ payableToRecipient)

/-- Section 664. Models the minor’s vested-income route. -/
def minorVestedIncomeDeemedPayable (c : Context)
    (residentTrustThroughout portionHeldForBeneficiary below21 vestedWithoutDiscretion otherConditions : Prop)
    : Prop :=
  c.sectionApplies "664" ∧
    (residentTrustThroughout ∧ portionHeldForBeneficiary ∧ below21 ∧ vestedWithoutDiscretion ∧ otherConditions)

/-- Section 665. Models the lesser-of cap using remaining cost after verified statutory adjustments. -/
def incomeInterestDeductionLimit (c : Context)
    (includedUnder663Or684 : Prop)
    (deducted included remainingCost : Nat)
    : Prop :=
  c.sectionApplies "665" ∧
    (includedUnder663Or684 ∧ deducted = min included remainingCost)

/-- Section 665.1. Models the default nil cost and separately verified exceptions. -/
def trustIncomeInterestCostNil (c : Context)
    (acquiredFromPriorBeneficiary nonnilRolloverException : Prop)
    : Prop :=
  c.sectionApplies "665.1" ∧
    (¬ acquiredFromPriorBeneficiary ∧ ¬ nonnilRolloverException)

/-- Section 666. Models routing of properly designated taxable dividends to beneficiary treatment. -/
def canadianTrustDividendFlowthrough (c : Context)
    (qualifyingCanadianTaxableDividend validDesignation : Prop)
    : Prop :=
  c.sectionApplies "666" ∧
    (qualifyingCanadianTaxableDividend ∧ validDesignation)

/-- Section 667. Models limited beneficiary attribution for covered non-taxable dividends. -/
def nontaxableTrustDividendFlowthrough (c : Context)
    (coveredNontaxableDividend validDesignation listedPurpose : Prop)
    : Prop :=
  c.sectionApplies "667" ∧
    (coveredNontaxableDividend ∧ validDesignation ∧ listedPurpose)

/-- Section 668. Models designated trust gain attribution for statutory purposes. -/
def designatedTrustCapitalGainFlowthrough (c : Context)
    (netTaxableCapitalGain validDesignation reasonableAttribution listedPurpose : Prop)
    : Prop :=
  c.sectionApplies "668" ∧
    (netTaxableCapitalGain ∧ validDesignation ∧ reasonableAttribution ∧ listedPurpose)

/-- Section 668.0.2. Models the historical change route and filing concurrence. -/
def historicGainDesignationChange (c : Context)
    (returnIncludesFebruary221994 solelyListedElectionGainEffect simultaneousAmendedReturn coordinatedBeneficiaryDesignationIfAffected : Prop)
    : Prop :=
  c.sectionApplies "668.0.2" ∧
    (returnIncludesFebruary221994 ∧ solelyListedElectionGainEffect ∧ simultaneousAmendedReturn ∧ coordinatedBeneficiaryDesignationIfAffected)

/-- Section 668.1. Models the requirement for an eligible-gain designation in the corresponding return. -/
def eligibleGainDesignationRequired (c : Context)
    (personalOrSection53Trust section668Designation : Prop)
    : Prop :=
  c.sectionApplies "668.1" ∧
    (personalOrSection53Trust ∧ section668Designation)

/-- Section 668.2. Models formula variable A using verified nonnegative totals. -/
def eligibleGainAllocationFirstInput (c : Context)
    (coveredAllocation : Prop)
    (input totalSection668Designations section6632Total eligibleGains : Nat)
    : Prop :=
  c.sectionApplies "668.2" ∧
    (coveredAllocation ∧ input = min (totalSection668Designations - section6632Total) eligibleGains)

/-- Section 668.3. Models signed arithmetic from verified statutory components. -/
def netTrustTaxableCapitalGains (c : Context)
    (forSections668To6682 : Prop)
    (net ownGains attributedGains losses deduction : Int)
    : Prop :=
  c.sectionApplies "668.3" ∧
    (forSections668To6682 ∧ net = ownGains + attributedGains - losses - deduction)

/-- Section 668.4. Models the two ceilings using verified nonnegative values. -/
def eligibleTrustGainsCeiling (c : Context)
    (listedPurpose : Prop)
    (eligible annualLimit cumulativeLimit earlierDesignations : Nat)
    : Prop :=
  c.sectionApplies "668.4" ∧
    (listedPurpose ∧ eligible = min annualLimit (cumulativeLimit - earlierDesignations))

/-- Section 669.1. Models the deemed payment route for the spouse under section 752.0.8. -/
def foreignRetirementBenefitDesignation (c : Context)
    (canadianResidentYear graduatedRateEstate coveredBenefit exclusiveQuebecDesignation reasonablyIncludedUnder663 spouseBeneficiary : Prop)
    : Prop :=
  c.sectionApplies "669.1" ∧
    (canadianResidentYear ∧ graduatedRateEstate ∧ coveredBenefit ∧ exclusiveQuebecDesignation ∧ reasonablyIncludedUnder663 ∧ spouseBeneficiary)

/-- Section 669.2. Models the specified beneficiary’s attributed employment death amount. -/
def estateEmploymentDeathAmountAttributed (c : Context)
    (graduatedRateEstate serviceRecognition afterDeath reasonableAttribution otherConditions : Prop)
    : Prop :=
  c.sectionApplies "669.2" ∧
    (graduatedRateEstate ∧ serviceRecognition ∧ afterDeath ∧ reasonableAttribution ∧ otherConditions)

/-- Section 669.3. Models historical deemed payability up to the cap, with beneficiary share supplied. -/
def historicTrustDesignationDeemedPayable (c : Context)
    (yearBeganBefore2007 residentThroughout validReturnDesignation exceptionsCleared : Prop)
    (designated section6694Ceiling : Nat)
    : Prop :=
  c.sectionApplies "669.3" ∧
    (yearBeganBefore2007 ∧ residentThroughout ∧ validReturnDesignation ∧ exceptionsCleared ∧ designated ≤ section6694Ceiling)

/-- Section 669.4. Models the statutory cap via cross multiplication for nonnegative inputs. -/
def historicTrustDesignationCeiling (c : Context)
    (coveredDesignation : Prop)
    (amount total adjustment ratioNumerator ratioDenominator : Nat)
    : Prop :=
  c.sectionApplies "669.4" ∧
    (coveredDesignation ∧ 0 < ratioDenominator ∧ amount * ratioDenominator ≤ (total - adjustment) * ratioNumerator)

/-- Section 669.5. Models limited reattribution of artistic income-averaging annuity amounts. -/
def artisticAnnuityBenefitAttributed (c : Context)
    (testamentaryTrust receivedQualifyingAnnuity reasonablyAttributed listedPurpose : Prop)
    : Prop :=
  c.sectionApplies "669.5" ∧
    (testamentaryTrust ∧ receivedQualifyingAnnuity ∧ reasonablyAttributed ∧ listedPurpose)

/-- Section 671. Models deemed beneficiary income from the same foreign source for listed purposes. -/
def foreignSourceTrustIncomeAttributed (c : Context)
    (qualifyingForeignSource taxpayerDesignation applicableYear otherConditions : Prop)
    : Prop :=
  c.sectionApplies "671" ∧
    (qualifyingForeignSource ∧ taxpayerDesignation ∧ applicableYear ∧ otherConditions)

/-- Section 671.1. Models exact proportional foreign-tax deeming for representable amounts. -/
def deemedForeignTaxPaid (c : Context)
    (coveredForeignTaxSource : Prop)
    (paid tax designated trustIncome : Nat)
    : Prop :=
  c.sectionApplies "671.1" ∧
    (coveredForeignTaxSource ∧ 0 < trustIncome ∧ paid * trustIncome = tax * designated)

/-- Section 671.2. Models deduction from the relevant source of the aggregate deemed beneficiaries’ income. -/
def foreignSourceTrustIncomeReduced (c : Context)
    (listedPurpose verifiedDesignationAggregate : Prop)
    (deduction designatedSourceIncome : Nat)
    : Prop :=
  c.sectionApplies "671.2" ∧
    (listedPurpose ∧ verifiedDesignationAggregate ∧ deduction = designatedSourceIncome)

/-- Section 671.3. Models foreign tax reduction by verified deemed paid amounts for the same source and category. -/
def foreignTaxTrustAmountReduced (c : Context)
    (listedPurpose verifiedDeemedTaxAggregate : Prop)
    (deduction deemedPaidByBeneficiaries : Nat)
    : Prop :=
  c.sectionApplies "671.3" ∧
    (listedPurpose ∧ verifiedDeemedTaxAggregate ∧ deduction = deemedPaidByBeneficiaries)

/-- Section 671.4. Routes business-income tax and non-business-income tax definitions to section 772.2. -/
def foreignTaxDefinitionsRouted (c : Context)
    (sections671To6713Purpose : Prop)
    : Prop :=
  c.sectionApplies "671.4" ∧
    (sections671To6713Purpose)

/-- Section 671.5. Models beneficiary or partner status via the ownership threshold. -/
def designatedBeneficiaryStatus (c : Context)
    (taxLiableBeneficiaryOrPartner applicableYear relatedHoldingsThresholdMet : Prop)
    : Prop :=
  c.sectionApplies "671.5" ∧
    (taxLiableBeneficiaryOrPartner ∧ applicableYear ∧ relatedHoldingsThresholdMet)

/-- Section 671.6. Models the Minister’s designation power subject to statutory share opinion. -/
def ministerMayDesignateBeneficiary (c : Context)
    (eligibleBeneficiaryOrPartner requiredMinisterOpinion : Prop)
    : Prop :=
  c.sectionApplies "671.6" ∧
    (eligibleBeneficiaryOrPartner ∧ requiredMinisterOpinion)

/-- Section 671.7. Models the carve-out from sections 663.1 and 663.2 payability presumptions. -/
def designationCannotSuppressPayability (c : Context)
    (designatedTrust validFederalDesignation coveredBeneficiaryOrPartnership : Prop)
    : Prop :=
  c.sectionApplies "671.7" ∧
    (designatedTrust ∧ validFederalDesignation ∧ coveredBeneficiaryOrPartnership)

/-- Section 671.8. Models return attachment compliance for a covered tax-liable beneficiary or partner. -/
def taxLiableBeneficiaryReturnAttachment (c : Context)
    (taxLiableBeneficiaryOrPartner applicablePeriod prescribedAttachmentEnclosed : Prop)
    : Prop :=
  c.sectionApplies "671.8" ∧
    (taxLiableBeneficiaryOrPartner ∧ applicablePeriod ∧ prescribedAttachmentEnclosed)

/-- Section 671.9. Models the designated beneficiary’s information attachment. -/
def designatedBeneficiaryInformationReturn (c : Context)
    (designatedBeneficiary applicableYear informationEnclosed : Prop)
    : Prop :=
  c.sectionApplies "671.9" ∧
    (designatedBeneficiary ∧ applicableYear ∧ informationEnclosed)

/-- Section 671.10. Models the omission trigger only. -/
def designatedBeneficiaryOmissionTrigger (c : Context)
    (designatedBeneficiary omittedRequiredInclusion specifiedFederalDesignation : Prop)
    : Prop :=
  c.sectionApplies "671.10" ∧
    (designatedBeneficiary ∧ omittedRequiredInclusion ∧ specifiedFederalDesignation)

/-- Section 677. Models chapter-level trust classification using verified statutory exclusions. -/
def testamentaryTrustScope (c : Context)
    (aroseOnConsequentDeath createdByDeceased disqualifyingContributionOrDebt : Prop)
    : Prop :=
  c.sectionApplies "677" ∧
    (aroseOnConsequentDeath ∧ createdByDeceased ∧ ¬ disqualifyingContributionOrDebt)

/-- Section 677.1. Models the qualifying-expenditure route to noncontribution for section 677. -/
def qualifyingExpenditureNotContribution (c : Context)
    (qualifyingBeneficiaryExpenditure : Prop)
    : Prop :=
  c.sectionApplies "677.1" ∧
    (qualifyingBeneficiaryExpenditure)

/-- Section 680. Models aggregation of verified benefits for matching estate years, excluding sections 683–692 from determination. -/
def estateIncomeBenefitAggregation (c : Context)
    (graduatedRateEstate yearEndedWithinRecipientYear : Prop)
    (deemedIncome verifiedBenefitAggregate : Nat)
    : Prop :=
  c.sectionApplies "680" ∧
    (graduatedRateEstate ∧ yearEndedWithinRecipientYear ∧ deemedIncome = verifiedBenefitAggregate)

/-- Section 681. Models inclusion for the interval from estate year-end to death. -/
def deceasedRecipientStubIncome (c : Context)
    (graduatedRateEstate recipientDiedWithinCalendarYearAfterEstateYearEnd validRepresentativeException : Prop)
    : Prop :=
  c.sectionApplies "681" ∧
    (graduatedRateEstate ∧ recipientDiedWithinCalendarYearAfterEstateYearEnd ∧ ¬ validRepresentativeException)

/-- Section 683. Models capital interest classification, leaving eligible offsets and legacy payment-right exceptions external. -/
def capitalInterestBeneficiaryRights (c : Context)
    (beneficiaryRight verifiedTiming incomeInterest : Prop)
    : Prop :=
  c.sectionApplies "683" ∧
    (beneficiaryRight ∧ verifiedTiming ∧ ¬ incomeInterest)

/-- Section 684. Models inclusion above previously taxed enforceable payment rights. -/
def incomeInterestDispositionInclusion (c : Context)
    (disposedIncomeInterest section685Applies : Prop)
    (included proceeds alreadyIncludedForPaymentRight : Nat)
    : Prop :=
  c.sectionApplies "684" ∧
    (disposedIncomeInterest ∧ ¬ section685Applies ∧ included = proceeds - alreadyIncludedForPaymentRight)

/-- Section 685. Models trust-side deemed disposal at fair market value when property satisfies an income interest. -/
def incomeInterestDistributionFairValue (c : Context)
    (trustPropertySatisfiesIncomeInterest : Prop)
    (deemedProceeds fairValue : Nat)
    : Prop :=
  c.sectionApplies "685" ∧
    (trustPropertySatisfiesIncomeInterest ∧ deemedProceeds = fairValue)

/-- Section 686. Models the greater-of calculation using verified adjusted components. -/
def capitalInterestAdjustedCostBase (c : Context)
    (coveredDisposition : Prop)
    (deemedBase otherwiseBase adjustedCostAmount : Nat)
    : Prop :=
  c.sectionApplies "686" ∧
    (coveredDisposition ∧ deemedBase = max otherwiseBase adjustedCostAmount)

/-- Section 687. Models the qualifying election route. -/
def capitalInterestCostElectionRoute (c : Context)
    (personalOrPrescribedTrust taxpayerElected trustElectedForProperty : Prop)
    (deemedCost section72692Cost : Nat)
    : Prop :=
  c.sectionApplies "687" ∧
    (personalOrPrescribedTrust ∧ taxpayerElected ∧ ¬ trustElectedForProperty ∧ deemedCost = section72692Cost)

/-- Section 687.1. Models addition of verified eligible payable amounts to ordinary fair market value. -/
def capitalInterestFairValueAddition (c : Context)
    (sections83To856Purpose : Prop)
    (deemedValue ordinaryValue verifiedPayableAggregate : Nat)
    : Prop :=
  c.sectionApplies "687.1" ∧
    (sections83To856Purpose ∧ deemedValue = ordinaryValue + verifiedPayableAggregate)

/-- Section 688. Models the trust-side proceeds limb. -/
def capitalInterestDistributionCostProceeds (c : Context)
    (personalOrPrescribedTrust satisfiesCapitalInterest siftWindUp exceptionsCleared : Prop)
    (proceeds trustCostAmount : Nat)
    : Prop :=
  c.sectionApplies "688" ∧
    (personalOrPrescribedTrust ∧ satisfiesCapitalInterest ∧ ¬ siftWindUp ∧ exceptionsCleared ∧ proceeds = trustCostAmount)

/-- Section 688.0.0.1. Models section 688 exclusion where resident trust election and property tests apply. -/
def residentTrustElectionDisablesRollover (c : Context)
    (capitalInterestDistribution validFederalElectionAfterDecember192006 canadianResidentTrust otherPropertyConditions : Prop)
    : Prop :=
  c.sectionApplies "688.0.0.1" ∧
    (capitalInterestDistribution ∧ validFederalElectionAfterDecember192006 ∧ canadianResidentTrust ∧ otherPropertyConditions)

/-- Section 688.0.0.2. Models the nonresident trust route gated by the beneficiary’s federal election. -/
def nonresidentTrustDistributionElection (c : Context)
    (nonresidentTrust capitalInterestDistribution eligibleProperty validBeneficiaryElectionAfterDecember192006 : Prop)
    : Prop :=
  c.sectionApplies "688.0.0.2" ∧
    (nonresidentTrust ∧ capitalInterestDistribution ∧ eligibleProperty ∧ validBeneficiaryElectionAfterDecember192006)

/-- Section 688.0.1. Models eligibility for the principal-residence election treatment. -/
def principalResidenceDistributionElection (c : Context)
    (personalTrust section688Applies eligiblePrincipalResidence validElectionAfterDecember192006 : Prop)
    : Prop :=
  c.sectionApplies "688.0.1" ∧
    (personalTrust ∧ section688Applies ∧ eligiblePrincipalResidence ∧ validElectionAfterDecember192006)

/-- Section 688.1. Models the residual distribution rule’s scope. -/
def residualCapitalDistributionRoute (c : Context)
    (distributionToBeneficiary wouldDisposeIgnoringSection248Rules noOtherListedRule : Prop)
    : Prop :=
  c.sectionApplies "688.1" ∧
    (distributionToBeneficiary ∧ wouldDisposeIgnoringSection248Rules ∧ noOtherListedRule)

/-- Section 688.1.1. Models omission from the stated trust income computation for sections 657(a) and 663. -/
def residentTrustExcludesCoveredNonresidentDistributions (c : Context)
    (residentTrustYear section6881Distributions qualifyingNonresidentRecipients : Prop)
    : Prop :=
  c.sectionApplies "688.1.1" ∧
    (residentTrustYear ∧ section6881Distributions ∧ qualifyingNonresidentRecipients)

/-- Section 688.1.2. Models historical election disregarding. -/
def mutualFundElectionDeemedNotMade (c : Context)
    (mutualFundTrust for2003OrLater madeAfterDecember202000 appliesToYearEndingBefore2003 proceedsUnder6881e : Prop)
    : Prop :=
  c.sectionApplies "688.1.2" ∧
    (mutualFundTrust ∧ for2003OrLater ∧ madeAfterDecember202000 ∧ appliesToYearEndingBefore2003 ∧ proceedsUnder6881e)

/-- Section 688.2. Models the historical timely beneficiary election route. -/
def pre2005FlowThroughDistributionElection (c : Context)
    (distributionBefore2005 qualifyingFlowThroughTrust considerationForBeneficiaryInterest electionFiledByDueDate : Prop)
    : Prop :=
  c.sectionApplies "688.2" ∧
    (distributionBefore2005 ∧ qualifyingFlowThroughTrust ∧ considerationForBeneficiaryInterest ∧ electionFiledByDueDate)

/-- Section 688.3. Models the single-class and conditional timing gates for section 688.4. -/
def siftWindupDistributionRoute (c : Context)
    (siftWindup section56902Applies allDistributedSharesQualifyingSingleClass siftWindupEntity within60Days : Prop)
    : Prop :=
  c.sectionApplies "688.3" ∧
    (siftWindup ∧ ¬ section56902Applies ∧ allDistributedSharesQualifyingSingleClass ∧ (siftWindupEntity → within60Days))

/-- Section 688.4. Models two proceeds deemings using the corresponding tax bases. -/
def siftWindupDeemedProceeds (c : Context)
    (section6883Applies : Prop)
    (trustProceeds trustBase beneficiaryProceeds beneficiaryCostAmount : Nat)
    : Prop :=
  c.sectionApplies "688.4" ∧
    (section6883Applies ∧ trustProceeds = trustBase ∧ beneficiaryProceeds = beneficiaryCostAmount)

/-- Section 690. Separates the residual cost-amount route. -/
def capitalInterestCostNonDistributionGate (c : Context)
    (capitalInterest outsideForeignAffiliate outsideExcludedPurpose noRelevantDistribution : Prop)
    : Prop :=
  c.sectionApplies "690" ∧
    (capitalInterest ∧ outsideForeignAffiliate ∧ outsideExcludedPurpose ∧ noRelevantDistribution)

/-- Section 690.0.1. Models loss reduction for the verified accrual amount. -/
def vendorLossReduction (c : Context)
    (dispositionOtherwiseAtLoss : Prop)
    (loss otherwiseLoss qualifyingAccruedPart : Nat)
    : Prop :=
  c.sectionApplies "690.0.1" ∧
    (dispositionOtherwiseAtLoss ∧ loss = otherwiseLoss - qualifyingAccruedPart)

/-- Section 690.1. Models trust proceeds and the beneficiary acquisition cost on qualifying benefit-plan distributions. -/
def employeeBenefitPlanDistributionCost (c : Context)
    (coveredPlanDistribution : Prop)
    (deemedProceeds beneficiaryCost formerTrustCostAmount fairValue beneficiaryInterestBase : Nat)
    : Prop :=
  c.sectionApplies "690.1" ∧
    (coveredPlanDistribution ∧ deemedProceeds = formerTrustCostAmount ∧ beneficiaryCost = max fairValue beneficiaryInterestBase)

/-- Section 690.2. Models fair-value proceeds for listed employee trust distributions. -/
def coveredEmployeeTrustDispositionFairValue (c : Context)
    (coveredEmployeeTrustDistribution : Prop)
    (deemedProceeds fairValue : Nat)
    : Prop :=
  c.sectionApplies "690.2" ∧
    (coveredEmployeeTrustDistribution ∧ deemedProceeds = fairValue)

/-- Section 690.3. Models the fair-value deemed disposal in a retirement compensation arrangement distribution. -/
def retirementCompensationDispositionFairValue (c : Context)
    (qualifyingArrangementDistribution : Prop)
    (deemedProceeds fairValue : Nat)
    : Prop :=
  c.sectionApplies "690.3" ∧
    (qualifyingArrangementDistribution ∧ deemedProceeds = fairValue)

/-- Section 691. Models the override routing a covered distribution to section 688.1. -/
def spousalTrustDistributionOverride (c : Context)
    (coveredTrust distributedToBeneficiary outsideListedBeneficiaryClass otherConditions : Prop)
    : Prop :=
  c.sectionApplies "691" ∧
    (coveredTrust ∧ distributedToBeneficiary ∧ outsideListedBeneficiaryClass ∧ otherConditions)

/-- Section 691.1. Models the section 688.1 override involving section 467. -/
def attributionPropertyDistributionOverride (c : Context)
    (coveredTrust nonexcludedProperty capitalInterestConsideration section467AttributionCondition otherConditions : Prop)
    : Prop :=
  c.sectionApplies "691.1" ∧
    (coveredTrust ∧ nonexcludedProperty ∧ capitalInterestConsideration ∧ section467AttributionCondition ∧ otherConditions)

/-- Section 691.2. Models the temporal route to section 688.1 for traced earlier qualifying dispositions. -/
def pre2002TransferDistributionOverride (c : Context)
    (eligibleDistributionAfterDecember202002 qualifyingOriginalDispositionBeforeDecember212002 otherConditions : Prop)
    : Prop :=
  c.sectionApplies "691.2" ∧
    (eligibleDistributionAfterDecember202002 ∧ qualifyingOriginalDispositionBeforeDecember212002 ∧ otherConditions)

/-- Section 692. Models the nonresident capital-distribution override. -/
def nonresidentCapitalInterestDistributionOverride (c : Context)
    (qualifyingNonresidentRecipient capitalInterestConsideration outsideSecondParagraphProperty : Prop)
    : Prop :=
  c.sectionApplies "692" ∧
    (qualifyingNonresidentRecipient ∧ capitalInterestConsideration ∧ outsideSecondParagraphProperty)

/-- Section 692.0.1. Models the lesser-of deemed tax for listed payments and assessments. -/
def nonresidentDistributionDeemedTaxCap (c : Context)
    (taxableCanadianProperty onlySection692Displacement listedPurpose : Prop)
    (deemedTax statutoryAmountA statutoryAmountB : Nat)
    : Prop :=
  c.sectionApplies "692.0.1" ∧
    (taxableCanadianProperty ∧ onlySection692Displacement ∧ listedPurpose ∧ deemedTax = min statutoryAmountA statutoryAmountB)

/-- Section 692.1. Models source income or loss attribution subject to paragraph (b), with amounts externally computed. -/
def environmentalTrustIncomeLossAttribution (c : Context)
    (beneficiary matchingYearEnd attributionException : Prop)
    : Prop :=
  c.sectionApplies "692.1" ∧
    (beneficiary ∧ matchingYearEnd ∧ ¬ attributionException)

/-- Section 692.2. Models symmetric fair-value proceeds and cost. -/
def environmentalTrustDistributionFairValue (c : Context)
    (qualifyingEnvironmentalTrustTransfer : Prop)
    (proceeds cost fairValue : Nat)
    : Prop :=
  c.sectionApplies "692.2" ∧
    (qualifyingEnvironmentalTrustTransfer ∧ proceeds = fairValue ∧ cost = fairValue)

/-- Section 692.3. Models cessation of deemed exemption for paragraph (b.1) purposes. -/
def environmentalTrustCeasesExemption (c : Context)
    (ceasedEnvironmentalTrust listedPurpose : Prop)
    : Prop :=
  c.sectionApplies "692.3" ∧
    (ceasedEnvironmentalTrust ∧ listedPurpose)

/-- Section 692.4. Models displacement of the enumerated general trust rules. -/
def environmentalTrustOverrides (c : Context)
    (environmentalTrustDuringYear listedExcludedProvision : Prop)
    : Prop :=
  c.sectionApplies "692.4" ∧
    (environmentalTrustDuringYear ∧ listedExcludedProvision)

/-- Section 692.5. Models unchanged ownership as a condition of qualifying disposition. -/
def qualifyingTrustTransferOwnershipGate (c : Context)
    (dateAndContributorRoute transferToTrust beneficialOwnershipUnchanged otherConditions : Prop)
    : Prop :=
  c.sectionApplies "692.5" ∧
    (dateAndContributorRoute ∧ transferToTrust ∧ beneficialOwnershipUnchanged ∧ otherConditions)

/-- Section 692.6. Models one no-change-in-ownership deeming route. -/
def oneDayTrustTransferOwnershipDeeming (c : Context)
    (withinOneDay trustToTrust noConsideration paragraphBException otherConditions : Prop)
    : Prop :=
  c.sectionApplies "692.6" ∧
    (withinOneDay ∧ trustToTrust ∧ noConsideration ∧ ¬ paragraphBException ∧ otherConditions)

/-- Section 692.7. Models the lesser of $200 and fractional-share fair market value ceiling. -/
def fractionalShareSubstituteValueCap (c : Context)
    (section6926a transferIncludesSharesAndMoney substituteForFractionalShare : Prop)
    (substituteValue fractionalFairValue : Nat)
    : Prop :=
  c.sectionApplies "692.7" ∧
    (section6926a ∧ transferIncludesSharesAndMoney ∧ substituteForFractionalShare ∧ substituteValue ≤ min 200 fractionalFairValue)

/-- Section 692.8. Models routing to the elected proceeds branch. -/
def qualifyingDispositionFederalElectionBranch (c : Context)
    (qualifyingDispositionToTrust validFederal1074Election : Prop)
    : Prop :=
  c.sectionApplies "692.8" ∧
    (qualifyingDispositionToTrust ∧ validFederal1074Election)

/-- Section 692.9. Models the proportional floor for nonnegative asset values and a positive denominator. -/
def vestedCapitalInterestValueFloor (c : Context)
    (capitalInterest vestedIndefeasibly coveredTrust noOrdinaryNetAssetValueSales : Prop)
    (value totalAssetValue liabilities interestOrdinaryValue allOrdinaryValues : Nat)
    : Prop :=
  c.sectionApplies "692.9" ∧
    (capitalInterest ∧ vestedIndefeasibly ∧ coveredTrust ∧ noOrdinaryNetAssetValueSales ∧ 0 < allOrdinaryValues ∧ (totalAssetValue - liabilities) * interestOrdinaryValue ≤ value * allOrdinaryValues)

end QuebecLaw.TaxationAct.Provisions2541To2690
