namespace QuebecLaw.HistoricalLegislature.Provisions103To153

/-- Verify the applicable historical version and any transition before applying the archived text. -/
structure Applicability where
  verifiedHistoricalApplicability : Prop

/-- L-1, s. 102. Positive difference between contributions and aggregate pensions paid in one interest-free estate payment when last pension ends. -/
def residualContributionsPaidToEstate (law : Applicability)
    (contributions paidPensions principal : Nat)
    (lastPensionPaymentsCeased singlePaymentWithoutInterestToEstate : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (lastPensionPaymentsCeased ∧ singlePaymentWithoutInterestToEstate ∧ paidPensions < contributions ∧ principal = contributions - paidPensions)

/-- L-1, s. 103. Pensions and refunds under subdivision funded from general revenue fund. -/
def pensionAndRefundFunding (law : Applicability)
    (coveredSubdivisionPensionOrAuthorizedContributionRefund paidFromConsolidatedRevenueFund : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (coveredSubdivisionPensionOrAuthorizedContributionRefund ∧ paidFromConsolidatedRevenueFund)

/-- L-1, s. 103.1. Subdivision eligibility for contributors without refund application, subject to incorporated exclusion. -/
def legacyPensionSubdivisionEligibility (law : Applicability)
    (contributedUnderSubdivision5 appliedForRefund excludedUnderHistoricallyApplicableC52_1Section41 : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (contributedUnderSubdivision5 ∧ ¬ appliedForRefund ∧ ¬ excludedUnderHistoricallyApplicableC52_1Section41)

/-- L-1, s. 103.3. Pension governed by named bare sections as modified, subject to §103.18. -/
def importedLegacyPensionRule (law : Applicability)
    (sectionNumber : Nat)
    (section103_18DoesNotDisplace : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (section103_18DoesNotDisplace ∧ ((85 ≤ sectionNumber ∧ sectionNumber ≤ 100) ∨ sectionNumber ∈ [102, 103]))

/-- L-1, s. 103.5. Pre-1983 contribution base and annual index adjustment from 1984 to payability. -/
def indexedContributionBasis (law : Applicability)
    (contributionsMadeBefore1983 : Prop)
    (adjustedUsingAnnualPensionIndexFrom1984ToPayability : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (contributionsMadeBefore1983 ∧ adjustedUsingAnnualPensionIndexFrom1984ToPayability)

/-- L-1, s. 103.6. Higher of statutory recomputation and uninterrupted-pension counterfactual, excluding §103.11 election effects. -/
def recomputedPensionMaximum (law : Applicability)
    (priorPensionReceived : Prop)
    (ceasedMembershipOrReached71 : Prop)
    (recomputed continuousCounterfactual pension : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (priorPensionReceived ∧ ceasedMembershipOrReached71 ∧ pension = max recomputed continuousCounterfactual)

/-- L-1, s. 103.7. Adds named historic C-52.1 duties for §90(2). -/
def extendedDutiesForSection90 (law : Applicability)
    (dutiesUnderHistoricalParagraph13Or14OfC52_1Section7 : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (dutiesUnderHistoricalParagraph13Or14OfC52_1Section7)

/-- L-1, s. 103.8. Post-cutoff redemption payments included net of interest under eligibility conditions. -/
def redemptionPrincipalAddedToPensionBasis (law : Applicability)
    (redemptionExercisedBeforeDec31_1982 notFullyPaidOnDec31_1982 paymentAfterThatDate : Prop)
    (payment interest includedPrincipal : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (redemptionExercisedBeforeDec31_1982 ∧ notFullyPaidOnDec31_1982 ∧ paymentAfterThatDate ∧ interest ≤ payment ∧ includedPrincipal = payment - interest)

/-- L-1, s. 103.9. Deems §87(2) notice without additional contribution to enable §98 survivor rules. -/
def deemedSurvivorNotice (law : Applicability)
    (coveredMember : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (coveredMember)

/-- L-1, s. 103.10. Use same contribution basis for §98(2) and member pension calculation. -/
def survivorContributionBasis (law : Applicability)
    (section103_5Basis section98_2Basis : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (section98_2Basis = section103_5Basis)

/-- L-1, s. 103.11. Election before payable, or election/cancellation while payment suspended during new mandate. -/
def survivorAnnuityElectionGate (law : Applicability)
    (memberOrFormerMember : Prop)
    (beforePensionPayable : Prop)
    (paymentSuspendedDuringNewMandate : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (memberOrFormerMember ∧ (beforePensionPayable ∨ paymentSuspendedDuringNewMandate))

/-- L-1, s. 103.12. Office exercises commissioners’ subdivision powers. -/
def officeExercisesCommissionerPowers (law : Applicability)
    (powerConferredOnCommissionersBySubdivision5 : Prop)
    (exercisedByAssemblyOffice : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (powerConferredOnCommissionersBySubdivision5 ∧ exercisedByAssemblyOffice)

/-- L-1, s. 103.12.1. Index increase above three percentage points for qualified pensioner, computed for nonnegative growth rates. -/
def legacyPensionLimitedIndexation (law : Applicability)
    (noBenefitsBeforeJan1_1988 entitledUnderC52_1 : Prop)
    (indexGrowthBasisPoints appliedIncreaseBasisPoints : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (noBenefitsBeforeJan1_1988 ∧ entitledUnderC52_1 ∧ appliedIncreaseBasisPoints = indexGrowthBasisPoints - 300)

/-- L-1, s. 103.13. Timing from salary months, age 71 latest point or qualifying cessation. -/
def legacyPensionPayabilityTiming (law : Applicability)
    (monthsSalaryEquivalentElapsed reachedAge71 ceasedMembershipWithAllowanceAtMostPensionAndUnder71 : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (monthsSalaryEquivalentElapsed ∨ reachedAge71 ∨ ceasedMembershipWithAllowanceAtMostPensionAndUnder71)

/-- L-1, s. 103.14. Uses spouse definition incorporated from applicable historical §54. -/
def legacySpouseClassification (law : Applicability)
    (spouseUnderHistoricalC52_1Section54 : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (spouseUnderHistoricalC52_1Section54)

/-- L-1, s. 103.15. Additional two percent measured on contemporaneous indemnity after an eight-percent contribution period. -/
def additionalContributionForEightPercentPeriod (law : Applicability)
    (periodHadEightPercentContribution : Prop)
    (indemnityCents additionalContributionCents : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (periodHadEightPercentContribution ∧ 100 * additionalContributionCents = 2 * indemnityCents)

/-- L-1, s. 103.16. Deemed receipt for cited outside plans upon cessation and eligibility, regardless of transition allowance. -/
def deemedPensionReceiptForOtherPlans (law : Applicability)
    (qualifyingOfficerEmployeeOrTeacher ceasedMembership qualifiedForPension : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (qualifyingOfficerEmployeeOrTeacher ∧ ceasedMembership ∧ qualifiedForPension)

/-- L-1, s. 103.17. Pension unseizability of fifty percent for support debt or one hundred otherwise. -/
def legacyPensionProtectedShare (law : Applicability)
    (coveredPension : Prop)
    (supportDebt : Bool)
    (percentageUnseizable : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (coveredPension ∧ percentageUnseizable = (if supportDebt then 50 else 100))

/-- L-1, s. 103.17.1. Entitlement to pension valuation statement after qualifying proceeding and application. -/
def partitionStatementEligibility (law : Applicability)
    (qualifyingProceedingInstituted applicationToOfficeComplies : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (qualifyingProceedingInstituted ∧ applicationToOfficeComplies)

/-- L-1, s. 103.17.2. Partition valuation date at institution or cessation of cohabitation if court so decides. -/
def partitionBenefitsValuationDate (law : Applicability)
    (courtOrdersCohabitationEndDate : Bool)
    (dateSetToInstitution : Prop)
    (dateSetToCohabitationEnd : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (if courtOrdersCohabitationEndDate then dateSetToCohabitationEnd else dateSetToInstitution)

/-- L-1, s. 103.17.3. Office pays amounts awarded to spouse on qualified application. -/
def partitionAwardPaymentDuty (law : Applicability)
    (qualifyingApplicationToOffice spouseAwardedAmounts : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (qualifyingApplicationToOffice ∧ spouseAwardedAmounts)

/-- L-1, s. 103.17.4. Protection of payment, interest and resulting benefits. -/
def partitionPaymentProtection (law : Applicability)
    (sumPaidToSpouseOrRelatedInterestOrBenefit : Prop)
    (inalienableAndUnseizable : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (sumPaidToSpouseOrRelatedInterestOrBenefit ∧ inalienableAndUnseizable)

/-- L-1, s. 103.17.5. Pension reduction follows payment using prescribed actuarial rules. -/
def pensionReductionAfterPartition (law : Applicability)
    (spouseAwardPaid : Prop)
    (pensionAmountsReducedUnderRegulatedActuarialRules : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (spouseAwardPaid ∧ pensionAmountsReducedUnderRegulatedActuarialRules)

/-- L-1, s. 103.17.6. Spousal claims extinguished after qualifying partition unless spouses resume cohabitation. -/
def partitionExtinguishesOtherSpouseBenefits (law : Applicability)
    (separationFromBedAndBoard partitionIncludedBenefitsInWholeOrPart spousesResumedCohabitation : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (separationFromBedAndBoard ∧ partitionIncludedBenefitsInWholeOrPart ∧ ¬ spousesResumedCohabitation)

/-- L-1, s. 103.17.7. Office makes partition regulations under incorporated authority. -/
def partitionRegulationPower (law : Applicability)
    (madeByAssemblyOffice conformsToHistoricalC52_1Section59Paragraphs5_1To5_5 : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (madeByAssemblyOffice ∧ conformsToHistoricalC52_1Section59Paragraphs5_1To5_5)

/-- L-1, s. 103.18. Written election within Jan 1–July 1, 1988 for members who ceased after 1982 and before 1988. -/
def electionIntoSuccessorPlan (law : Applicability)
    (validDatesEncoded : Prop)
    (ceasedDate noticeDate : Nat)
    (writtenNoticeSentToOffice : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (validDatesEncoded ∧ 19821231 < ceasedDate ∧ ceasedDate < 19880101 ∧ 19880101 ≤ noticeDate ∧ noticeDate ≤ 19880701 ∧ writtenNoticeSentToOffice)

/-- L-1, s. 103.19. Pension from January 1, 1988 after qualifying election. -/
def successorElectionPayability (law : Applicability)
    (qualified103_18ElectionAfter1987 : Prop)
    (payableFromDate : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (qualified103_18ElectionAfter1987 ∧ payableFromDate = 19880101)

/-- L-1, s. 103.20. Annual adjustment starting 1989 for qualified subdivision pension, at positive excess above three points. -/
def successorElectionLegacyIndexation (law : Applicability)
    (qualifiedPensionAfter103_18Election : Prop)
    (adjustmentFrom1989AnnualAtPrescribedTime : Prop)
    (indexGrowthBasisPoints appliedIncreaseBasisPoints : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (qualifiedPensionAfter103_18Election ∧ adjustmentFrom1989AnnualAtPrescribedTime ∧ appliedIncreaseBasisPoints = indexGrowthBasisPoints - 300)

/-- L-1, s. 103.21. Individual in qualifying cessation period without timely election deemed always to have contributed under legacy plan. -/
def continuedLegacyContributionDeeming (law : Applicability)
    (validDateEncoded : Prop)
    (ceasedDate : Nat)
    (timely103_18Election : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (validDateEncoded ∧ 19821231 < ceasedDate ∧ ceasedDate < 19880101 ∧ ¬ timely103_18Election)

end QuebecLaw.HistoricalLegislature.Provisions103To153
