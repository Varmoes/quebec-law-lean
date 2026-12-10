import Std

namespace QuebecLaw.TaxationAct.Provisions3611To3810

/-- I-3, s. 771.0.7. Models scope of special association inquiry. -/
def specialAssociationRuleScope (verifiedApplicableVersion : Prop)
    (determinesCorporateAssociation verifiedStatutoryCase : Prop) : Prop :=
  verifiedApplicableVersion ∧ (determinesCorporateAssociation ∧ verifiedStatutoryCase)

/-- I-3, s. 771.1. Models use of the verified defined amount. -/
def adaptedInvestmentIncomeScope (verifiedApplicableVersion : Prop)
    (verifiedCorporationYear : Prop) (referencedAmount adjustedAggregateIncome : Int) : Prop :=
  verifiedApplicableVersion ∧ (verifiedCorporationYear → adjustedAggregateIncome = referencedAmount)

/-- I-3, s. 771.1.1. Models aggregation of verified income or loss components. -/
def eligibleBusinessIncomeAggregation (verifiedApplicableVersion : Prop)
    (verifiedComponents : List Int) (amount : Int) : Prop :=
  verifiedApplicableVersion ∧ (amount = verifiedComponents.sum)

/-- I-3, s. 771.1.1.1. Models trigger and actor categories. -/
def replacedQualificationDocumentScope (verifiedApplicableVersion : Prop)
    (otherMinisterOrBody replacesOrRevokesCoveredDocument : Prop) : Prop :=
  verifiedApplicableVersion ∧ (otherMinisterOrBody ∧ replacesOrRevokesCoveredDocument)

/-- I-3, s. 771.2.1.2. Models the scope of the reduced-rate amount determination. -/
def corporateRateDeductionScope (verifiedApplicableVersion : Prop)
    (corporationYear computationUnderSpecifiedRateParagraph : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporationYear ∧ computationUnderSpecifiedRateParagraph)

/-- I-3, s. 771.2.1.2.0.1. Models entry through specified amount categories. -/
def eligibleCorporateAmountCrossReference (verifiedApplicableVersion : Prop)
    (amountSatisfiesOneOfEnumeratedReferences : Prop) : Prop :=
  verifiedApplicableVersion ∧ (amountSatisfiesOneOfEnumeratedReferences)

/-- I-3, s. 771.2.1.2.1. Models the two strict 5,000-hour pathways. -/
def remuneratedHoursQualification (verifiedApplicableVersion : Prop)
    (ownYearHours eligibleAssociatedPriorHours : Nat) : Prop :=
  verifiedApplicableVersion ∧ (5000 < ownYearHours ∨ 5000 < eligibleAssociatedPriorHours)

/-- I-3, s. 771.2.1.2.2. Models corporate membership and business gateway. -/
def eligiblePartnershipBusinessScope (verifiedApplicableVersion : Prop)
    (corporateMember carriesEligibleBusinessThroughPartnership : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporateMember ∧ carriesEligibleBusinessThroughPartnership)

/-- I-3, s. 771.2.1.3. Models ordinary limit absent association. -/
def ordinaryCorporateBusinessLimit (verifiedApplicableVersion : Prop)
    (noAssociationInYear : Prop) (limit : Nat) : Prop :=
  verifiedApplicableVersion ∧ (noAssociationInYear → limit = 500000)

/-- I-3, s. 771.2.1.4. Models actor conditions for the group agreement regime. -/
def associatedPrivateCorporateAllocationScope (verifiedApplicableVersion : Prop)
    (ccpc associatedWithOtherCcpc : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ccpc ∧ associatedWithOtherCcpc)

/-- I-3, s. 771.2.1.4.1. Models scope of the special adjustment. -/
def adjustedBusinessLimitScope (verifiedApplicableVersion : Prop)
    (originalLimitFromListedProvision mustApplyStatutoryReduction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (originalLimitFromListedProvision → mustApplyStatutoryReduction)

/-- I-3, s. 771.2.1.4.2. Models transferor qualification and legal gate. -/
def privateCorporateLimitAssignmentScope (verifiedApplicableVersion : Prop)
    (assignorIsCcpc assignmentSubjectToStatutoryConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (assignorIsCcpc ∧ assignmentSubjectToStatutoryConditions)

/-- I-3, s. 771.2.1.4.3. Models eligible assignor context. -/
def partnerAssignmentForSpecifiedPartnershipIncome (verifiedApplicableVersion : Prop)
    (memberOfPartnership coveredElectionOrAssignment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (memberOfPartnership ∧ coveredElectionOrAssignment)

/-- I-3, s. 771.2.1.5. Models trigger for Minister’s allocation rule. -/
def groupAgreementNotFiledScope (verifiedApplicableVersion : Prop)
    (coveredCcpc failedToFileAfterStatutoryNotice : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredCcpc ∧ failedToFileAfterStatutoryNotice)

/-- I-3, s. 771.2.1.6. Models geographical trigger for special business-limit treatment. -/
def interprovincialAssociatedCorporateLimitScope (verifiedApplicableVersion : Prop)
    (qualifyingAssociatedCcpcs atLeastOneOutsideQuebecEstablishment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingAssociatedCcpcs ∧ atLeastOneOutsideQuebecEstablishment)

/-- I-3, s. 771.2.1.6.1. Models the assignment event. -/
def corporateBusinessLimitAssignmentTrigger (verifiedApplicableVersion : Prop)
    (ccpcAssignsPartOrAllLimitToAnotherCcpc : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ccpcAssignsPartOrAllLimitToAnotherCcpc)

/-- I-3, s. 771.2.1.6.2. Models the assignment event. -/
def partnershipBusinessLimitAssignmentTrigger (verifiedApplicableVersion : Prop)
    (partnerAssignsPartOrAllSpecifiedLimit : Prop) : Prop :=
  verifiedApplicableVersion ∧ (partnerAssignsPartOrAllSpecifiedLimit)

/-- I-3, s. 771.2.1.7. Models scope of the override. -/
def specialBusinessLimitOverrideScope (verifiedApplicableVersion : Prop)
    (ccpc meetsVerifiedSpecialYearConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ccpc ∧ meetsVerifiedSpecialYearConditions)

/-- I-3, s. 771.2.1.8. Models applicability threshold for the special reduction. -/
def businessLimitCapitalOrIncomeReductionScope (verifiedApplicableVersion : Prop)
    (ccpc subjectToVerifiedCapitalOrIncomeThreshold : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ccpc ∧ subjectToVerifiedCapitalOrIncomeThreshold)

/-- I-3, s. 771.2.1.9. Models scope of one paid-up capital branch. -/
def businessLimitPaidUpCapitalFinancialBranch (verifiedApplicableVersion : Prop)
    (financialInstitution verifiesApplicablePaidUpCapitalMeasure : Prop) : Prop :=
  verifiedApplicableVersion ∧ (financialInstitution ∧ verifiesApplicablePaidUpCapitalMeasure)

/-- I-3, s. 771.2.1.10. Models entry facts for special partnership treatment. -/
def associatedPartnershipAdjustedLimitScope (verifiedApplicableVersion : Prop)
    (corporatePartner corporationOrAssociateMeetsSpecifiedCondition : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporatePartner ∧ corporationOrAssociateMeetsSpecifiedCondition)

/-- I-3, s. 771.2.1.11. Models nested membership gateway. -/
def corporateMemberNestedPartnershipScope (verifiedApplicableVersion : Prop)
    (corporateMemberOrDeemedMember partnershipIsMemberOfAnother : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporateMemberOrDeemedMember ∧ partnershipIsMemberOfAnother)

/-- I-3, s. 771.2.1.12. Models gateway for former control treatment. -/
def controlledPartnershipIncomeRuleScope (verifiedApplicableVersion : Prop)
    (corporationIsPartner partnershipPreviouslyControlledAsSpecified : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporationIsPartner ∧ partnershipPreviouslyControlledAsSpecified)

/-- I-3, s. 771.2.1.13. Models majority share test with verified same-period source amounts. -/
def partnershipDeemedControlForIncomeMajority (verifiedApplicableVersion : Prop)
    (sourceIncome combinedShares : Nat) : Prop :=
  verifiedApplicableVersion ∧ (sourceIncome < 2 * combinedShares)

/-- I-3, s. 771.2.1.14. Models actor and ownership gateway. -/
def indirectInterestSupplyScope (verifiedApplicableVersion : Prop)
    (corporationSuppliesServicesOrProperty recipientHasQualifyingInterest : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporationSuppliesServicesOrProperty ∧ recipientHasQualifyingInterest)

/-- I-3, s. 771.2.1.15. Models scope of the special computation. -/
def modifiedCorporateRateAmountScope (verifiedApplicableVersion : Prop)
    (computesCoveredParagraphAAmount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (computesCoveredParagraphAAmount)

/-- I-3, s. 771.2.4. Models positive excess of verified income over qualifying loss. -/
def netEligibleBusinessIncomeAmount (verifiedApplicableVersion : Prop)
    (income qualifyingLoss : Nat) (excess : Nat) : Prop :=
  verifiedApplicableVersion ∧ (excess = income - qualifyingLoss)

/-- I-3, s. 771.2.5.1. Models the net amount using verified components. -/
def netQualifiedBusinessIncomeAmount (verifiedApplicableVersion : Prop)
    (income qualifyingLoss excess : Nat) : Prop :=
  verifiedApplicableVersion ∧ (excess = income - qualifyingLoss)

/-- I-3, s. 771.3. Models the entry facts for the transaction rule. -/
def associatedCorporationPaymentRuleScope (verifiedApplicableVersion : Prop)
    (amountPaidOrPayable byAssociatedCorporationInCoveredYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (amountPaidOrPayable ∧ byAssociatedCorporationInCoveredYear)

/-- I-3, s. 771.4. Models qualifying deductible portion context. -/
def deductiblePortionOfIntercorporatePaymentScope (verifiedApplicableVersion : Prop)
    (paymentCoveredBySection771point3 deductiblePortion : Prop) : Prop :=
  verifiedApplicableVersion ∧ (paymentCoveredBySection771point3 ∧ deductiblePortion)

/-- I-3, s. 771.5. Models one qualifying-year requirement. -/
def qualifiedCorporationFirstYearScope (verifiedApplicableVersion : Prop)
    (meetsVerifiedFirstYearRequirement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (meetsVerifiedFirstYearRequirement)

/-- I-3, s. 771.5.1. Models trigger for deeming consideration. -/
def lateQualifiedCorporationReturnScope (verifiedApplicableVersion : Prop)
    (returnNotFiledWithinPrescribedTime : Prop) : Prop :=
  verifiedApplicableVersion ∧ (returnNotFiledWithinPrescribedTime)

/-- I-3, s. 771.5.2. Models examination and notice obligations. -/
def ministerLateReturnReviewDuty (verifiedApplicableVersion : Prop)
    (filedUnder771point5point1 promptlyExamined penaltyAssessed noticeSent : Prop) : Prop :=
  verifiedApplicableVersion ∧ (filedUnder771point5point1 → promptlyExamined ∧ penaltyAssessed ∧ noticeSent)

/-- I-3, s. 771.6. Models denial once verified facts hold. -/
def qualifiedCorporationDisqualifyingEvent (verifiedApplicableVersion : Prop)
    (verifiedDisqualifyingFactWithinStatutoryPeriod qualifies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedDisqualifyingFactWithinStatutoryPeriod → ¬ qualifies)

/-- I-3, s. 771.7. Models factual continuation threshold. -/
def continuedBusinessQualificationScope (verifiedApplicableVersion : Prop)
    (mainlyContinuationOfEarlierBusinesses : Prop) : Prop :=
  verifiedApplicableVersion ∧ (mainlyContinuationOfEarlierBusinesses)

/-- I-3, s. 771.8.3. Models predicate’s statutory scope. -/
def corporateParagraphHAmountScope (verifiedApplicableVersion : Prop)
    (corporationYear calculationForSection771ParagraphH : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporationYear ∧ calculationForSection771ParagraphH)

/-- I-3, s. 771.8.5. Models the paragraph (j) computation scope. -/
def corporateParagraphJAmountScope (verifiedApplicableVersion : Prop)
    (corporationYear calculationForSection771ParagraphJ : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporationYear ∧ calculationForSection771ParagraphJ)

/-- I-3, s. 771.8.5.1. Models the paragraph (j.1) computation scope. -/
def corporateParagraphJ1AmountScope (verifiedApplicableVersion : Prop)
    (corporationYear calculationForSection771ParagraphJ1 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporationYear ∧ calculationForSection771ParagraphJ1)

/-- I-3, s. 771.11. Models entry to section 771.11 adjustment. -/
def specialCorporateTaxRateScope (verifiedApplicableVersion : Prop)
    (taxComputedUnder771ParagraphEThroughG : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxComputedUnder771ParagraphEThroughG)

/-- I-3, s. 771.12. Models business gateway for exemption status. -/
def exemptCorporationRelevantBusinessScope (verifiedApplicableVersion : Prop)
    (carriesOrMayCarryOnReferencedBusiness : Prop) : Prop :=
  verifiedApplicableVersion ∧ (carriesOrMayCarryOnReferencedBusiness)

/-- I-3, s. 771.13. Models one express disqualification. -/
def bookVIIIExemptCorporationDisqualification (verifiedApplicableVersion : Prop)
    (exemptUnderBookVIII eligibleAsSection771point12ExemptCorporation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (exemptUnderBookVIII → ¬ eligibleAsSection771point12ExemptCorporation)

/-- I-3, s. 771.14. Models one defining condition and exclusion boundary. -/
def ipCommercializationDefinitionScope (verifiedApplicableVersion : Prop)
    (verifiedIncorporationRequirement section771point15Exception : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedIncorporationRequirement ∧ ¬ section771point15Exception)

/-- I-3, s. 771.15. Models statutory consequence for verified exclusion. -/
def ipCommercializationExclusion (verifiedApplicableVersion : Prop)
    (verifiedExcludedCompanyStatus classifiedAsDedicatedToIpCommercialization : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedExcludedCompanyStatus → ¬ classifiedAsDedicatedToIpCommercialization)

/-- I-3, s. 772.2. Models one covered tax definition scope. -/
def foreignBusinessIncomeTaxDefinitionScope (verifiedApplicableVersion : Prop)
    (taxPaidForYear relatesToBusinessesInSpecifiedCountry : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxPaidForYear ∧ relatesToBusinessesInSpecifiedCountry)

/-- I-3, s. 772.2.1. Models the employee-payment gateway. -/
def foreignEmployeeContributionNonbusinessTaxScope (verifiedApplicableVersion : Prop)
    (qualifyingAmountPaidAsEmployee : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingAmountPaidAsEmployee)

/-- I-3, s. 772.3. Models trigger for special last-day tax-year timing. -/
def foreignTaxCreditDeathOrCessationTimingScope (verifiedApplicableVersion : Prop)
    (individualDiesOrCeasesCanadianResidence : Prop) : Prop :=
  verifiedApplicableVersion ∧ (individualDiesOrCeasesCanadianResidence)

/-- I-3, s. 772.4. Models geographical attribution entry gate. -/
def foreignEstablishmentBusinessIncomeScope (verifiedApplicableVersion : Prop)
    (incomeAttributableToForeignEstablishment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (incomeAttributableToForeignEstablishment)

/-- I-3, s. 772.5. Models entry to special deeming. -/
def deductedCapitalGainsAmountsForeignTaxScope (verifiedApplicableVersion : Prop)
    (capitalGainsDeductionUnderListedProvisions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (capitalGainsDeductionUnderListedProvisions)

/-- I-3, s. 772.5.1. Models property, date and expected-transaction gates. -/
def noncapitalAcquisitionForForeignTaxScope (verifiedApplicableVersion : Prop)
    (noncapitalProperty acquiredAfter1998February23 reasonableExpectationCondition : Prop) : Prop :=
  verifiedApplicableVersion ∧ (noncapitalProperty ∧ acquiredAfter1998February23 ∧ reasonableExpectationCondition)

/-- I-3, s. 772.5.1.1. Models exclusion for verified mismatching partnership share cases. -/
def foreignPartnershipTaxExclusion (verifiedApplicableVersion : Prop)
    (taxPaidToForeignGovernment byPartner verifiedMismatchCriteria includedForCredit : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxPaidToForeignGovernment ∧ byPartner ∧ verifiedMismatchCriteria → ¬ includedForCredit)

/-- I-3, s. 772.5.1.2. Models effect of a verified exception. -/
def partnershipLesserShareException (verifiedApplicableVersion : Prop)
    (verifiedStatutoryException attributedLesserShare : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedStatutoryException → ¬ attributedLesserShare)

/-- I-3, s. 772.5.1.3. Models scope of nested partnership rule. -/
def foreignTaxNestedPartnershipScope (verifiedApplicableVersion : Prop)
    (memberOrDeemedPartner acceptableNestedPartnershipRelationships : Prop) : Prop :=
  verifiedApplicableVersion ∧ (memberOrDeemedPartner ∧ acceptableNestedPartnershipRelationships)

/-- I-3, s. 772.5.2. Models property and holding period tests. -/
def shortHoldForeignTaxRestrictionScope (verifiedApplicableVersion : Prop)
    (disposedOfShareOrDebt oneYearOrLessSinceLastAcquisition : Prop) : Prop :=
  verifiedApplicableVersion ∧ (disposedOfShareOrDebt ∧ oneYearOrLessSinceLastAcquisition)

/-- I-3, s. 772.5.3. Models one express excluded category. -/
def capitalPropertyForeignTaxException (verifiedApplicableVersion : Prop)
    (capitalProperty section772point5point2Applies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (capitalProperty → ¬ section772point5point2Applies)

/-- I-3, s. 772.5.4. Models purpose-specific scope. -/
def economicProfitCalculationScope (verifiedApplicableVersion : Prop)
    (calculatingEconomicProfitOrApplyingListedProvisions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (calculatingEconomicProfitOrApplyingListedProvisions)

/-- I-3, s. 772.5.4.1. Models arrangement and period gate. -/
def syntheticDispositionForeignTaxScope (verifiedApplicableVersion : Prop)
    (syntheticDispositionOfOwnedProperty coveredDispositionPeriod : Prop) : Prop :=
  verifiedApplicableVersion ∧ (syntheticDispositionOfOwnedProperty ∧ coveredDispositionPeriod)

/-- I-3, s. 772.5.4.2. Models exclusion given authenticated facts. -/
def syntheticDispositionException (verifiedApplicableVersion : Prop)
    (qualifiesForSyntheticDispositionException section772point5point4point1Applies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifiesForSyntheticDispositionException → ¬ section772point5point4point1Applies)

/-- I-3, s. 772.5.6. Models residence and activity gates. -/
def foreignOilGasTaxpayerScope (verifiedApplicableVersion : Prop)
    (residentCanadaThroughoutYear foreignOilGasBusiness : Prop) : Prop :=
  verifiedApplicableVersion ∧ (residentCanadaThroughoutYear ∧ foreignOilGasBusiness)

/-- I-3, s. 772.6. Models the ordinary individual residence gateway. -/
def individualForeignTaxCreditResidenceGate (verifiedApplicableVersion : Prop)
    (individualQuebecResidentOnLastDay : Prop) : Prop :=
  verifiedApplicableVersion ∧ (individualQuebecResidentOnLastDay)

/-- I-3, s. 772.6.1. Models statutory scope of bank rules. -/
def authorizedForeignBankScope (verifiedApplicableVersion : Prop)
    (authorizedForeignBank applyingEnumeratedProvisions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (authorizedForeignBank ∧ applyingEnumeratedProvisions)

/-- I-3, s. 772.7. Models deduction ceiling given verified amount. -/
def individualForeignNonBusinessTaxCreditCap (verifiedApplicableVersion : Prop)
    (verifiedApplicablePortion credit : Nat) : Prop :=
  verifiedApplicableVersion ∧ (credit ≤ verifiedApplicablePortion)

/-- I-3, s. 772.8. Models residence and establishment gate. -/
def individualForeignBusinessTaxCreditScope (verifiedApplicableVersion : Prop)
    (quebecResidentLastDay foreignBusinessThroughEstablishment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (quebecResidentLastDay ∧ foreignBusinessThroughEstablishment)

/-- I-3, s. 772.9. Models lesser-of ceiling. -/
def individualForeignBusinessCreditLesserOf (verifiedApplicableVersion : Prop)
    (verifiedIncomeProportion verifiedOtherLimit credit : Nat) : Prop :=
  verifiedApplicableVersion ∧ (credit ≤ min verifiedIncomeProportion verifiedOtherLimit)

/-- I-3, s. 772.9.1. Models reference scope. -/
def foreignBusinessProportionSpecifiedScope (verifiedApplicableVersion : Prop)
    (appliesListedForeignCreditCalculations : Prop) : Prop :=
  verifiedApplicableVersion ∧ (appliesListedForeignCreditCalculations)

/-- I-3, s. 772.9.1.1. Models triggering status and entity. -/
def partnershipDeemedDividendForeignTaxScope (verifiedApplicableVersion : Prop)
    (taxableDividendDeemedUnder603point1 relatesToPartnership : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxableDividendDeemedUnder603point1 ∧ relatesToPartnership)

/-- I-3, s. 772.9.2. Models nonresident and covered disposition gateways. -/
def nonresidentPropertyDispositionSpecialScope (verifiedApplicableVersion : Prop)
    (individualNotResidentInCanada coveredLastAcquisitionAndDisposition : Prop) : Prop :=
  verifiedApplicableVersion ∧ (individualNotResidentInCanada ∧ coveredLastAcquisitionAndDisposition)

/-- I-3, s. 772.9.3. Models nonresident gateway to alternative disposition rule. -/
def nonresidentAlternativeDispositionScope (verifiedApplicableVersion : Prop)
    (individualNotResidentInCanada alternativeCoveredAcquisitionAndDisposition : Prop) : Prop :=
  verifiedApplicableVersion ∧ (individualNotResidentInCanada ∧ alternativeCoveredAcquisitionAndDisposition)

/-- I-3, s. 772.9.4. Models calculation scope. -/
def specifiedForeignTaxTotalScope (verifiedApplicableVersion : Prop)
    (computesForeignTaxesUnder772point9point2Or3 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (computesForeignTaxesUnder772point9point2Or3)

/-- I-3, s. 772.10. Models scope of one deeming branch. -/
def foreignBusinessDeductionTreatmentScope (verifiedApplicableVersion : Prop)
    (amountDeductedUnder772point8 forVerifiedCountryYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (amountDeductedUnder772point8 ∧ forVerifiedCountryYear)

/-- I-3, s. 772.11. Models covered international employment gate. -/
def internationalOrganizationEmployeeCreditGate (verifiedApplicableVersion : Prop)
    (employeeOfOrganizationCoveredByReferencedFederalAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (employeeOfOrganizationCoveredByReferencedFederalAct)

/-- I-3, s. 772.12. Models residence and business nexus. -/
def corporateForeignTaxCreditQuebecNexus (verifiedApplicableVersion : Prop)
    (canadianResidentCorporation businessInQuebecDuringYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (canadianResidentCorporation ∧ businessInQuebecDuringYear)

/-- I-3, s. 772.13. Models exclusion under verified conditions. -/
def corporateForeignTaxCreditStatutoryBar (verifiedApplicableVersion : Prop)
    (verifiedLimitationApplies deductionClaimedUnder772point12 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedLimitationApplies → ¬ deductionClaimedUnder772point12)

/-- I-3, s. 772.13.1. Models a definition requirement. -/
def eligibleIndividualForeignCreditResidenceGate (verifiedApplicableVersion : Prop)
    (deemedQuebecResidentThroughoutYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (deemedQuebecResidentThroughoutYear)

/-- I-3, s. 772.13.2. Models additive deduction from verified components. -/
def eligibleIndividualForeignCreditAggregate (verifiedApplicableVersion : Prop)
    (eligibleIndividual : Prop) (verifiedTaxAmounts : List Nat) (deduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (eligibleIndividual ∧ deduction = verifiedTaxAmounts.sum)

/-- I-3, s. 772.13.3. Models the available cap given verified components. -/
def eligibleIndividualForeignCreditPartLimit (verifiedApplicableVersion : Prop)
    (verifiedProportionalCap deduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (deduction ≤ verifiedProportionalCap)

/-- I-3, s. 772.14. Models the common statutory definition source. -/
def designatedBeneficiaryTrustIncorporation (verifiedApplicableVersion : Prop)
    (meetsSection671point5Definition : Prop) : Prop :=
  verifiedApplicableVersion ∧ (meetsSection671point5Definition)

/-- I-3, s. 772.15. Models class and year scope. -/
def designatedBeneficiaryDeductionGate (verifiedApplicableVersion : Prop)
    (beneficiaryUnderDesignatedTrust qualifyingTrustYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (beneficiaryUnderDesignatedTrust ∧ qualifyingTrustYear)

/-- I-3, s. 772.16. Models reported designation entry gate. -/
def designatedTrustReportedAmountScope (verifiedApplicableVersion : Prop)
    (amountDesignatedByTrustInQualifyingReturn : Prop) : Prop :=
  verifiedApplicableVersion ∧ (amountDesignatedByTrustInQualifyingReturn)

/-- I-3, s. 776. Models claimant and timing gateway. -/
def electorPriorYearDeductionScope (verifiedApplicableVersion : Prop)
    (individualElector deductionForQualifyingPrecedingYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (individualElector ∧ deductionForQualifyingPrecedingYear)

/-- I-3, s. 776.1.0.2. Models verified component of qualifying payment. -/
def eligibleSharePaymentDefinitionScope (verifiedApplicableVersion : Prop)
    (paymentMeetsStatutoryShareAcquisitionCondition : Prop) : Prop :=
  verifiedApplicableVersion ∧ (paymentMeetsStatutoryShareAcquisitionCondition)

/-- I-3, s. 776.1.1. Models claimant class and explicit exclusion. -/
def fundShareCreditNotIntermediary (verifiedApplicableVersion : Prop)
    (individual dealerAsIntermediaryOrFirmUnderwriter : Prop) : Prop :=
  verifiedApplicableVersion ∧ (individual ∧ ¬ dealerAsIntermediaryOrFirmUnderwriter)

/-- I-3, s. 776.1.1.1. Models scope of first special purchase-period treatment. -/
def firstSpecialFundSharePurchasePeriodScope (verifiedApplicableVersion : Prop)
    (qualifyingSection776point1point1BShare paidInSpecifiedPeriod : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingSection776point1point1BShare ∧ paidInSpecifiedPeriod)

/-- I-3, s. 776.1.1.2. Models scope of second special purchase-period treatment. -/
def secondSpecialFundSharePurchasePeriodScope (verifiedApplicableVersion : Prop)
    (qualifyingSection776point1point1BShare paidInSpecifiedPeriod : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingSection776point1point1BShare ∧ paidInSpecifiedPeriod)

/-- I-3, s. 776.1.2. Models limitation based on independently established excess. -/
def unusedFundShareDeductionCeiling (verifiedApplicableVersion : Prop)
    (verifiedAvailableExcess deduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (deduction ≤ verifiedAvailableExcess)

/-- I-3, s. 776.1.3. Models 25%, 20%, 15% weighted ceiling before rounding. -/
def fundDeductionWeightedLimit (verifiedApplicableVersion : Prop)
    (amountA amountB amountC deduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (20 * deduction ≤ 5 * amountA + 4 * amountB + 3 * amountC)

/-- I-3, s. 776.1.4. Models exclusion for verified payments. -/
def fundShareDeductionExclusionScope (verifiedApplicableVersion : Prop)
    (paymentWithinVerifiedExcludedShareClass deductionUnderListedSections : Prop) : Prop :=
  verifiedApplicableVersion ∧ (paymentWithinVerifiedExcludedShareClass → ¬ deductionUnderListedSections)

/-- I-3, s. 776.1.4.1. Models consequence once the event and purchase order are verified. -/
def fundSharePurchaseAfterSpecifiedEventBar (verifiedApplicableVersion : Prop)
    (sharePurchasedAfterVerifiedIndividualOrSpouseEvent deductionAllowed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (sharePurchasedAfterVerifiedIndividualOrSpouseEvent → ¬ deductionAllowed)

/-- I-3, s. 776.1.4.2. Models statutory exclusion for a verified acquisition payment. -/
def duplicateShareAmountDeductionRestriction (verifiedApplicableVersion : Prop)
    (verifiedExcludedAcquisitionPayment includedInDeduction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedExcludedAcquisitionPayment → ¬ includedInDeduction)

/-- I-3, s. 776.1.4.2.1. Models the prospective strict income-threshold bar. -/
def post2026FundShareIncomeThresholdBar (verifiedApplicableVersion : Prop)
    (coveredPurchaseAndRelevantPost2026Year : Prop) (baseTaxableIncome threshold : Nat) (allowed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredPurchaseAndRelevantPost2026Year ∧ threshold < baseTaxableIncome → ¬ allowed)

/-- I-3, s. 776.1.4.2.2. Models scope of special base taxable income computation. -/
def nonresidentBaseYearIncomeScope (verifiedApplicableVersion : Prop)
    (notQuebecResidentOnRelevantBaseYearDay : Prop) : Prop :=
  verifiedApplicableVersion ∧ (notQuebecResidentOnRelevantBaseYearDay)

/-- I-3, s. 776.1.4.3. Models direction and timing gateways. -/
def ministerialFundShareInformationDirectionScope (verifiedApplicableVersion : Prop)
    (ministerDirects coveredPaymentOutsideFirst60Days : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerDirects ∧ coveredPaymentOutsideFirst60Days)

/-- I-3, s. 776.1.5. Models attached filing requirement. -/
def fundShareClaimReturnFilingDuty (verifiedApplicableVersion : Prop)
    (availsOfListedShareCredit requiredInformationFiled : Prop) : Prop :=
  verifiedApplicableVersion ∧ (availsOfListedShareCredit → requiredInformationFiled)

/-- I-3, s. 776.1.5.0.1. Models October 1 of the following calendar year given a verified event year. -/
def fundReplacementCompletionDate (verifiedApplicableVersion : Prop)
    (eventCalendarYear completionYear month day : Nat) : Prop :=
  verifiedApplicableVersion ∧ (completionYear = eventCalendarYear + 1 ∧ month = 10 ∧ day = 1)

/-- I-3, s. 776.1.5.0.2. Models entry to replacement-related computation. -/
def redeemedOriginalSharesCalculationScope (verifiedApplicableVersion : Prop)
    (coveredCorporationRedeemsOriginalShares statutoryRedemptionCircumstances : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredCorporationRedeemsOriginalShares ∧ statutoryRedemptionCircumstances)

/-- I-3, s. 776.1.5.0.2.1. Models exact date scope for temporary reading. -/
def temporaryReplacementCompletionWindow (verifiedApplicableVersion : Prop)
    (completionDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (20221231 < completionDate ∧ completionDate < 20270101)

/-- I-3, s. 776.1.5.0.2.2. Models scope of exception for designated year and amount. -/
def temporaryReplacementRuleListedAmountScope (verifiedApplicableVersion : Prop)
    (taxYearAndEligibleAmountMeetSpecifiedConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxYearAndEligibleAmountMeetSpecifiedConditions)

/-- I-3, s. 776.1.5.0.3. Models cessation trigger for acquisition timing. -/
def formerResidentReplacementShareScope (verifiedApplicableVersion : Prop)
    (individualCeasesCanadianResidenceDuringYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (individualCeasesCanadianResidenceDuringYear)

/-- I-3, s. 776.1.5.0.4. Models post-year qualifying interval outer boundary for verified death case. -/
def deceasedReplacementShareSixtyDayWindow (verifiedApplicableVersion : Prop)
    (deceasedIndividual : Prop) (daysAfterTaxYearEnd : Nat) : Prop :=
  verifiedApplicableVersion ∧ (deceasedIndividual ∧ daysAfterTaxYearEnd ≤ 60)

/-- I-3, s. 776.1.5.0.5. Models residence gateway. -/
def survivingSpouseReplacementShareScope (verifiedApplicableVersion : Prop)
    (spouseResidentCanadaImmediatelyBeforeDeath otherStatutoryConditionsMet : Prop) : Prop :=
  verifiedApplicableVersion ∧ (spouseResidentCanadaImmediatelyBeforeDeath ∧ otherStatutoryConditionsMet)

/-- I-3, s. 776.1.5.0.6. Models amount and event conditions. -/
def eligibleRedemptionAmountDefinitionScope (verifiedApplicableVersion : Prop)
    (receivedOnOriginalShareRedemption qualifyingRedemptionCircumstances : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receivedOnOriginalShareRedemption ∧ qualifyingRedemptionCircumstances)

/-- I-3, s. 776.1.5.0.7. Models entry to the alternate replacement rule. -/
def alternativeRedeemedOriginalSharesCalculationScope (verifiedApplicableVersion : Prop)
    (coveredCorporationRedeemsOriginalShares statutoryRedemptionCircumstances : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredCorporationRedeemsOriginalShares ∧ statutoryRedemptionCircumstances)

/-- I-3, s. 776.1.5.0.8. Models the alternative cessation trigger. -/
def formerResidentAlternativeReplacementShareScope (verifiedApplicableVersion : Prop)
    (ceasedCanadianResidenceInYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ceasedCanadianResidenceInYear)

/-- I-3, s. 776.1.5.0.9. Models outer limit for the post-year branch. -/
def alternativeDeceasedReplacementShareSixtyDayWindow (verifiedApplicableVersion : Prop)
    (deathInYear : Prop) (daysAfterYearEnd : Nat) : Prop :=
  verifiedApplicableVersion ∧ (deathInYear ∧ daysAfterYearEnd ≤ 60)

/-- I-3, s. 776.1.5.0.10. Models residence gateway. -/
def alternativeSurvivingSpouseReplacementShareScope (verifiedApplicableVersion : Prop)
    (spouseResidentCanadaImmediatelyBeforeDeath otherStatutoryConditionsMet : Prop) : Prop :=
  verifiedApplicableVersion ∧ (spouseResidentCanadaImmediatelyBeforeDeath ∧ otherStatutoryConditionsMet)

/-- I-3, s. 776.1.5.0.10.1. Models the first period using verified YYYYMMDD dates. -/
def firstHistoricalAcquisitionPeriod (verifiedApplicableVersion : Prop)
    (date : Nat) : Prop :=
  verifiedApplicableVersion ∧ (20060324 ≤ date ∧ date ≤ 20070228)

/-- I-3, s. 776.1.5.0.11. Models basic claimant conditions. -/
def ordinaryAlternativeShareClaimantScope (verifiedApplicableVersion : Prop)
    (individualNotTrust residentQuebecOnDecember31 nonExcludedDealer : Prop) : Prop :=
  verifiedApplicableVersion ∧ (individualNotTrust ∧ residentQuebecOnDecember31 ∧ nonExcludedDealer)

/-- I-3, s. 776.1.5.0.13. Models restriction when verified payment is excluded. -/
def alternativeSharePaymentDoubleClaimExclusion (verifiedApplicableVersion : Prop)
    (coveredAlreadyClaimedAmount deductionUnderAlternativeSection : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredAlreadyClaimedAmount → ¬ deductionUnderAlternativeSection)

/-- I-3, s. 776.1.5.0.14. Models attachment obligation. -/
def alternativeShareElectionReturnAttachment (verifiedApplicableVersion : Prop)
    (validElectionUnderSection enclosedRequiredDocument : Prop) : Prop :=
  verifiedApplicableVersion ∧ (validElectionUnderSection → enclosedRequiredDocument)

/-- I-3, s. 776.1.5.0.15. Models special payment definition gate. -/
def classAFundSharePaymentScope (verifiedApplicableVersion : Prop)
    (classAShareOfQualifyingCorporation paymentMeetsStatutoryCriteria : Prop) : Prop :=
  verifiedApplicableVersion ∧ (classAShareOfQualifyingCorporation ∧ paymentMeetsStatutoryCriteria)

/-- I-3, s. 776.1.5.0.15.1. Models allowed conversion-period start year and date. -/
def conversionPeriodStartYear (verifiedApplicableVersion : Prop)
    (startsMarch1 : Prop) (startYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (startsMarch1 ∧ 2017 < startYear ∧ startYear < 2023)

/-- I-3, s. 776.1.5.0.15.2. Models claimant and residence conditions. -/
def firstConversionCreditClaimantScope (verifiedApplicableVersion : Prop)
    (individualNotTrust quebecResidentDecember31 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (individualNotTrust ∧ quebecResidentDecember31)

/-- I-3, s. 776.1.5.0.15.3. Models effect for verified excluded amounts. -/
def firstConversionCreditBar (verifiedApplicableVersion : Prop)
    (verifiedBarApplies deductionUnderFirstConversionCredit : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedBarApplies → ¬ deductionUnderFirstConversionCredit)

/-- I-3, s. 776.1.5.0.15.4. Models claimant and residence conditions. -/
def secondConversionCreditClaimantScope (verifiedApplicableVersion : Prop)
    (individualNotTrust quebecResidentDecember31 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (individualNotTrust ∧ quebecResidentDecember31)

/-- I-3, s. 776.1.5.0.15.5. Models effect for verified excluded amounts. -/
def secondConversionCreditBar (verifiedApplicableVersion : Prop)
    (verifiedBarApplies deductionUnderSecondConversionCredit : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedBarApplies → ¬ deductionUnderSecondConversionCredit)

/-- I-3, s. 776.1.5.0.15.6. Models starting day and year condition. -/
def classCAcquisitionPeriodStartYear (verifiedApplicableVersion : Prop)
    (startsMarch1 : Prop) (startYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (startsMarch1 ∧ 2024 < startYear)

/-- I-3, s. 776.1.5.0.15.7. Models ordinary claimant and residency gateway. -/
def classCShareCreditClaimantScope (verifiedApplicableVersion : Prop)
    (individualNotTrust residentQuebecDecember31 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (individualNotTrust ∧ residentQuebecDecember31)

/-- I-3, s. 776.1.5.0.15.8. Models consequence for verified excluded payment. -/
def classCShareCreditBar (verifiedApplicableVersion : Prop)
    (verifiedPaymentExclusion deductionUnderClassCRule : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedPaymentExclusion → ¬ deductionUnderClassCRule)

/-- I-3, s. 776.1.5.0.15.9. Models basic acquisition payment scope. -/
def classCFundSharePaymentScope (verifiedApplicableVersion : Prop)
    (classCShareOfQualifyingCorporation coveredPayment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (classCShareOfQualifyingCorporation ∧ coveredPayment)

/-- I-3, s. 776.1.5.0.16. Models type and location of duties. -/
def regionalEmploymentDefinitionScope (verifiedApplicableVersion : Prop)
    (officeOrEmployment dutiesOrdinarilyInCoveredRegion : Prop) : Prop :=
  verifiedApplicableVersion ∧ (officeOrEmployment ∧ dutiesOrdinarilyInCoveredRegion)

/-- I-3, s. 776.1.5.0.17. Models claimant and year eligibility gates. -/
def eligibleRegionEmploymentCreditScope (verifiedApplicableVersion : Prop)
    (eligibleIndividual inApplicableTaxationYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (eligibleIndividual ∧ inApplicableTaxationYear)

/-- I-3, s. 776.1.5.0.18. Models geographical and receipt gateway. -/
def departureFromEligibleRegionEmploymentScope (verifiedApplicableVersion : Prop)
    (quebecResidentOutsideEligibleRegionAtYearEnd receivedQualifyingAmounts : Prop) : Prop :=
  verifiedApplicableVersion ∧ (quebecResidentOutsideEligibleRegionAtYearEnd ∧ receivedQualifyingAmounts)

/-- I-3, s. 776.1.5.0.19. Models multiple return context. -/
def separateReturnRegionalCreditScope (verifiedApplicableVersion : Prop)
    (separateFiscalReturnUnderEnumeratedSection anotherFiscalReturn : Prop) : Prop :=
  verifiedApplicableVersion ∧ (separateFiscalReturnUnderEnumeratedSection ∧ anotherFiscalReturn)

/-- I-3, s. 776.1.6. Models claim ceiling under independently verified limits. -/
def claimedTaxDeductionCap (verifiedApplicableVersion : Prop)
    (verifiedMaximum claimedAmount : Nat) : Prop :=
  verifiedApplicableVersion ∧ (claimedAmount ≤ verifiedMaximum)

/-- I-3, s. 776.1.7. Models temporal and relational scope of definition. -/
def specialistEligibilityPeriodScope (verifiedApplicableVersion : Prop)
    (portionOfTaxYear eligibleIndividualInRelationToCorporation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (portionOfTaxYear ∧ eligibleIndividualInRelationToCorporation)

/-- I-3, s. 776.1.8. Models employment and year-end gateways. -/
def eligibleSpecialistCorporateCreditScope (verifiedApplicableVersion : Prop)
    (corporationEmploysEligibleSpecialist yearEndsAfter2006March23 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporationEmploysEligibleSpecialist ∧ yearEndsAfter2006March23)

/-- I-3, s. 776.1.9. Models claim scope before applying title. -/
def specialistCreditUnusedPortionScope (verifiedApplicableVersion : Prop)
    (corporationClaimsVerifiedUnusedPortion : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporationClaimsVerifiedUnusedPortion)

/-- I-3, s. 776.1.10. Models ordering requirement. -/
def specialistCreditPriorUsesFirst (verifiedApplicableVersion : Prop)
    (claimsUnusedAmount allPriorDeductibleUnusedPortionsDeducted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (claimsUnusedAmount → allPriorDeductibleUnusedPortionsDeducted)

/-- I-3, s. 776.1.11. Models administrative change trigger. -/
def specialistQualificationReplacementScope (verifiedApplicableVersion : Prop)
    (financeMinisterReplacesOrRevokesCoveredDocument : Prop) : Prop :=
  verifiedApplicableVersion ∧ (financeMinisterReplacesOrRevokesCoveredDocument)

/-- I-3, s. 776.1.12. Models change-of-control applicability gateway. -/
def firstSpecialistChangeOfControlRestrictionScope (verifiedApplicableVersion : Prop)
    (corporateControlAcquired targetedUnusedCreditClaim : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporateControlAcquired ∧ targetedUnusedCreditClaim)

/-- I-3, s. 776.1.13. Models change-of-control applicability gateway. -/
def secondSpecialistChangeOfControlRestrictionScope (verifiedApplicableVersion : Prop)
    (corporateControlAcquired targetedUnusedCreditClaim : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporateControlAcquired ∧ targetedUnusedCreditClaim)

/-- I-3, s. 776.1.14. Models applicability context of the unused-credit adjustment. -/
def specialistUnusedCreditAdjustmentScope (verifiedApplicableVersion : Prop)
    (computesSection776point1point9Amount verifiedRelevantAdjustment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (computesSection776point1point9Amount ∧ verifiedRelevantAdjustment)

/-- I-3, s. 776.1.15. Models context of wage-based adjustment. -/
def specialistUnusedCreditWageAdjustmentScope (verifiedApplicableVersion : Prop)
    (computesSpecialistCreditCarryover coveredWageAdjustment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (computesSpecialistCreditCarryover ∧ coveredWageAdjustment)

/-- I-3, s. 776.1.16. Models application to attributable earlier wages. -/
def priorQualifiedWageAttributionScope (verifiedApplicableVersion : Prop)
    (amountAttributableToQualifiedWagesPaidInPrecedingYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (amountAttributableToQualifiedWagesPaidInPrecedingYear)

/-- I-3, s. 776.1.17. Models entry to coordination with earlier deductions. -/
def specialistEarlierDeductionCoordinationScope (verifiedApplicableVersion : Prop)
    (amountDeductedUnderTitleInPrecedingYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (amountDeductedUnderTitleInPrecedingYear)

/-- I-3, s. 776.1.18. Models incorporated provisions. -/
def specialistProceduralCrossReferences (verifiedApplicableVersion : Prop)
    (specialistCreditTitle appliesSpecificCrossReferencesWithModifications : Prop) : Prop :=
  verifiedApplicableVersion ∧ (specialistCreditTitle → appliesSpecificCrossReferencesWithModifications)

/-- I-3, s. 776.1.18.1. Models the assistance-definition reference for Division II.6.0.1.2. -/
def labourCreditFirstGovernmentAssistanceDefinition (verifiedApplicableVersion : Prop)
    (coveredAssistanceUnderReferencedDefinition classifiedGovernmentAssistance : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredAssistanceUnderReferencedDefinition → classifiedGovernmentAssistance)

/-- I-3, s. 776.1.18.2. Models qualifying corporate status for Division II.6.0.1.2. -/
def labourCreditFirstQualifiedCorporationScope (verifiedApplicableVersion : Prop)
    (qualifiedCorporationUnderReferencedDivision eligibleTaxYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifiedCorporationUnderReferencedDivision ∧ eligibleTaxYear)

/-- I-3, s. 776.1.18.3. Models entry to the unused-portion deduction in section 776.1.18.3. -/
def labourCreditFirstUnusedPortionClaimScope (verifiedApplicableVersion : Prop)
    (verifiedUnusedPortion validCarryoverYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedUnusedPortion ∧ validCarryoverYear)

/-- I-3, s. 776.1.18.4. Models older amounts first and the net-unused amount cap. -/
def labourCreditFirstUnusedPortionOrdering (verifiedApplicableVersion : Prop)
    (claimsUnusedPortion allDeductiblePriorPortionsAlreadyDeducted : Prop) (unused previousAmounts claimed : Nat) : Prop :=
  verifiedApplicableVersion ∧ (claimsUnusedPortion → allDeductiblePriorPortionsAlreadyDeducted ∧ claimed ≤ unused - previousAmounts)

/-- I-3, s. 776.1.18.5. Models reduction of verified available carryover. -/
def labourCreditFirstReducedUnusedPortions (verifiedApplicableVersion : Prop)
    (verifiedCoveredAdjustment : Prop) (initialUnused verifiedReduction adjustedUnused : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedCoveredAdjustment → adjustedUnused = initialUnused - verifiedReduction)

/-- I-3, s. 776.1.18.6. Models addition to unused carryover. -/
def labourCreditFirstIncreasedUnusedPortions (verifiedApplicableVersion : Prop)
    (verifiedCoveredRepaymentAdjustment : Prop) (initialUnused verifiedIncrease adjustedUnused : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedCoveredRepaymentAdjustment → adjustedUnused = initialUnused + verifiedIncrease)

/-- I-3, s. 776.1.18.7. Models consequence for a verified deemed-repayment case. -/
def labourCreditFirstDeemedRepayment (verifiedApplicableVersion : Prop)
    (verifiedStatutoryNonReceiptOrOtherConditions deemedRepaidUnderLegalObligation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedStatutoryNonReceiptOrOtherConditions → deemedRepaidUnderLegalObligation)

/-- I-3, s. 776.1.18.8. Models receipt date in each balance-due-day branch. -/
def labourCreditFirstReceiptBalanceDueDay (verifiedApplicableVersion : Prop)
    (laterExpenseYear : Bool) (claimYearBalanceDueDay expenseYearBalanceDueDay deemedReceiptDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (deemedReceiptDay = (if laterExpenseYear then expenseYearBalanceDueDay else claimYearBalanceDueDay))

/-- I-3, s. 776.1.18.9. Models the assistance-definition reference for Division II.6.0.1.3. -/
def labourCreditSecondGovernmentAssistanceDefinition (verifiedApplicableVersion : Prop)
    (coveredAssistanceUnderReferencedDefinition classifiedGovernmentAssistance : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredAssistanceUnderReferencedDefinition → classifiedGovernmentAssistance)

/-- I-3, s. 776.1.18.10. Models qualifying corporate status for Division II.6.0.1.3. -/
def labourCreditSecondQualifiedCorporationScope (verifiedApplicableVersion : Prop)
    (qualifiedCorporationUnderReferencedDivision eligibleTaxYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifiedCorporationUnderReferencedDivision ∧ eligibleTaxYear)

/-- I-3, s. 776.1.18.11. Models entry to the unused-portion deduction in section 776.1.18.11. -/
def labourCreditSecondUnusedPortionClaimScope (verifiedApplicableVersion : Prop)
    (verifiedUnusedPortion validCarryoverYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedUnusedPortion ∧ validCarryoverYear)

/-- I-3, s. 776.1.18.12. Models older amounts first and the net-unused amount cap. -/
def labourCreditSecondUnusedPortionOrdering (verifiedApplicableVersion : Prop)
    (claimsUnusedPortion allDeductiblePriorPortionsAlreadyDeducted : Prop) (unused previousAmounts claimed : Nat) : Prop :=
  verifiedApplicableVersion ∧ (claimsUnusedPortion → allDeductiblePriorPortionsAlreadyDeducted ∧ claimed ≤ unused - previousAmounts)

/-- I-3, s. 776.1.18.13. Models reduction of verified available carryover. -/
def labourCreditSecondReducedUnusedPortions (verifiedApplicableVersion : Prop)
    (verifiedCoveredAdjustment : Prop) (initialUnused verifiedReduction adjustedUnused : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedCoveredAdjustment → adjustedUnused = initialUnused - verifiedReduction)

/-- I-3, s. 776.1.18.14. Models addition to unused carryover. -/
def labourCreditSecondIncreasedUnusedPortions (verifiedApplicableVersion : Prop)
    (verifiedCoveredRepaymentAdjustment : Prop) (initialUnused verifiedIncrease adjustedUnused : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedCoveredRepaymentAdjustment → adjustedUnused = initialUnused + verifiedIncrease)

/-- I-3, s. 776.1.18.15. Models consequence for a verified deemed-repayment case. -/
def labourCreditSecondDeemedRepayment (verifiedApplicableVersion : Prop)
    (verifiedStatutoryNonReceiptOrOtherConditions deemedRepaidUnderLegalObligation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedStatutoryNonReceiptOrOtherConditions → deemedRepaidUnderLegalObligation)

/-- I-3, s. 776.1.18.16. Models receipt date in each balance-due-day branch. -/
def labourCreditSecondReceiptBalanceDueDay (verifiedApplicableVersion : Prop)
    (laterExpenseYear : Bool) (claimYearBalanceDueDay expenseYearBalanceDueDay deemedReceiptDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (deemedReceiptDay = (if laterExpenseYear then expenseYearBalanceDueDay else claimYearBalanceDueDay))

end QuebecLaw.TaxationAct.Provisions3611To3810
