import Std

namespace QuebecLaw.GovernmentEmployeesRetirement.Provisions316To420

/-- R-10, s. 115.10.6. -/
def defunctBodyServiceCreditCap (verifiedApplicableVersion : Prop)
    (bodyCeasedAfterJune30_2011 qualifyingService notPreviouslyInPensionPlan : Prop) (creditedUnits fifteenYearUnits : Nat) : Prop :=
  verifiedApplicableVersion ∧ (bodyCeasedAfterJune30_2011 ∧ qualifyingService ∧ notPreviouslyInPensionPlan ∧ creditedUnits ≤ fifteenYearUnits)

/-- R-10, s. 115.10.7. -/
def defunctBodyCreditPayment (verifiedApplicableVersion : Prop)
    (cashOrAuthorizedInstalments authorizedUseOfSickLeave : Prop) : Prop :=
  verifiedApplicableVersion ∧ (cashOrAuthorizedInstalments ∨ authorizedUseOfSickLeave)

/-- R-10, s. 115.10.7.1. -/
def designatedEmployerServiceCreditCaps (verifiedApplicableVersion : Prop)
    (scheduleOneOrTwoEmployer notExcludedByRegulation serviceNotAlreadyCovered : Prop) (totalUnits olderUnits eighteenYearUnits fifteenYearUnits : Nat) : Prop :=
  verifiedApplicableVersion ∧ (scheduleOneOrTwoEmployer ∧ notExcludedByRegulation ∧ serviceNotAlreadyCovered ∧ totalUnits ≤ eighteenYearUnits ∧ olderUnits ≤ fifteenYearUnits)

/-- R-10, s. 115.10.7.2. -/
def designatedEmployerRedemptionPayment (verifiedApplicableVersion : Prop)
    (paidInCash instalmentsBeforeRetirement prescribedUseOfSickLeave : Prop) : Prop :=
  verifiedApplicableVersion ∧ (paidInCash ∨ instalmentsBeforeRetirement ∨ prescribedUseOfSickLeave)

/-- R-10, s. 115.10.7.3. -/
def employerRedemptionShare (verifiedApplicableVersion : Prop)
    (employerCoveredBy1151071 listedInScheduleII2 : Prop) (amountPaid amountForThreeYearLookback : Nat) : Prop :=
  verifiedApplicableVersion ∧ (employerCoveredBy1151071 → ¬ listedInScheduleII2 → amountPaid = amountForThreeYearLookback)

/-- R-10, s. 115.10.7.4. -/
def arbitratedRedemptionCostScope (verifiedApplicableVersion : Prop)
    (documentIsArbitratorOrHigherAuthorityDecision : Prop) : Prop :=
  verifiedApplicableVersion ∧ (documentIsArbitratorOrHigherAuthorityDecision)

/-- R-10, s. 115.10.7.5. -/
def deemedRedemptionReceiptTribunalEvidence (verifiedApplicableVersion : Prop)
    (finalTribunalOrHigherDecision followsLabourCodeSection39Request : Prop) : Prop :=
  verifiedApplicableVersion ∧ (finalTribunalOrHigherDecision ∧ followsLabourCodeSection39Request)

/-- R-10, s. 115.10.8. -/
def combinedDefunctBodyCreditCap (verifiedApplicableVersion : Prop)
    (eligibleUnder115104Or115106 mostRecentCreditedFirst : Prop) (creditedUnits fifteenYearUnits : Nat) : Prop :=
  verifiedApplicableVersion ∧ (eligibleUnder115104Or115106 ∧ mostRecentCreditedFirst ∧ creditedUnits ≤ fifteenYearUnits)

/-- R-10, s. 115.11. -/
def reducedPensionServiceCredit (verifiedApplicableVersion : Prop)
    (eligibleWhenParticipationEnded pensionServiceReduced : Prop) (daysFromReductionDecision unitsRequested unitsReduced : Nat) : Prop :=
  verifiedApplicableVersion ∧ (eligibleWhenParticipationEnded ∧ pensionServiceReduced ∧ daysFromReductionDecision ≤ 180 ∧ unitsRequested ≤ unitsReduced)

/-- R-10, s. 116. -/
def reemployedPensionerContinuesBenefits (verifiedApplicableVersion : Prop)
    (reemployedInQualifyingPlan section67BenefitsContinued : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reemployedInQualifyingPlan → section67BenefitsContinued)

/-- R-10, s. 117. -/
def correctionalPensionerExclusiveReturnRules (verifiedApplicableVersion : Prop)
    (coveredByR92ChapterV onlyThatChapterApplies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredByR92ChapterV → onlyThatChapterApplies)

/-- R-10, s. 122.1. -/
def maritalProceedingPensionStatement (verifiedApplicableVersion : Prop)
    (qualifyingProceedingIntroduced prescribedApplication valueStatementAvailable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingProceedingIntroduced → prescribedApplication → valueStatementAvailable)

/-- R-10, s. 122.1.1. -/
def formerCohabitantsPensionPartition (verifiedApplicableVersion : Prop)
    (ceasedCohabiting neitherMarriedNorInCivilUnion qualifiesByThreeYearsOrChild prescribedAgreement : Prop) (monthsAfterSeparation spouseValue totalValue : Nat) : Prop :=
  verifiedApplicableVersion ∧ (ceasedCohabiting ∧ neitherMarriedNorInCivilUnion ∧ qualifiesByThreeYearsOrChild ∧ prescribedAgreement ∧ monthsAfterSeparation ≤ 12 ∧ 2 * spouseValue ≤ totalValue)

/-- R-10, s. 122.2. -/
def partitionActuarialRules (verifiedApplicableVersion : Prop)
    (usesPrescribedEstablishmentRules usesPrescribedActuarialBasis : Prop) : Prop :=
  verifiedApplicableVersion ∧ (usesPrescribedEstablishmentRules ∧ usesPrescribedActuarialBasis)

/-- R-10, s. 122.3. -/
def payAwardedPensionShare (verifiedApplicableVersion : Prop)
    (prescribedApplication sumsAwardedToSpouse paidByRetraiteQuebec : Prop) : Prop :=
  verifiedApplicableVersion ∧ (prescribedApplication → sumsAwardedToSpouse → paidByRetraiteQuebec)

/-- R-10, s. 122.4. -/
def protectSpousalPensionSums (verifiedApplicableVersion : Prop)
    (spousePaymentsInterestOrResultingBenefits alienable seizable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (spousePaymentsInterestOrResultingBenefits → ¬ alienable ∧ ¬ seizable)

/-- R-10, s. 122.5. -/
def reduceMemberBenefitsAfterPartition (verifiedApplicableVersion : Prop)
    (spouseAwardPaid remainingBenefitsReducedUsingPrescribedActuarialBasis : Prop) : Prop :=
  verifiedApplicableVersion ∧ (spouseAwardPaid → remainingBenefitsReducedUsingPrescribedActuarialBasis)

/-- R-10, s. 122.6. -/
def extinctionAfterFamilyPatrimonyPartition (verifiedApplicableVersion : Prop)
    (separationFromBedAndBoard benefitsIncluded obtainedFamilyPatrimonyPartition statutoryException : Prop) : Prop :=
  verifiedApplicableVersion ∧ (separationFromBedAndBoard ∧ benefitsIncluded ∧ obtainedFamilyPatrimonyPartition ∧ ¬ statutoryException)

/-- R-10, s. 122.7. -/
def retirementPartitionDecisionReview (verifiedApplicableVersion : Prop)
    (establishmentOrAssessmentDecision chapterIVReviewAvailable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (establishmentOrAssessmentDecision → ¬ chapterIVReviewAvailable)

/-- R-10, s. 123. -/
def supplementalPension1973Lists (verifiedApplicableVersion : Prop)
    (listsSupplementalPlansAsOfJuly1_1973 listsNonelectingEmployees recordsPollResult : Prop) : Prop :=
  verifiedApplicableVersion ∧ (listsSupplementalPlansAsOfJuly1_1973 ∧ listsNonelectingEmployees ∧ recordsPollResult)

/-- R-10, s. 124. -/
def supplementalContributionAdjustment (verifiedApplicableVersion : Prop)
    (actuarialEmployerAmountExceedsEmployeeContribution : Prop) (increaseBasisPoints : Nat) : Prop :=
  verifiedApplicableVersion ∧ (actuarialEmployerAmountExceedsEmployeeContribution → increaseBasisPoints = 25)

/-- R-10, s. 125. -/
def supplementalPlanAmendmentApproval (verifiedApplicableVersion : Prop)
    (amendsSupplementalPlan retraiteQuebecPreviouslyAuthorized : Prop) : Prop :=
  verifiedApplicableVersion ∧ (amendsSupplementalPlan → retraiteQuebecPreviouslyAuthorized)

/-- R-10, s. 126. -/
def supplementalPlanReportDeadlines (verifiedApplicableVersion : Prop)
    (annualStatementAndActuarialValuationSent : Prop) (monthsAfterFiscalYear daysAfterValuationReceipt : Nat) : Prop :=
  verifiedApplicableVersion ∧ (annualStatementAndActuarialValuationSent ∧ monthsAfterFiscalYear ≤ 6 ∧ daysAfterValuationReceipt ≤ 90)

/-- R-10, s. 127. -/
def pensionFundsRemittance (verifiedApplicableVersion : Prop)
    (coveredFunds remittedToCaisseDepot : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredFunds → remittedToCaisseDepot)

/-- R-10, s. 128. -/
def accountSeparatelyForCreditContributions (verifiedApplicableVersion : Prop)
    (contributionOrInterestForListedPensionCredit accountedForSeparately : Prop) : Prop :=
  verifiedApplicableVersion ∧ (contributionOrInterestForListedPensionCredit → accountedForSeparately)

/-- R-10, s. 128.0.1. -/
def governmentCompensationTransferTiming (verifiedApplicableVersion : Prop)
    (amountEstablishedBySeptember30 transferred : Prop) (monthsAfterEstablishment : Nat) : Prop :=
  verifiedApplicableVersion ∧ (amountEstablishedBySeptember30 ∧ transferred ∧ monthsAfterEstablishment ≤ 3)

/-- R-10, s. 128.1. -/
def managementPlanServiceTransfer (verifiedApplicableVersion : Prop)
    (creditedThereUnderR121Section138 amountsTransferredBetweenEmployeeFunds : Prop) : Prop :=
  verifiedApplicableVersion ∧ (creditedThereUnderR121Section138 → amountsTransferredBetweenEmployeeFunds)

/-- R-10, s. 128.2. -/
def managementRedemptionTermsPreserved (verifiedApplicableVersion : Prop)
    (startedRedemptionUnderManagementPlan joinedThisPlan continuedPaymentsUnderFormerTerms : Prop) : Prop :=
  verifiedApplicableVersion ∧ (startedRedemptionUnderManagementPlan → joinedThisPlan → continuedPaymentsUnderFormerTerms)

/-- R-10, s. 128.3. -/
def indexationFundTransferRule (verifiedApplicableVersion : Prop)
    (indexationApplies governmentUsedSection7702 transferMadeBeforeOctober1 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (indexationApplies → ¬ governmentUsedSection7702 → transferMadeBeforeOctober1)

/-- R-10, s. 130. -/
def pensionDefaultFundShares (verifiedApplicableVersion : Prop)
    (serviceBeforeJuly1_1982 : Bool) (employeeUnits employerUnits totalUnits : Nat) : Prop :=
  verifiedApplicableVersion ∧ (employeeUnits + employerUnits = totalUnits ∧ (if serviceBeforeJuly1_1982 then 12 * employeeUnits = 5 * totalUnits else 2 * employeeUnits = totalUnits))

/-- R-10, s. 131. -/
def section101PensionCreditFund (verifiedApplicableVersion : Prop)
    (creditUnder101 paidFromEmployeesFund : Prop) : Prop :=
  verifiedApplicableVersion ∧ (creditUnder101 → paidFromEmployeesFund)

/-- R-10, s. 131.1. -/
def additionalBenefitsEmployeesFund (verifiedApplicableVersion : Prop)
    (additionalBenefitsUnder731Or732 paidFromEmployeesFund : Prop) : Prop :=
  verifiedApplicableVersion ∧ (additionalBenefitsUnder731Or732 → paidFromEmployeesFund)

/-- R-10, s. 131.2. -/
def increasedPensionCreditNetAssets (verifiedApplicableVersion : Prop)
    (increaseForListedCredits paidFromAvailableNetAssetsForCredits : Prop) : Prop :=
  verifiedApplicableVersion ∧ (increaseForListedCredits → paidFromAvailableNetAssetsForCredits)

/-- R-10, s. 132. -/
def section84PensionConsolidatedRevenueFund (verifiedApplicableVersion : Prop)
    (pensionUnder84 paidFromConsolidatedRevenueFund : Prop) : Prop :=
  verifiedApplicableVersion ∧ (pensionUnder84 → paidFromConsolidatedRevenueFund)

/-- R-10, s. 133. -/
def exhaustedEmployerFundFallback (verifiedApplicableVersion : Prop)
    (employerFundExhausted coveredPayment usesCapitalizedFundsThenConsolidatedRevenue : Prop) : Prop :=
  verifiedApplicableVersion ∧ (employerFundExhausted → coveredPayment → usesCapitalizedFundsThenConsolidatedRevenue)

/-- R-10, s. 133.1. -/
def additionalBenefitHistoricalFundingSplit (verifiedApplicableVersion : Prop)
    (actuarialValue employeeFundCents consolidatedRevenueCents : Nat) : Prop :=
  verifiedApplicableVersion ∧ (employeeFundCents = min actuarialValue 68000000000 ∧ consolidatedRevenueCents = actuarialValue - employeeFundCents)

/-- R-10, s. 133.2. -/
def actuarialValueOldBenefitsDeadline (verifiedApplicableVersion : Prop)
    (benefitsObtainedByDecember31_1999 basedOnFinalizedData : Prop) (monthsAfterValuationFiling : Nat) : Prop :=
  verifiedApplicableVersion ∧ (benefitsObtainedByDecember31_1999 → basedOnFinalizedData ∧ monthsAfterValuationFiling ≤ 6)

/-- R-10, s. 133.3. -/
def actuarialValueNewBenefitsTiming (verifiedApplicableVersion : Prop)
    (benefitsAfter1999 valuedAsOfJanuary1OfAcquisitionYear computedFollowingYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (benefitsAfter1999 → valuedAsOfJanuary1OfAcquisitionYear ∧ computedFollowingYear)

/-- R-10, s. 133.4. -/
def additionalBenefitsApplicableLawVintage (verifiedApplicableVersion : Prop)
    (calculatingUnder1332Or1333 usedJanuary1_2000Text : Prop) : Prop :=
  verifiedApplicableVersion ∧ (calculatingUnder1332Or1333 → usedJanuary1_2000Text)

/-- R-10, s. 133.5. -/
def additionalBenefitExcessTransfer (verifiedApplicableVersion : Prop)
    (actuarialValueWithInterest indexedThreshold transfer : Nat) : Prop :=
  verifiedApplicableVersion ∧ (indexedThreshold < actuarialValueWithInterest → transfer = actuarialValueWithInterest - indexedThreshold)

/-- R-10, s. 133.6. -/
def additionalBenefitAssetTransfer (verifiedApplicableVersion : Prop)
    (qualifyingBenefitsAcquiredWhileCovered laterTransferredToEligiblePlan transferredActuarialValue : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingBenefitsAcquiredWhileCovered → laterTransferredToEligiblePlan → transferredActuarialValue)

/-- R-10, s. 133.6.1. -/
def additionalBenefitsDeemedAcquiredUnderDestination (verifiedApplicableVersion : Prop)
    (transferUnder1336 deemedBenefitsAcquiredUnderApplicableDestination : Prop) : Prop :=
  verifiedApplicableVersion ∧ (transferUnder1336 → deemedBenefitsAcquiredUnderApplicableDestination)

/-- R-10, s. 133.7. -/
def additionalBenefitOrdinaryInterestBasis (verifiedApplicableVersion : Prop)
    (interestBasedOnMarketValueAnnualFundReturn : Prop) : Prop :=
  verifiedApplicableVersion ∧ (interestBasedOnMarketValueAnnualFundReturn)

/-- R-10, s. 133.8. -/
def dedicatedFundSeparateAccounting (verifiedApplicableVersion : Prop)
    (dedicatedFund accountedForSeparately : Prop) : Prop :=
  verifiedApplicableVersion ∧ (dedicatedFund → accountedForSeparately)

/-- R-10, s. 133.9. -/
def historicalInitialDedicatedFundTransfer (verifiedApplicableVersion : Prop)
    (principalCents transferDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (principalCents = 32500000000 ∧ transferDate ≤ 20001231)

/-- R-10, s. 133.10. -/
def annualDedicatedFundTransfer (verifiedApplicableVersion : Prop)
    (pensionablePayrollCents transferCents : Nat) : Prop :=
  verifiedApplicableVersion ∧ (100000 * transferCents = 224 * pensionablePayrollCents)

/-- R-10, s. 133.11. -/
def dedicatedFundTransferEndCondition (verifiedApplicableVersion : Prop)
    (accumulatedTransfersWithInterest indexedTarget : Nat) : Prop :=
  verifiedApplicableVersion ∧ (accumulatedTransfersWithInterest = indexedTarget)

/-- R-10, s. 133.12. -/
def dedicatedFundRevenueTransferPrincipal (verifiedApplicableVersion : Prop)
    (principalCents : Nat) : Prop :=
  verifiedApplicableVersion ∧ (principalCents = 1060000000)

/-- R-10, s. 133.13. -/
def dedicatedFundPeriodicEqualShares (verifiedApplicableVersion : Prop)
    (actuarialDifference employeeShare employerShare : Nat) : Prop :=
  verifiedApplicableVersion ∧ (employeeShare = employerShare ∧ employeeShare + employerShare = actuarialDifference)

/-- R-10, s. 133.14. -/
def dedicatedFundWindingUp (verifiedApplicableVersion : Prop)
    (seriesEnded equalBalanceTransfer dissolvedAfterTransfer : Prop) : Prop :=
  verifiedApplicableVersion ∧ (seriesEnded → equalBalanceTransfer ∧ dissolvedAfterTransfer)

/-- R-10, s. 133.15. -/
def dedicatedFundStatutoryVintage (verifiedApplicableVersion : Prop)
    (referencedSections33Or741Or742 otherwiseProvided january1_2000Text : Prop) : Prop :=
  verifiedApplicableVersion ∧ (referencedSections33Or741Or742 → ¬ otherwiseProvided → january1_2000Text)

/-- R-10, s. 133.16. -/
def sureteInboundServiceTransferCap (verifiedApplicableVersion : Prop)
    (accruedValue equivalentValue deposited : Nat) : Prop :=
  verifiedApplicableVersion ∧ (deposited = min accruedValue equivalentValue)

/-- R-10, s. 133.17. -/
def sureteOutboundServiceTransferCap (verifiedApplicableVersion : Prop)
    (accruedValue equivalentValue transferred : Nat) : Prop :=
  verifiedApplicableVersion ∧ (transferred = min accruedValue equivalentValue)

/-- R-10, s. 134. -/
def governmentPensionRegulationConsultation (verifiedApplicableVersion : Prop)
    (coveredRegulation appropriateCommitteeConsulted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredRegulation → appropriateCommitteeConsulted)

/-- R-10, s. 135.1. -/
def titlePensionPlanScope (verifiedApplicableVersion : Prop)
    (planListedUnderRetraiteQuebecActSection4 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (planListedUnderRetraiteQuebecActSection4)

/-- R-10, s. 146.1. -/
def correctionPreservesOrdinaryPension (verifiedApplicableVersion : Prop)
    (correctionRemovesPensionEligibility fraudOrDeceit pensionEstablishedFollowingApplication : Prop) : Prop :=
  verifiedApplicableVersion ∧ (correctionRemovesPensionEligibility ∧ ¬ fraudOrDeceit ∧ pensionEstablishedFollowingApplication)

/-- R-10, s. 147. -/
def retirementBenefitSetoff (verifiedApplicableVersion : Prop)
    (sumOwingToRetraiteQuebec noticeGiven conformsToRegulation statutoryException : Prop) : Prop :=
  verifiedApplicableVersion ∧ (sumOwingToRetraiteQuebec ∧ noticeGiven ∧ conformsToRegulation ∧ ¬ statutoryException)

/-- R-10, s. 147.0.1. -/
def correctPensionDownward (verifiedApplicableVersion : Prop)
    (errorOrCorrectionTimely paymentHasBegun adjustedWithinTwelveMonths : Prop) : Prop :=
  verifiedApplicableVersion ∧ (errorOrCorrectionTimely ∧ paymentHasBegun ∧ adjustedWithinTwelveMonths)

/-- R-10, s. 147.0.3. -/
def improperRefundElectionPeriod (verifiedApplicableVersion : Prop)
    (improperRefund eligibleForPensionCredit : Prop) (daysAfterNotice : Nat) : Prop :=
  verifiedApplicableVersion ∧ (improperRefund ∧ eligibleForPensionCredit ∧ daysAfterNotice ≤ 90)

/-- R-10, s. 147.0.4. -/
def participationDecisionIrrevocableOrdinaryDate (verifiedApplicableVersion : Prop)
    (initialDecisionPlusThreeYears : Nat) (cessationAndWrittenConfirmationDate : Option Nat) (irrevocableOn : Nat) : Prop :=
  verifiedApplicableVersion ∧ (irrevocableOn = cessationAndWrittenConfirmationDate.elim initialDecisionPlusThreeYears (min initialDecisionPlusThreeYears))

/-- R-10, s. 147.0.5. -/
def reasonablyNoticeableErrorExclusion (verifiedApplicableVersion : Prop)
    (administrativeEmployerDataOrOtherSpecifiedError reasonablyNoticeable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (administrativeEmployerDataOrOtherSpecifiedError ∧ reasonablyNoticeable)

/-- R-10, s. 147.0.6. -/
def recoveredUnclaimedPropertyRetirementRights (verifiedApplicableVersion : Prop)
    (recoveredFromRevenueMinister qualifiesForUnderlyingPlanRights : Prop) : Prop :=
  verifiedApplicableVersion ∧ (recoveredFromRevenueMinister ∧ qualifiesForUnderlyingPlanRights)

/-- R-10, s. 148. -/
def monthlyPensionCalculation (verifiedApplicableVersion : Prop)
    (benefitsPayableByRetraiteQuebec usesMonthlyMethodPrescribed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (benefitsPayableByRetraiteQuebec → usesMonthlyMethodPrescribed)

/-- R-10, s. 149. -/
def annualCashPaymentEligibility (verifiedApplicableVersion : Prop)
    (childOrDisabilityPension : Prop) (annualBenefits statutoryLimit : Nat) : Prop :=
  verifiedApplicableVersion ∧ (¬ childOrDisabilityPension ∧ annualBenefits ≤ statutoryLimit)

/-- R-10, s. 150. -/
def requestPensionEligibilityInformation (verifiedApplicableVersion : Prop)
    (heldByEmployeeBeneficiaryOrEmployer requiredForBenefitsOrPeriodicControl : Prop) : Prop :=
  verifiedApplicableVersion ∧ (heldByEmployeeBeneficiaryOrEmployer ∧ requiredForBenefitsOrPeriodicControl)

/-- R-10, s. 151. -/
def ordinaryRetirementInterestTrigger (verifiedApplicableVersion : Prop)
    (beneficiarySum coveredOrdinaryCase : Prop) (daysAfterApplicableTrigger : Nat) : Prop :=
  verifiedApplicableVersion ∧ (beneficiarySum ∧ coveredOrdinaryCase ∧ 61 ≤ daysAfterApplicableTrigger)

/-- R-10, s. 152. -/
def redemptionOrTransferInterestCap (verifiedApplicableVersion : Prop)
    (claimedInterest maximumUnderApplicable151Rates : Nat) : Prop :=
  verifiedApplicableVersion ∧ (claimedInterest ≤ maximumUnderApplicable151Rates)

/-- R-10, s. 153. -/
def interestOnLumpSumPensionAdjustment (verifiedApplicableVersion : Prop)
    (priorSalaryLumpSum qualifyingSubsequentAdjustmentApplication : Prop) (daysFromReceipt : Nat) : Prop :=
  verifiedApplicableVersion ∧ (priorSalaryLumpSum ∧ qualifyingSubsequentAdjustmentApplication ∧ 61 ≤ daysFromReceipt)

/-- R-10, s. 154. -/
def periodicPensionParticipationStatement (verifiedApplicableVersion : Prop)
    (statementIncludesServiceContributionsAndCredit : Prop) (yearsSinceLastStatement : Nat) : Prop :=
  verifiedApplicableVersion ∧ (statementIncludesServiceContributionsAndCredit ∧ yearsSinceLastStatement ≤ 3)

/-- R-10, s. 155. -/
def pensionPlanInformationProduction (verifiedApplicableVersion : Prop)
    (currentOrFormerAdministratorTrusteeOrEmployer requestedByRetraiteQuebec provided : Prop) : Prop :=
  verifiedApplicableVersion ∧ (currentOrFormerAdministratorTrusteeOrEmployer → requestedByRetraiteQuebec → provided)

/-- R-10, s. 156. -/
def pensionInquiryScope (verifiedApplicableVersion : Prop)
    (administrationOfMatterEntrustedToRetraiteQuebec : Prop) : Prop :=
  verifiedApplicableVersion ∧ (administrationOfMatterEntrustedToRetraiteQuebec)

/-- R-10, s. 157. -/
def pensionInquiryContemptLimit (verifiedApplicableVersion : Prop)
    (retraiteQuebecImposedContemptPenalty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ retraiteQuebecImposedContemptPenalty)

/-- R-10, s. 158. -/
def pensionTransferAgreementAuthority (verifiedApplicableVersion : Prop)
    (pensionCommitteeRecommended governmentAuthorized eligibleCounterparty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (pensionCommitteeRecommended ∧ governmentAuthorized ∧ eligibleCounterparty)

end QuebecLaw.GovernmentEmployeesRetirement.Provisions316To420
