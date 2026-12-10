import Std

namespace QuebecLaw.TaxationAct.Provisions2861To3010

/-- I-3, s. 726.4.9. Models the deduction ceiling for a verified individual and year-end base. -/
def quebecExplorationDeductionLimit (verifiedApplicableVersion : Prop)
    (yearEndExplorationBase deduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (deduction ≤ yearEndExplorationBase)

/-- I-3, s. 726.4.10. Models net base given verified statutory aggregates. -/
def quebecExplorationBaseNet (verifiedApplicableVersion : Prop)
    (verifiedEligibleAggregate verifiedReduction explorationBase : Nat) : Prop :=
  verifiedApplicableVersion ∧ (explorationBase = verifiedEligibleAggregate - verifiedReduction)

/-- I-3, s. 726.4.10.1. Models the 25% substitution after the statutory cutoff in the verified applicable branch. -/
def ordinaryExplorationRateAfter19920514 (verifiedApplicableVersion : Prop)
    (coveredExpense nonGrandfatheredAndNoLaterOverride : Prop) (expenseDate rateBasisPoints : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredExpense ∧ nonGrandfatheredAndNoLaterOverride ∧ 19920514 < expenseDate → rateBasisPoints = 2500)

/-- I-3, s. 726.4.10.2. Models the 10.42% substitution after the statutory cutoff in the verified applicable branch. -/
def ordinaryExplorationRateAfter20030612 (verifiedApplicableVersion : Prop)
    (coveredExpense nonGrandfatheredAndNoLaterOverride : Prop) (expenseDate rateBasisPoints : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredExpense ∧ nonGrandfatheredAndNoLaterOverride ∧ 20030612 < expenseDate → rateBasisPoints = 1042)

/-- I-3, s. 726.4.10.3. Models the 25% substitution after the statutory cutoff in the verified applicable branch. -/
def ordinaryExplorationRateAfter20040330 (verifiedApplicableVersion : Prop)
    (coveredExpense nonGrandfatheredAndNoLaterOverride : Prop) (expenseDate rateBasisPoints : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredExpense ∧ nonGrandfatheredAndNoLaterOverride ∧ 20040330 < expenseDate → rateBasisPoints = 2500)

/-- I-3, s. 726.4.10.4. Models the 10% substitution after the statutory cutoff in the verified applicable branch. -/
def ordinaryExplorationRateAfter20140604 (verifiedApplicableVersion : Prop)
    (coveredExpense nonGrandfatheredAndNoLaterOverride : Prop) (expenseDate rateBasisPoints : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredExpense ∧ nonGrandfatheredAndNoLaterOverride ∧ 20140604 < expenseDate → rateBasisPoints = 1000)

/-- I-3, s. 726.4.10.5. Models the 0% substitution after the statutory cutoff in the verified applicable branch. -/
def ordinaryExplorationRateAfter20250325 (verifiedApplicableVersion : Prop)
    (coveredExpense nonGrandfatheredAndNoLaterOverride : Prop) (expenseDate rateBasisPoints : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredExpense ∧ nonGrandfatheredAndNoLaterOverride ∧ 20250325 < expenseDate → rateBasisPoints = 0)

/-- I-3, s. 726.4.11. Models additive reduction from verified statutory amounts. -/
def quebecExplorationBaseReductionAggregate (verifiedApplicableVersion : Prop)
    (verifiedAmounts : List Nat) (reduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (reduction = verifiedAmounts.sum)

/-- I-3, s. 726.4.11.1. Models the 25% corresponding reduction rate for verified linked consideration. -/
def ordinaryExplorationOffsetRateBranch1 (verifiedApplicableVersion : Prop)
    (verifiedConsiderationAttributableToExpenseUnderMatchingRateSection : Prop) (rateBasisPoints : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedConsiderationAttributableToExpenseUnderMatchingRateSection → rateBasisPoints = 2500)

/-- I-3, s. 726.4.11.2. Models the 10.42% corresponding reduction rate for verified linked consideration. -/
def ordinaryExplorationOffsetRateBranch2 (verifiedApplicableVersion : Prop)
    (verifiedConsiderationAttributableToExpenseUnderMatchingRateSection : Prop) (rateBasisPoints : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedConsiderationAttributableToExpenseUnderMatchingRateSection → rateBasisPoints = 1042)

/-- I-3, s. 726.4.11.3. Models the 25% corresponding reduction rate for verified linked consideration. -/
def ordinaryExplorationOffsetRateBranch3 (verifiedApplicableVersion : Prop)
    (verifiedConsiderationAttributableToExpenseUnderMatchingRateSection : Prop) (rateBasisPoints : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedConsiderationAttributableToExpenseUnderMatchingRateSection → rateBasisPoints = 2500)

/-- I-3, s. 726.4.11.4. Models the 10% corresponding reduction rate for verified linked consideration. -/
def ordinaryExplorationOffsetRateBranch4 (verifiedApplicableVersion : Prop)
    (verifiedConsiderationAttributableToExpenseUnderMatchingRateSection : Prop) (rateBasisPoints : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedConsiderationAttributableToExpenseUnderMatchingRateSection → rateBasisPoints = 1000)

/-- I-3, s. 726.4.12. Models one exclusion from expenses. -/
def quebecExplorationOverheadExcluded (verifiedApplicableVersion : Prop)
    (canadianExplorationDevelopmentOverhead includedInCoveredExpenses : Prop) : Prop :=
  verifiedApplicableVersion ∧ (canadianExplorationDevelopmentOverhead → ¬ includedInCoveredExpenses)

/-- I-3, s. 726.4.13. Models the assistance adjustment gateway. -/
def laterExplorationAssistanceAdjustmentScope (verifiedApplicableVersion : Prop)
    (expensePreviouslyAggregated laterEntitlementToQualifyingAssistance : Prop) : Prop :=
  verifiedApplicableVersion ∧ (expensePreviouslyAggregated ∧ laterEntitlementToQualifyingAssistance)

/-- I-3, s. 726.4.14. Models the principal activity condition. -/
def quebecQualifiedExplorationPartnershipActivity (verifiedApplicableVersion : Prop)
    (activitiesPrimarilyQualifyingExplorationOrDevelopment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (activitiesPrimarilyQualifyingExplorationOrDevelopment)

/-- I-3, s. 726.4.15. Models the principal activity condition. -/
def quebecQualifiedExplorationCorporationActivity (verifiedApplicableVersion : Prop)
    (activitiesPrimarilyQualifyingExplorationOrDevelopment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (activitiesPrimarilyQualifyingExplorationOrDevelopment)

/-- I-3, s. 726.4.16. Models the reasonable commercial quantity condition. -/
def explorationOperationCommercialQuantity (verifiedApplicableVersion : Prop)
    (mineralResourceOrOilGasWellOperation reasonableCommercialQuantities : Prop) : Prop :=
  verifiedApplicableVersion ∧ (mineralResourceOrOilGasWellOperation ∧ reasonableCommercialQuantities)

/-- I-3, s. 726.4.17. Models the gateway for attributed expense treatment. -/
def explorationPartnershipExpenseDeemingScope (verifiedApplicableVersion : Prop)
    (partnerDeemedIncurredCanadianExplorationExpenseUnder359D : Prop) : Prop :=
  verifiedApplicableVersion ∧ (partnerDeemedIncurredCanadianExplorationExpenseUnder359D)

/-- I-3, s. 726.4.17.1. Models deduction ceiling for a verified individual. -/
def surfaceExplorationDeductionCap (verifiedApplicableVersion : Prop)
    (verifiedYearEndExplorationBase deduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (deduction ≤ verifiedYearEndExplorationBase)

/-- I-3, s. 726.4.17.2. Models base net of independently verified statutory reduction. -/
def surfaceExplorationBaseNet (verifiedApplicableVersion : Prop)
    (verifiedSurfaceExpenseAmount applicableReduction explorationBase : Nat) : Prop :=
  verifiedApplicableVersion ∧ (explorationBase = verifiedSurfaceExpenseAmount - applicableReduction)

/-- I-3, s. 726.4.17.2.1. Models the 50% substitution after the statutory cutoff in the verified applicable branch. -/
def surfaceExplorationRateAfter19920514 (verifiedApplicableVersion : Prop)
    (coveredExpense nonGrandfatheredAndNoLaterOverride : Prop) (expenseDate rateBasisPoints : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredExpense ∧ nonGrandfatheredAndNoLaterOverride ∧ 19920514 < expenseDate → rateBasisPoints = 5000)

/-- I-3, s. 726.4.17.2.2. Models the 20.83% substitution after the statutory cutoff in the verified applicable branch. -/
def surfaceExplorationRateAfter20030612 (verifiedApplicableVersion : Prop)
    (coveredExpense nonGrandfatheredAndNoLaterOverride : Prop) (expenseDate rateBasisPoints : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredExpense ∧ nonGrandfatheredAndNoLaterOverride ∧ 20030612 < expenseDate → rateBasisPoints = 2083)

/-- I-3, s. 726.4.17.2.3. Models the 25% substitution after the statutory cutoff in the verified applicable branch. -/
def surfaceExplorationRateAfter20040330 (verifiedApplicableVersion : Prop)
    (coveredExpense nonGrandfatheredAndNoLaterOverride : Prop) (expenseDate rateBasisPoints : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredExpense ∧ nonGrandfatheredAndNoLaterOverride ∧ 20040330 < expenseDate → rateBasisPoints = 2500)

/-- I-3, s. 726.4.17.2.4. Models the 10% substitution after the statutory cutoff in the verified applicable branch. -/
def surfaceExplorationRateAfter20140604 (verifiedApplicableVersion : Prop)
    (coveredExpense nonGrandfatheredAndNoLaterOverride : Prop) (expenseDate rateBasisPoints : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredExpense ∧ nonGrandfatheredAndNoLaterOverride ∧ 20140604 < expenseDate → rateBasisPoints = 1000)

/-- I-3, s. 726.4.17.2.5. Models the 0% substitution after the statutory cutoff in the verified applicable branch. -/
def surfaceExplorationRateAfter20250325 (verifiedApplicableVersion : Prop)
    (coveredExpense nonGrandfatheredAndNoLaterOverride : Prop) (expenseDate rateBasisPoints : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredExpense ∧ nonGrandfatheredAndNoLaterOverride ∧ 20250325 < expenseDate → rateBasisPoints = 0)

/-- I-3, s. 726.4.17.3. Models aggregation of independently verified offsets. -/
def surfaceExplorationBaseReductionAggregate (verifiedApplicableVersion : Prop)
    (verifiedAmounts : List Nat) (reduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (reduction = verifiedAmounts.sum)

/-- I-3, s. 726.4.17.3.1. Models the 50% corresponding reduction rate for verified linked consideration. -/
def surfaceExplorationOffsetRateBranch1 (verifiedApplicableVersion : Prop)
    (verifiedConsiderationAttributableToExpenseUnderMatchingRateSection : Prop) (rateBasisPoints : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedConsiderationAttributableToExpenseUnderMatchingRateSection → rateBasisPoints = 5000)

/-- I-3, s. 726.4.17.3.2. Models the 20.83% corresponding reduction rate for verified linked consideration. -/
def surfaceExplorationOffsetRateBranch2 (verifiedApplicableVersion : Prop)
    (verifiedConsiderationAttributableToExpenseUnderMatchingRateSection : Prop) (rateBasisPoints : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedConsiderationAttributableToExpenseUnderMatchingRateSection → rateBasisPoints = 2083)

/-- I-3, s. 726.4.17.3.3. Models the 25% corresponding reduction rate for verified linked consideration. -/
def surfaceExplorationOffsetRateBranch3 (verifiedApplicableVersion : Prop)
    (verifiedConsiderationAttributableToExpenseUnderMatchingRateSection : Prop) (rateBasisPoints : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedConsiderationAttributableToExpenseUnderMatchingRateSection → rateBasisPoints = 2500)

/-- I-3, s. 726.4.17.3.4. Models the 10% corresponding reduction rate for verified linked consideration. -/
def surfaceExplorationOffsetRateBranch4 (verifiedApplicableVersion : Prop)
    (verifiedConsiderationAttributableToExpenseUnderMatchingRateSection : Prop) (rateBasisPoints : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedConsiderationAttributableToExpenseUnderMatchingRateSection → rateBasisPoints = 1000)

/-- I-3, s. 726.4.17.4. Models one excluded class. -/
def surfaceExplorationOverheadExcluded (verifiedApplicableVersion : Prop)
    (canadianExplorationDevelopmentOverhead includedInCoveredExpenses : Prop) : Prop :=
  verifiedApplicableVersion ∧ (canadianExplorationDevelopmentOverhead → ¬ includedInCoveredExpenses)

/-- I-3, s. 726.4.17.5. Models gateway to later reduction adjustment. -/
def surfaceExplorationAssistanceAdjustmentScope (verifiedApplicableVersion : Prop)
    (expenseAlreadyInBase laterEntitlementToQualifyingAssistance : Prop) : Prop :=
  verifiedApplicableVersion ∧ (expenseAlreadyInBase ∧ laterEntitlementToQualifyingAssistance)

/-- I-3, s. 726.4.17.6. Models principal activity for qualifying partnerships. -/
def surfaceExplorationPartnershipActivityGate (verifiedApplicableVersion : Prop)
    (activitiesPrimarilyQualifyingExplorationOrDevelopment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (activitiesPrimarilyQualifyingExplorationOrDevelopment)

/-- I-3, s. 726.4.17.7. Models principal activity for qualifying corporations. -/
def surfaceExplorationCorporationActivityGate (verifiedApplicableVersion : Prop)
    (activitiesPrimarilyQualifyingExplorationOrDevelopment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (activitiesPrimarilyQualifyingExplorationOrDevelopment)

/-- I-3, s. 726.4.17.8. Models the reasonable commercial quantity condition. -/
def surfaceExplorationOperationCommercialQuantity (verifiedApplicableVersion : Prop)
    (mineralResourceOrOilGasWellOperation reasonableCommercialQuantities : Prop) : Prop :=
  verifiedApplicableVersion ∧ (mineralResourceOrOilGasWellOperation ∧ reasonableCommercialQuantities)

/-- I-3, s. 726.4.17.9. Models entry to deemed partner expense treatment. -/
def surfaceExplorationPartnerExpenseTreatmentScope (verifiedApplicableVersion : Prop)
    (deemedIncurredUnder359D : Prop) : Prop :=
  verifiedApplicableVersion ∧ (deemedIncurredUnder359D)

/-- I-3, s. 726.4.17.10. Models individual deduction ceiling. -/
def issueExpensesDeductionCap (verifiedApplicableVersion : Prop)
    (verifiedYearEndIssueBase deduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (deduction ≤ verifiedYearEndIssueBase)

/-- I-3, s. 726.4.17.11. Models net issue expense basis. -/
def issueExpensesBaseNet (verifiedApplicableVersion : Prop)
    (verifiedIssueExpenseAggregate verifiedReduction base : Nat) : Prop :=
  verifiedApplicableVersion ∧ (base = verifiedIssueExpenseAggregate - verifiedReduction)

/-- I-3, s. 726.4.17.12. Models core public issue gate. -/
def corporatePublicIssueRenunciationScope (verifiedApplicableVersion : Prop)
    (corporationPublicShareIssue validProspectusReceiptOrExemption : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporationPublicShareIssue ∧ validProspectusReceiptOrExemption)

/-- I-3, s. 726.4.17.12.1. Models the 12% substitution for verified nongrandfathered issues. -/
def corporatePublicIssueReducedRate (verifiedApplicableVersion : Prop)
    (verifiedSection726point4point17point12Issue grandfathered : Prop) (issueDate rateBasisPoints : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedSection726point4point17point12Issue ∧ ¬ grandfathered ∧ 20140604 < issueDate → rateBasisPoints = 1200)

/-- I-3, s. 726.4.17.13. Models primary partnership issue gateway. -/
def partnershipPublicIssueRenunciationScope (verifiedApplicableVersion : Prop)
    (publicIssueOfPartnershipInterests validProspectusReceiptOrExemption : Prop) : Prop :=
  verifiedApplicableVersion ∧ (publicIssueOfPartnershipInterests ∧ validProspectusReceiptOrExemption)

/-- I-3, s. 726.4.17.13.1. Models the 12% substitution for verified nongrandfathered issues. -/
def partnershipPublicIssueReducedRate (verifiedApplicableVersion : Prop)
    (verifiedSection726point4point17point13Issue grandfathered : Prop) (issueDate rateBasisPoints : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedSection726point4point17point13Issue ∧ ¬ grandfathered ∧ 20140604 < issueDate → rateBasisPoints = 1200)

/-- I-3, s. 726.4.17.14. Models the permitted expense condition. -/
def issueRenunciationOnlyDeductibleExpenses (verifiedApplicableVersion : Prop)
    (renouncesIssueExpense otherwiseDeductibleUnder147WithModifications : Prop) : Prop :=
  verifiedApplicableVersion ∧ (renouncesIssueExpense → otherwiseDeductibleUnder147WithModifications)

/-- I-3, s. 726.4.17.15. Models the triggering event for issuer reporting. -/
def issuerReportingScope (verifiedApplicableVersion : Prop)
    (renunciationUnderCorporateOrPartnershipIssueSection : Prop) : Prop :=
  verifiedApplicableVersion ∧ (renunciationUnderCorporateOrPartnershipIssueSection)

/-- I-3, s. 726.4.17.17. Models the threshold for renunciation adjustment. -/
def excessOrPrematureRenunciationScope (verifiedApplicableVersion : Prop)
    (claimedIssueRenunciation exceedsLegalAmountOrPrematureInputs : Prop) : Prop :=
  verifiedApplicableVersion ∧ (claimedIssueRenunciation ∧ exceedsLegalAmountOrPrematureInputs)

/-- I-3, s. 726.4.17.18. Models one of the two geographical branches. -/
def northernmostQuebecExplorationZoneBranch (verifiedApplicableVersion : Prop)
    (inQuebec northOf55thParallel inNorthernExplorationZone : Prop) : Prop :=
  verifiedApplicableVersion ∧ (inQuebec ∧ northOf55thParallel → inNorthernExplorationZone)

/-- I-3, s. 726.4.17.18.1. Models the ordinary associated corporate group concept. -/
def associatedGroupMembershipAtTime (verifiedApplicableVersion : Prop)
    (corporationsAssociatedWithEachOtherAtTime : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporationsAssociatedWithEachOtherAtTime)

/-- I-3, s. 726.4.17.19. Models the corporate deduction ceiling. -/
def northernCorporateExplorationDeductionCap (verifiedApplicableVersion : Prop)
    (verifiedExplorationBase deduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (deduction ≤ verifiedExplorationBase)

/-- I-3, s. 726.4.17.20. Models the difference of verified components. -/
def northernCorporateExplorationBaseNet (verifiedApplicableVersion : Prop)
    (verifiedAmount verifiedReduction base : Nat) : Prop :=
  verifiedApplicableVersion ∧ (base = verifiedAmount - verifiedReduction)

/-- I-3, s. 726.4.17.21. Models statutory reduction aggregate from verified amounts. -/
def northernCorporateExplorationReductionAggregate (verifiedApplicableVersion : Prop)
    (verifiedAmounts : List Nat) (total : Nat) : Prop :=
  verifiedApplicableVersion ∧ (total = verifiedAmounts.sum)

/-- I-3, s. 726.4.17.22. Models the referenced overhead category. -/
def northernCorporateOverheadExpenseScope (verifiedApplicableVersion : Prop)
    (verifiedCanadianExplorationDevelopmentOverhead : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedCanadianExplorationDevelopmentOverhead)

/-- I-3, s. 726.4.17.23. Models adjustment when later assistance entitlement arises. -/
def northernCorporateLaterAssistanceInReduction (verifiedApplicableVersion : Prop)
    (expensePreviouslyInBase qualifyingAssistanceEntitlementArises includedInReductionAtEntitlement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (expensePreviouslyInBase ∧ qualifyingAssistanceEntitlementArises → includedInReductionAtEntitlement)

/-- I-3, s. 726.4.17.24. Models the reasonable commercial quantity condition. -/
def northernCorporateOperationCommercialQuantity (verifiedApplicableVersion : Prop)
    (mineralResourceOrOilGasWellOperation reasonableCommercialQuantities : Prop) : Prop :=
  verifiedApplicableVersion ∧ (mineralResourceOrOilGasWellOperation ∧ reasonableCommercialQuantities)

/-- I-3, s. 726.4.17.25. Models partner expense-deeming gateway. -/
def northernCorporatePartnerIncomeExpenseScope (verifiedApplicableVersion : Prop)
    (memberDeemedToIncurUnder359D : Prop) : Prop :=
  verifiedApplicableVersion ∧ (memberDeemedToIncurUnder359D)

/-- I-3, s. 726.6. Models one definition’s ownership and usage entry conditions. -/
def qualifiedFarmFishingPropertyDefinitionScope (verifiedApplicableVersion : Prop)
    (ownedByEligibleIndividual satisfyingVerifiedFarmOrFishingUseConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ownedByEligibleIndividual ∧ satisfyingVerifiedFarmOrFishingUseConditions)

/-- I-3, s. 726.6.1. Models taxpayer and share-scope gateway. -/
def qualifiedSmallBusinessShareThresholdScope (verifiedApplicableVersion : Prop)
    (shareHeldByIndividual eligiblePersonalTrustCondition statutoryShareConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (shareHeldByIndividual ∧ eligiblePersonalTrustCondition ∧ statutoryShareConditions)

/-- I-3, s. 726.6.2. Models scope of special treatment in listed definitions. -/
def smallBusinessAssetQualificationScope (verifiedApplicableVersion : Prop)
    (determinesListedSmallBusinessConcepts : Prop) : Prop :=
  verifiedApplicableVersion ∧ (determinesListedSmallBusinessConcepts)

/-- I-3, s. 726.6.3. Models ownership and statutory conditions as entry gates. -/
def individualPropertyFarmFishingQualificationScope (verifiedApplicableVersion : Prop)
    (propertyOwnedAtRelevantTime verifiedFarmFishingPropertyConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (propertyOwnedAtRelevantTime ∧ verifiedFarmFishingPropertyConditions)

/-- I-3, s. 726.7. Models ordinary specified taxpayer and residence gateways. -/
def ordinaryIndividualCapitalGainsDeductionGate (verifiedApplicableVersion : Prop)
    (individualNotTrust residentThroughoutCanada : Prop) : Prop :=
  verifiedApplicableVersion ∧ (individualNotTrust ∧ residentThroughoutCanada)

/-- I-3, s. 726.7.0.1. Models the trigger for special deduction treatment. -/
def indexedDeductionComparisonScope (verifiedApplicableVersion : Prop)
    (secondAmountExceedsThresholdUnder693point5 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (secondAmountExceedsThresholdUnder693point5)

/-- I-3, s. 726.7.1. Models ordinary taxpayer and resident scope. -/
def ordinaryCapitalGainsAlternateDeductionGate (verifiedApplicableVersion : Prop)
    (individualNotTrust residentThroughoutYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (individualNotTrust ∧ residentThroughoutYear)

/-- I-3, s. 726.9. Models total deduction cap for verified limit. -/
def totalCapitalGainsDeductionCeiling (verifiedApplicableVersion : Prop)
    (verifiedLimit actualTotalDeduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (actualTotalDeduction ≤ verifiedLimit)

/-- I-3, s. 726.9.1. Models historical ordering in listed calculations. -/
def pre1990DeductionOrdering (verifiedApplicableVersion : Prop)
    (taxYearEndsBefore1990 treatedAsFirstDeductedAgainstSpecifiedAmounts : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxYearEndsBefore1990 → treatedAsFirstDeductedAgainstSpecifiedAmounts)

/-- I-3, s. 726.9.2. Models eligible elector categories. -/
def historicalElectionTaxpayerScope (verifiedApplicableVersion : Prop)
    (individualNotTrust personalTrust : Prop) : Prop :=
  verifiedApplicableVersion ∧ (individualNotTrust ∨ personalTrust)

/-- I-3, s. 726.9.3. Models necessary prerequisites for application. -/
def historicalElectionQualificationGate (verifiedApplicableVersion : Prop)
    (meetsVerifiedTaxpayerSpecificRequirements section726point9point2Applies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section726point9point2Applies → meetsVerifiedTaxpayerSpecificRequirements)

/-- I-3, s. 726.9.4. Models scope of special capital-gain treatment. -/
def nonqualifyingImmovableElectionScope (verifiedApplicableVersion : Prop)
    (deemedDispositionUnder726point9point2 nonqualifyingImmovable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (deemedDispositionUnder726point9point2 ∧ nonqualifyingImmovable)

/-- I-3, s. 726.9.5. Models required cost-base deduction trigger. -/
def reacquiredPropertyElectionBasisScope (verifiedApplicableVersion : Prop)
    (deemedReacquiredUnderSpecifiedElection basisDeductionRequired : Prop) : Prop :=
  verifiedApplicableVersion ∧ (deemedReacquiredUnderSpecifiedElection → basisDeductionRequired)

/-- I-3, s. 726.9.6. Models scope for adjusting partnership basis. -/
def partnershipInterestHistoricalElectionScope (verifiedApplicableVersion : Prop)
    (deemedDispositionOfPartnershipInterest : Prop) : Prop :=
  verifiedApplicableVersion ∧ (deemedDispositionOfPartnershipInterest)

/-- I-3, s. 726.9.7. Models the relevant return deadline for the business election branch. -/
def historicalBusinessElectionFilingDeadline (verifiedApplicableVersion : Prop)
    (nonTrustIndividualBusinessElection : Prop) (filedDate verifiedFilingDueDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (nonTrustIndividualBusinessElection → filedDate ≤ verifiedFilingDueDate)

/-- I-3, s. 726.9.8. Models form and deadline for qualifying revocation. -/
def historicalElectionRevocationDeadline (verifiedApplicableVersion : Prop)
    (writtenNoticeFiled noSection726point9point11Bar : Prop) (filedDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (writtenNoticeFiled ∧ noSection726point9point11Bar ∧ filedDate ≤ 19971231)

/-- I-3, s. 726.9.9. Models two-year relief and payment requirement. -/
def historicalLateElectionDeemedTimely (verifiedApplicableVersion : Prop)
    (lateFiledWithinTwoYears estimatePaidAtFiling deemedTimelyExceptPenalty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (lateFiledWithinTwoYears ∧ estimatePaidAtFiling → deemedTimelyExceptPenalty)

/-- I-3, s. 726.9.10. Models amendment scope and independently verified triggers. -/
def historicalElectionAmendmentScope (verifiedApplicableVersion : Prop)
    (electionForPropertyOrBusiness conditionsForDeemedAmendment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (electionForPropertyOrBusiness ∧ conditionsForDeemedAmendment)

/-- I-3, s. 726.9.11. Models bar when designation exceeds 110% of the verified comparator. -/
def historicalElectionDesignationAmendmentBar (verifiedApplicableVersion : Prop)
    (comparisonValue designatedAmount : Nat) (revokedOrAmended : Prop) : Prop :=
  verifiedApplicableVersion ∧ (11 * comparisonValue < 10 * designatedAmount → ¬ revokedOrAmended)

/-- I-3, s. 726.9.12. Models the penalty formula before rounding. -/
def historicalElectionPenaltyFormula (verifiedApplicableVersion : Prop)
    (verifiedMonths eligibleGainAmount penalty : Nat) : Prop :=
  verifiedApplicableVersion ∧ (300 * penalty = verifiedMonths * eligibleGainAmount)

/-- I-3, s. 726.9.13. Models assessment and notification duties. -/
def historicalElectionMinisterAssessmentDuties (verifiedApplicableVersion : Prop)
    (coveredElection examinedWithDispatch penaltyAssessed noticeSent : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredElection → examinedWithDispatch ∧ penaltyAssessed ∧ noticeSent)

/-- I-3, s. 726.10. Models residence-deeming conditions. -/
def capitalGainsResidenceDeeming (verifiedApplicableVersion : Prop)
    (residentAtSomeTimeInYear residentThroughoutPreviousYear residentThroughoutFollowingYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (residentAtSomeTimeInYear ∧ (residentThroughoutPreviousYear ∨ residentThroughoutFollowingYear))

/-- I-3, s. 726.11. Models filing and reporting misconduct bar. -/
def capitalGainsDeductionFilingMisconductBar (verifiedApplicableVersion : Prop)
    (knowingOrGrossNegligence lateBeyondOneYear orUnreportedGain deductionAvailable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (knowingOrGrossNegligence ∧ (lateBeyondOneYear ∨ orUnreportedGain) → ¬ deductionAvailable)

/-- I-3, s. 726.12. Models assignment of burden. -/
def capitalGainsMisconductProofByMinister (verifiedApplicableVersion : Prop)
    (section726point11AtIssue factsEstablishedByMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section726point11AtIssue → factsEstablishedByMinister)

/-- I-3, s. 726.13. Models consequence for verified qualifying series. -/
def seriesOfTransactionsGainDeductionBar (verifiedApplicableVersion : Prop)
    (qualifyingSeriesAndGain deductionAvailable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingSeriesAndGain → ¬ deductionAvailable)

/-- I-3, s. 726.14. Models denial based on verified significant attribution. -/
def dividendShortfallCapitalGainsDeductionBar (verifiedApplicableVersion : Prop)
    (causalSignificantGainFromSpecifiedDividendShortfall deductionAvailable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (causalSignificantGainFromSpecifiedDividendShortfall → ¬ deductionAvailable)

/-- I-3, s. 726.15. Models statutory perspective in computing average annual return. -/
def annualShareReturnPrudentInvestorScope (verifiedApplicableVersion : Prop)
    (knowledgeablePrudentInvestor hypotheticalDividendReturn : Prop) : Prop :=
  verifiedApplicableVersion ∧ (knowledgeablePrudentInvestor ∧ hypotheticalDividendReturn)

end QuebecLaw.TaxationAct.Provisions2861To3010
