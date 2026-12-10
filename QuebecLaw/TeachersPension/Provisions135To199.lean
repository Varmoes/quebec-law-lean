namespace QuebecLaw.TeachersPension.Provisions135To199

/-- Verify the pension plan text applicable to the service, event, claimant
    and period, including any continued former provision. -/
structure Applicability where
  verified : Prop

inductive ServiceIndexPeriod where
  | beforeJuly1982
  | july1982Through1999
  | fromJanuary2000
  deriving DecidableEq, Repr

/-- R-11, s. 63. Doubling preserves exact half-basis-point results from an
    integer basis-point input. Uses the statutory rate of increase. -/
def doubledIndexRate (period : ServiceIndexPeriod) (pensionIndexIncreaseBasisPoints : Nat)
    (governmentHalfRateDecision : Bool) : Nat :=
  let afterThreshold := 2 * (pensionIndexIncreaseBasisPoints - 300)
  let middleRate := if governmentHalfRateDecision then pensionIndexIncreaseBasisPoints
    else afterThreshold
  match period with
  | .beforeJuly1982 => 2 * pensionIndexIncreaseBasisPoints
  | .july1982Through1999 => middleRate
  | .fromJanuary2000 => max middleRate pensionIndexIncreaseBasisPoints

/-- R-11, s. 48. -/
def childPensionPayment (scope : Applicability)
    (childUnder18 pensionGranted paidToPersonOnWhomDependent statutoryStartDateUsed : Prop) : Prop :=
  scope.verified ∧ (childUnder18 ∧ pensionGranted ∧ paidToPersonOnWhomDependent ∧ statutoryStartDateUsed)

/-- R-11, s. 49. -/
def survivorPensionEnd (scope : Applicability)
    (spouseOrChildPension : Prop) (firstDayOfFollowingMonth paymentEndpoint : Nat) : Prop :=
  scope.verified ∧ (spouseOrChildPension ∧ paymentEndpoint = firstDayOfFollowingMonth)

/-- R-11, s. 50. -/
def deferredPensionEligibility (scope : Applicability)
    (ceasedParticipation beforeOrdinaryPensionEntitlement transferredServiceToListedPlan coveredByR10TransferAgreement : Prop) (serviceYears : Nat) : Prop :=
  scope.verified ∧ (ceasedParticipation ∧ beforeOrdinaryPensionEntitlement ∧ 10 ≤ serviceYears ∧ ¬ transferredServiceToListedPlan ∧ ¬ coveredByR10TransferAgreement)

/-- R-11, s. 51. -/
def deferredPensionPayable (scope : Applicability)
    (qualifyingDeferredPension femaleTeacher totalPermanentDisabilityUnder32 qualifyingPre1992AssemblyMember startsAssemblyRetirementPension section501ElectionAndPlanParticipationCeased : Prop) (ageYears : Nat) : Prop :=
  scope.verified ∧ (qualifyingDeferredPension ∧ (65 ≤ ageYears ∨ (femaleTeacher ∧ 60 ≤ ageYears) ∨ totalPermanentDisabilityUnder32 ∨ (qualifyingPre1992AssemblyMember ∧ (startsAssemblyRetirementPension ∨ section501ElectionAndPlanParticipationCeased))))

/-- R-11, s. 52. -/
def assemblyMemberPensionEligibility (scope : Applicability)
    (becameMemberBeforeGrant creditedServiceNotTransferred acquiredAssemblyRetirementPension repaidReimbursedContributions : Prop) : Prop :=
  scope.verified ∧ (becameMemberBeforeGrant ∧ creditedServiceNotTransferred ∧ acquiredAssemblyRetirementPension ∧ repaidReimbursedContributions)

/-- R-11, s. 53. -/
def legacyTeacherPension (scope : Applicability)
    (reached50BeforeJuly1968 leftCoveredPositionBeforeJuly1968 : Prop) (serviceYears yearsInFinalFive ageYears : Nat) : Prop :=
  scope.verified ∧ (reached50BeforeJuly1968 ∧ leftCoveredPositionBeforeJuly1968 ∧ 20 ≤ serviceYears ∧ 3 ≤ yearsInFinalFive ∧ 56 ≤ ageYears)

/-- R-11, s. 54. -/
def reentryCancelsDeferredPension (scope : Applicability)
    (rejoinedPlan hadDeferredPension cancelledDeferredPension : Prop) (priorService newService totalService : Nat) : Prop :=
  scope.verified ∧ (rejoinedPlan ∧ (hadDeferredPension → cancelledDeferredPension) ∧ totalService = priorService + newService)

/-- R-11, s. 55. -/
def deferredPensionAmountAndDuration (scope : Applicability)
    (amountCalculatedAsOrdinaryPension paidForLife : Prop) : Prop :=
  scope.verified ∧ (amountCalculatedAsOrdinaryPension ∧ paidForLife)

/-- R-11, s. 56. -/
def formerTeacherRefundEligibility (scope : Applicability)
    (ceasedBeforePensionOrDeferredOnlyEntitlement remainsParticipant : Prop) : Prop :=
  scope.verified ∧ (ceasedBeforePensionOrDeferredOnlyEntitlement ∧ ¬ remainsParticipant)

/-- R-11, s. 57. -/
def successorRefundAfterDeath (scope : Applicability)
    (teacherDiedBeforeAnyPensionGrantPossible pensionerDiedWithNoPensionPayable : Prop) : Prop :=
  scope.verified ∧ (teacherDiedBeforeAnyPensionGrantPossible ∨ pensionerDiedWithNoPensionPayable)

/-- R-11, s. 57.1. -/
def successorContributionShortfall (scope : Applicability)
    (lastEntitledPensionPaymentCeased sections58Through60Applied : Prop) (paidBenefits contributions reimbursement : Nat) : Prop :=
  scope.verified ∧ (lastEntitledPensionPaymentCeased ∧ sections58Through60Applied ∧ paidBenefits < contributions ∧ paidBenefits + reimbursement = contributions)

/-- R-11, s. 58. -/
def refundContributionBase (scope : Applicability)
    (teacherPaidOrExemptOnCoveredPlan accruedInterestUnderPlan excessDeductionForYearAfter1986 excludedActuarialTransferAmountPreviouslyRefunded : Prop) : Prop :=
  scope.verified ∧ ((teacherPaidOrExemptOnCoveredPlan ∨ accruedInterestUnderPlan) ∧ ¬ excessDeductionForYearAfter1986 ∧ ¬ excludedActuarialTransferAmountPreviouslyRefunded)

/-- R-11, s. 59. -/
def transferInterestException (scope : Applicability)
    (interestIncluded eligibleTransferAgreementUnderR10Section158 : Prop) : Prop :=
  scope.verified ∧ (interestIncluded → eligibleTransferAgreementUnderR10Section158)

/-- R-11, s. 60. -/
def reduceRefundByBenefitsPaid (scope : Applicability)
    (correctNonEquivalentTransferPlansIncluded : Prop) (contributionBase eligibleBenefitsPaid refund : Nat) : Prop :=
  scope.verified ∧ (correctNonEquivalentTransferPlansIncluded ∧ refund = contributionBase - eligibleBenefitsPaid)

/-- R-11, s. 60.1. -/
def refundApplication (scope : Applicability)
    (filedWithRetraiteQuebec prescribedFormUsed : Prop) : Prop :=
  scope.verified ∧ (filedWithRetraiteQuebec ∧ prescribedFormUsed)

/-- R-11, s. 60.2. -/
def spousalWaiverOrRevocationValid (scope : Applicability)
    (coversAllSpousalBenefits servedOnRetraiteQuebec receivedBeforeDeath containsPrescribedInformation : Prop) : Prop :=
  scope.verified ∧ (coversAllSpousalBenefits ∧ servedOnRetraiteQuebec ∧ receivedBeforeDeath ∧ containsPrescribedInformation)

/-- R-11, s. 61. -/
def teacherWorkAndPension (scope : Applicability)
    (holdsCoveredPosition beforeDecember31OfYearTurns69 : Prop) (ageYears : Nat) : Prop :=
  scope.verified ∧ (holdsCoveredPosition ∧ beforeDecember31OfYearTurns69 ∧ 65 ≤ ageYears)

/-- R-11, s. 62. -/
def unpaidAbsenceServiceCredit (scope : Applicability)
    (unpaidAbsenceWhilePensionable serviceAfterJune1965 contraryNotice actuariallyEquivalentCredit : Prop) (contributoryDays : Nat) : Prop :=
  scope.verified ∧ (unpaidAbsenceWhilePensionable ∧ serviceAfterJune1965 ∧ ¬ contraryNotice ∧ ¬ actuariallyEquivalentCredit ∧ contributoryDays ≤ 90)

/-- R-11, s. 62.1. -/
def entitlementOnlyServiceAdded (scope : Applicability)
    (specifiedEntitlementOnlyService notOtherwiseCreditedWhenRequired : Prop) : Prop :=
  scope.verified ∧ (specifiedEntitlementOnlyService ∧ notOtherwiseCreditedWhenRequired)

/-- R-11, s. 63. -/
def annualIndexingForServiceTranche (scope : Applicability)
    (applicableIndexingDate : Prop) (period : ServiceIndexPeriod) (pensionIndexIncreaseBasisPoints : Nat) (governmentHalfRateDecision : Bool) (twiceAppliedRateBasisPoints : Nat) : Prop :=
  scope.verified ∧ (applicableIndexingDate ∧ twiceAppliedRateBasisPoints = doubledIndexRate period pensionIndexIncreaseBasisPoints governmentHalfRateDecision)

/-- R-11, s. 64. -/
def firstIndexingProration (scope : Applicability)
    (correctPaymentYear : Prop) (daysPayable daysInYear unproratedIncrement proratedIncrement : Nat) : Prop :=
  scope.verified ∧ (correctPaymentYear ∧ 0 < daysInYear ∧ daysPayable ≤ daysInYear ∧ proratedIncrement * daysInYear = unproratedIncrement * daysPayable)

/-- R-11, s. 65. -/
def legacyMinimumPensionGate (scope : Applicability)
    (grantedBefore2000 meetsTenCreditedYearCondition childPension pensionUnderSection50Or53 section332Paragraph1Portion : Prop) : Prop :=
  scope.verified ∧ (grantedBefore2000 ∧ meetsTenCreditedYearCondition ∧ ¬ childPension ∧ ¬ pensionUnderSection50Or53 ∧ section332Paragraph1Portion)

/-- R-11, s. 66. -/
def smallPensionCashPaymentEligibility (scope : Applicability)
    (appliedToRetraiteQuebec pensionPayable beneficiaryUnder61FirstParagraph childPension disabilityUnder32FirstParagraph6 : Prop) (ageYears annualPension indexedAnnualThreshold : Nat) : Prop :=
  scope.verified ∧ (appliedToRetraiteQuebec ∧ pensionPayable ∧ ¬ beneficiaryUnder61FirstParagraph ∧ ¬ childPension ∧ (disabilityUnder32FirstParagraph6 → 65 ≤ ageYears) ∧ annualPension ≤ indexedAnnualThreshold)

/-- R-11, s. 66.1. -/
def retirementIncentiveWindow (scope : Applicability)
    (applicationReceivedByJuly111997 retirementAndPlanCessationBeforeJuly31997 statutoryPriorAgreementConditionMet : Prop) : Prop :=
  scope.verified ∧ (applicationReceivedByJuly111997 ∧ retirementAndPlanCessationBeforeJuly31997 ∧ statutoryPriorAgreementConditionMet)

/-- R-11, s. 66.2. -/
def retirementIncentiveExtendedElection (scope : Applicability)
    (section661Paragraph1Met eligibleBeforeJuly21997 exercisedByJuly21997 timelyEstimateRequest exercisedByThirtyDaysAfterEstimate authorizedLaterByRegulation : Prop) : Prop :=
  scope.verified ∧ (section661Paragraph1Met ∧ eligibleBeforeJuly21997 ∧ (exercisedByJuly21997 ∨ (timelyEstimateRequest ∧ exercisedByThirtyDaysAfterEstimate) ∨ authorizedLaterByRegulation))

/-- R-11, s. 66.3. -/
def temporaryMeasureAvailability (scope : Applicability)
    (beneficiaryAlreadyUsedMeasure withinGeneralJuly21997Window subdivisionExceptionApplies : Prop) : Prop :=
  scope.verified ∧ (beneficiaryAlreadyUsedMeasure ∨ withinGeneralJuly21997Window ∨ subdivisionExceptionApplies)

/-- R-11, s. 66.4. -/
def factorEightyPension (scope : Applicability)
    (planMemberAtRetirement : Prop) (unitsPerYear ageUnits serviceUnits : Nat) : Prop :=
  scope.verified ∧ planMemberAtRetirement ∧ 0 < unitsPerYear ∧
    55 * unitsPerYear ≤ ageUnits ∧ 80 * unitsPerYear ≤ ageUnits + serviceUnits

/-- R-11, s. 66.5. -/
def earlyPensionLifeReduction (scope : Applicability)
    (pensionUnder32Paragraph7 coveredMonthCountVerified : Prop) (months reductionBasisPoints : Nat) : Prop :=
  scope.verified ∧ (pensionUnder32Paragraph7 ∧ coveredMonthCountVerified ∧ reductionBasisPoints = 25 * months)

/-- R-11, s. 66.6. -/
def deemedRetirementAtDeath (scope : Applicability)
    (couldUseTemporaryMeasures diedBeforeMeasuresCeased : Prop) : Prop :=
  scope.verified ∧ (couldUseTemporaryMeasures ∧ diedBeforeMeasuresCeased)

/-- R-11, s. 66.7. -/
def temporaryEligibilityActuarialValuation (scope : Applicability)
    (committeeUnderR10Section163 requestedValuation byDesignatedActuaries preparedByOctober311998 coveredAddedLiabilitiesAndUnmadeReductions : Prop) : Prop :=
  scope.verified ∧ (committeeUnderR10Section163 ∧ requestedValuation ∧ byDesignatedActuaries ∧ preparedByOctober311998 ∧ coveredAddedLiabilitiesAndUnmadeReductions)

/-- R-11, s. 67. -/
def benefitsContinueDuringOtherPensionableEmployment (scope : Applicability)
    (pensioner holdsEmploymentUnderListedOtherPlan : Prop) : Prop :=
  scope.verified ∧ (pensioner ∧ holdsEmploymentUnderListedOtherPlan)

/-- R-11, s. 68. -/
def disabilityPensionCeases (scope : Applicability)
    (pensionUnder32Paragraph6 statutoryReasonCeased : Prop) (firstDayOfFollowingMonth cessationDate : Nat) : Prop :=
  scope.verified ∧ (pensionUnder32Paragraph6 ∧ statutoryReasonCeased ∧ cessationDate = firstDayOfFollowingMonth)

/-- R-11, s. 72.1. -/
def familyPensionStatementEntitlement (scope : Applicability)
    (qualifyingProceedingsIntroduced preProceedingsFamilyMediation jointNotarialCivilUnionDissolution prescribedRetraiteQuebecApplication : Prop) : Prop :=
  scope.verified ∧ (prescribedRetraiteQuebecApplication ∧ (qualifyingProceedingsIntroduced ∨ preProceedingsFamilyMediation ∨ jointNotarialCivilUnionDissolution))

/-- R-11, s. 72.1.1. -/
def formerDeFactoSpousePartitionAllowed (scope : Applicability)
    (cohabitationEnded neitherMarriedOrInCivilUnion threeYearConjugalAndPublicRepresentation oneYearConjugalWithQualifyingChild prescribedTermsMet withinTwelveMonths : Prop) (assignedValue accruedValue : Nat) : Prop :=
  scope.verified ∧ (cohabitationEnded ∧ neitherMarriedOrInCivilUnion ∧ (threeYearConjugalAndPublicRepresentation ∨ oneYearConjugalWithQualifyingChild) ∧ prescribedTermsMet ∧ withinTwelveMonths ∧ 2 * assignedValue ≤ accruedValue)

/-- R-11, s. 72.2. -/
def accruedBenefitsValuation (scope : Applicability)
    (establishedByPrescribedRules assessedByPrescribedActuarialMethods usesApplicableSeparationProceedingsOrNotarialDate : Prop) : Prop :=
  scope.verified ∧ (establishedByPrescribedRules ∧ assessedByPrescribedActuarialMethods ∧ usesApplicableSeparationProceedingsOrNotarialDate)

/-- R-11, s. 72.3. -/
def partitionPaymentDuty (scope : Applicability)
    (prescribedApplication sumsAwardedToSpouse paidByRetraiteQuebec : Prop) : Prop :=
  scope.verified ∧ (prescribedApplication ∧ sumsAwardedToSpouse → paidByRetraiteQuebec)

/-- R-11, s. 72.4. -/
def spousalPartitionSumProtected (scope : Applicability)
    (paidSum interestOnSum benefitsConstitutedFromSum : Prop) : Prop :=
  scope.verified ∧ (paidSum ∨ interestOnSum ∨ benefitsConstitutedFromSum)

/-- R-11, s. 72.5. -/
def teacherBenefitAfterSpousalPayment (scope : Applicability)
    (spousePaid benefitArisesFromTeacherMembership : Prop) (originalAmount actuarialReduction remainingAmount : Nat) : Prop :=
  scope.verified ∧ (spousePaid ∧ benefitArisesFromTeacherMembership ∧ remainingAmount + actuarialReduction = originalAmount)

/-- R-11, s. 72.6. -/
def spousalBenefitsExtinguishedByPartition (scope : Applicability)
    (separationFromBedAndBoard pensionValueIncluded familyPatrimonyPartitionObtained bySpouse spousesResumeLivingTogether : Prop) : Prop :=
  scope.verified ∧ (separationFromBedAndBoard ∧ pensionValueIncluded ∧ familyPatrimonyPartitionObtained ∧ bySpouse ∧ ¬ spousesResumeLivingTogether)

/-- R-11, s. 72.7. -/
def pensionPartitionDecisionReview (scope : Applicability)
    (retraiteQuebecDecisionUnderChapter valuationOrEstablishmentDecision teacherFormerTeacherOrSpouse : Prop) : Prop :=
  scope.verified ∧ (retraiteQuebecDecisionUnderChapter ∧ ¬ valuationOrEstablishmentDecision ∧ teacherFormerTeacherOrSpouse)

/-- R-11, s. 73. -/
def pensionRegulationAuthority (scope : Applicability)
    (governmentRegulation retraiteQuebecConsultedPensionCommittee matterUnderEffectiveListedParagraph : Prop) : Prop :=
  scope.verified ∧ (governmentRegulation ∧ retraiteQuebecConsultedPensionCommittee ∧ matterUnderEffectiveListedParagraph)

/-- R-11, s. 75. -/
def scheduleAmendmentRetroactivity (scope : Applicability)
    (governmentOrderAmendsSchedule : Prop) (monthsBeforeAdoption : Nat) : Prop :=
  scope.verified ∧ (governmentOrderAmendsSchedule ∧ monthsBeforeAdoption ≤ 12)

/-- R-11, s. 75.1. -/
def supplementaryBenefitsPlanAuthority (scope : Applicability)
    (governmentEstablishesPlan beneficiariesAreParticipants minimumPensionBenefits qualifyingDisabilityBenefits : Prop) : Prop :=
  scope.verified ∧ (governmentEstablishesPlan ∧ beneficiariesAreParticipants ∧ (minimumPensionBenefits ∨ qualifyingDisabilityBenefits))

/-- R-11, s. 76.2. -/
def maternityLeaveCredit (scope : Applicability)
    (qualifiesForFirstPeriodAndContributionHistory qualifiesForSecondPeriod : Prop) (firstPeriod : Bool) (creditedDays : Nat) : Prop :=
  scope.verified ∧ (if firstPeriod then qualifiesForFirstPeriodAndContributionHistory ∧ creditedDays ≤ 90 else qualifiesForSecondPeriod ∧ creditedDays ≤ 130)

/-- R-11, s. 77. -/
def planSumProtection (scope : Applicability)
    (paidOrReimbursedUnderPlan : Prop) : Prop :=
  scope.verified ∧ (paidOrReimbursedUnderPlan)

/-- R-11, s. 78. -/
def consolidatedRevenueFundRouting (scope : Applicability)
    (sumCollected depositInFund sumRequiredForAct drawnFromFund : Prop) : Prop :=
  scope.verified ∧ ((sumCollected → depositInFund) ∧ (sumRequiredForAct → drawnFromFund))

/-- R-11, s. 78.1. -/
def expressRightsOverrideScope (scope : Applicability)
    (quebecCharterSection10 constitutionSection15 : Prop) (planSection : Nat) : Prop :=
  scope.verified ∧ ((quebecCharterSection10 ∨ constitutionSection15) ∧ (planSection = 28 ∨ planSection = 32 ∨ planSection = 51))

/-- R-11, s. 80.1. -/
def legacyRedemptionRulesContinue (scope : Applicability)
    (proposalAcceptedBeforeJune12001 formerSection101ThirdParagraphApplies : Prop) : Prop :=
  scope.verified ∧ (proposalAcceptedBeforeJune12001 ∧ formerSection101ThirdParagraphApplies)

/-- R-11, s. 81. -/
def durationWordingRetroactivity (scope : Applicability)
    (section37ForItsDurationAmendment : Prop) (date : Nat) : Prop :=
  scope.verified ∧ (section37ForItsDurationAmendment ∧ 19700701 ≤ date)

/-- R-11, s. 82. -/
def pre2010PensionComputationApplies (scope : Applicability)
    (qualifyingTeacherPensionAndEvent qualifyingSurvivorPensionAndNoEarlierTeacherGrant : Prop) : Prop :=
  scope.verified ∧ (qualifyingTeacherPensionAndEvent ∨ qualifyingSurvivorPensionAndNoEarlierTeacherGrant)

/-- R-11, s. 83. -/
def survivorSections47And48Apply (scope : Applicability)
    (pensionPayableDate : Nat) : Prop :=
  scope.verified ∧ (19830630 < pensionPayableDate)

/-- R-11, s. 83.1. -/
def deemedParticipationCessation (scope : Applicability)
    (ceasedTeacherStatus whileOutOfPensionableService ceasedParticipationBefore1989 : Prop) (statusCessationDay deemedParticipationCessationDay : Nat) : Prop :=
  scope.verified ∧ (ceasedTeacherStatus ∧ whileOutOfPensionableService ∧ ceasedParticipationBefore1989 ∧ deemedParticipationCessationDay = statusCessationDay)

/-- R-11, s. 84. -/
def responsibleMinisterDesignation (scope : Applicability)
    (governmentDesignatedMinister : Prop) : Prop :=
  scope.verified ∧ (governmentDesignatedMinister)

/-- R-11, s. 60.2. The eligibility of a refund is evaluated at the pensioner's
    death using stipulated assumptions and data. -/
def spousalWaiverCancelled (scope : Applicability)
    (waiverInForceAtPensionerDeath noQualifyingRefundToSuccessors : Prop) : Prop :=
  scope.verified ∧ waiverInForceAtPensionerDeath ∧ noQualifyingRefundToSuccessors

/-- R-11, s. 73, paras. 3, 3.1, 3.2 and 4.2. The dates are the specific
    effective or in-force marks in both XML editions. -/
inductive DatedRegulationHead where
  | excludedTeacherCategory | pensionableSalaryAndServiceLimits | creditableAbsences
  | agreementSuspension
  deriving DecidableEq, Repr

def markedRegulationHeadDate : DatedRegulationHead → Nat
  | .excludedTeacherCategory => 19870101
  | .pensionableSalaryAndServiceLimits => 19920101
  | .creditableAbsences => 19920101
  | .agreementSuspension => 19900701

def datedPensionRegulationAuthority (scope : Applicability)
    (governmentRegulation consultedPensionCommitteeByRetraiteQuebec : Prop)
    (head : DatedRegulationHead) (relevantDate : Nat) : Prop :=
  scope.verified ∧ governmentRegulation ∧ consultedPensionCommitteeByRetraiteQuebec ∧
    markedRegulationHeadDate head ≤ relevantDate

/-- R-11, s. 78.1, last sentence. The two textually specified dates concern
    section 28 only; the underlying constitutional effect must be verified. -/
def section28RightsOverrideFromDate (scope : Applicability)
    (againstQuebecCharterSection10 : Bool) (relevantDate : Nat) : Prop :=
  scope.verified ∧ (if againstQuebecCharterSection10 then 19750627 else 19850417) ≤ relevantDate

end QuebecLaw.TeachersPension.Provisions135To199
