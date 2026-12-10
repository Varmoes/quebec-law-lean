import Std.Internal.Rat

namespace QuebecLaw.CertainTeachersPension.Provisions001To083

open Std.Internal (Rat)

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1. Assigns administration to Retraite Québec. -/
def administration (c : Context) (retraiteQuebecResponsible : Prop) : Prop :=
  c.sectionApplies "1" ∧
    (retraiteQuebecResponsible)

/-- Section 2. Requires no prior use of chapter P-32.1 for the first-paragraph route. -/
def nonUseOfPriorCoverage (c : Context) (neverUsedP321 : Prop) : Prop :=
  c.sectionApplies "2" ∧
    (neverUsedP321)

/-- Section 3. Captures the first listed historical cohort. -/
def laicizationAfterCutoff (c : Context) (teachingReligious : Prop) (laicizationDate : Nat) : Prop :=
  c.sectionApplies "3" ∧
    (teachingReligious ∧ 19650630 < laicizationDate)

/-- Section 4. Captures one qualifying position category for section 3. -/
def teachingPosition (c : Context) (heldTeachingOrProfessorPosition : Prop) : Prop :=
  c.sectionApplies "4" ∧
    (heldTeachingOrProfessorPosition)

/-- Section 4.0.1. Captures ordinary unpaid absence criteria. -/
def authorizedUnpaidAbsence (c : Context) (employmentTermsProvideAbsence employerAuthorized noPay couldOrWouldWork : Prop) : Prop :=
  c.sectionApplies "4.0.1" ∧
    (employmentTermsProvideAbsence ∧ employerAuthorized ∧ noPay ∧ couldOrWouldWork)

/-- Section 4.1. Captures participation start. -/
def participationStartsOnFirstServiceDay (c : Context) (firstPensionableServiceDay participationStartDay : Nat) : Prop :=
  c.sectionApplies "4.1" ∧
    (participationStartDay = firstPensionableServiceDay)

/-- Section 5. Captures election prerequisite for existing plan participants. -/
def existingPlanElection (c : Context) (teachersOrCivilServicePlanEmployment electionMade : Prop) : Prop :=
  c.sectionApplies "5" ∧
    (teachersOrCivilServicePlanEmployment ∧ electionMade)

/-- Section 6. Captures cohort and service cutoff at refund. -/
def refundCohortServiceThreshold (c : Context) (section2FirstParagraph3 : Prop) (creditedYearsAtRefund : Rat) : Prop :=
  c.sectionApplies "6" ∧
    (section2FirstParagraph3 ∧ 2 ≤ creditedYearsAtRefund)

/-- Section 7. Captures cohort-specific pensionable employment requirement. -/
def pensionableEmploymentGate (c : Context) (section2FirstParagraph3 section2FirstParagraph4 coveredEmployment : Prop) (yearsAtRefund : Rat) : Prop :=
  c.sectionApplies "7" ∧
    ((section2FirstParagraph3 ∧ yearsAtRefund < 2 ∨ section2FirstParagraph4) ∧ coveredEmployment)

/-- Section 8. Identifies plans for the section 8 employee route. -/
def publicPlanEmploymentContext (c : Context) (governmentAndPublicEmployees managementPersonnel : Prop) : Prop :=
  c.sectionApplies "8" ∧
    (governmentAndPublicEmployees ∨ managementPersonnel)

/-- Section 8.1. Captures employee and classified Schedule I employment conditions. -/
def scheduleEmploymentGate (c : Context) (section8FirstParagraph correspondingScheduledEmployment : Prop) : Prop :=
  c.sectionApplies "8.1" ∧
    (section8FirstParagraph ∧ correspondingScheduledEmployment)

/-- Section 9. Makes incorporated salary and service rules an explicit dependency. -/
def incorporatedSalaryAndServiceRules (c : Context) (salaryAndServiceVerifiedUnderIncorporatedRules : Prop) : Prop :=
  c.sectionApplies "9" ∧
    (salaryAndServiceVerifiedUnderIncorporatedRules)

/-- Section 10. Identifies prior plans for service credit. -/
def priorPlanMembership (c : Context) (previousTeachersPlan previousCivilServicePlan : Prop) : Prop :=
  c.sectionApplies "10" ∧
    (previousTeachersPlan ∨ previousCivilServicePlan)

/-- Section 11. Captures credit corresponding to restored prior service. -/
def repaidServiceCredit (c : Context) (compliedWithSection6 : Prop) (priorCreditedService restoredService : Rat) : Prop :=
  c.sectionApplies "11" ∧
    (compliedWithSection6 ∧ restoredService = priorCreditedService)

/-- Section 12. Identifies exception based on historical pension or deferred annuity status. -/
def historicalPensionerExclusion (c : Context) (becamePriorPlanPensionerOrDeferredAnnuitant : Prop) (eventDate : Nat) : Prop :=
  c.sectionApplies "12" ∧
    (becamePriorPlanPensionerOrDeferredAnnuitant ∧ 19650701 ≤ eventDate ∧ eventDate ≤ 19730630)

/-- Section 13. Captures alternative recognized cohorts. -/
def redemptionRoute (c : Context) (member compliedWithSection6 section12Route : Prop) : Prop :=
  c.sectionApplies "13" ∧
    (member ∨ compliedWithSection6 ∨ section12Route)

/-- Section 14. Captures 15-year ceiling for section 7 cohort. -/
def redemptionCeiling (c : Context) (section7Cohort : Prop) (yearsRedeemed : Rat) : Prop :=
  c.sectionApplies "14" ∧
    (section7Cohort ∧ 0 ≤ yearsRedeemed ∧ yearsRedeemed ≤ 15)

/-- Section 15. Captures tariff dependency. -/
def redemptionTariff (c : Context) (premiumCalculatedUnderSchedule : Prop) : Prop :=
  c.sectionApplies "15" ∧
    (premiumCalculatedUnderSchedule)

/-- Section 16. Captures 1978 baseline for one cohort. -/
def priorCoverageCostBaseline (c : Context) (priorCoverageApplicableOn19780701 didNotAvail : Prop) (amountDate : Nat) : Prop :=
  c.sectionApplies "16" ∧
    (priorCoverageApplicableOn19780701 ∧ didNotAvail ∧ amountDate = 19780701)

/-- Section 17. Captures pensioner lump-sum payment method. -/
def pensionerLumpSum (c : Context) (pensioner paidInLumpSum : Prop) : Prop :=
  c.sectionApplies "17" ∧
    (pensioner ∧ paidInLumpSum)

/-- Section 18. Captures membership and externally verified transferable service. -/
def crossPlanRecognition (c : Context) (member recognizedYearUnderReferencedRules : Prop) : Prop :=
  c.sectionApplies "18" ∧
    (member ∧ recognizedYearUnderReferencedRules)

/-- Section 19. Captures seven first-paragraph age and service alternatives. -/
def firstParagraphAgeServiceAlternatives (c : Context) (femaleEmployee : Prop) (age serviceYears : Rat) : Prop :=
  c.sectionApplies "19" ∧
    (65 ≤ age ∨ 35 ≤ serviceYears ∨ femaleEmployee ∧ 60 ≤ age ∨ 10 ≤ serviceYears ∧ 62 ≤ age ∨ 32 ≤ serviceYears ∧ 55 ≤ age ∨ femaleEmployee ∧ 10 ≤ serviceYears ∧ 58 ≤ age ∨ 22 ≤ serviceYears ∧ (55 ≤ age ∨ femaleEmployee ∧ 50 ≤ age))

/-- Section 20. Captures section 22 dependency and ceiling on increase. -/
def pensionIncreaseWithinCap (c : Context) (section2Applies : Prop) (increasedBenefit statutoryCeiling : Rat) : Prop :=
  c.sectionApplies "20" ∧
    (section2Applies ∧ increasedBenefit ≤ statutoryCeiling)

/-- Section 21. Captures referenced redeemed or credited service category. -/
def serviceCreditTreatment (c : Context) (qualifyingRedeemedOrCreditedService : Prop) : Prop :=
  c.sectionApplies "21" ∧
    (qualifyingRedeemedOrCreditedService)

/-- Section 22. Captures the ceiling comparison. -/
def benefitCeiling (c : Context) (verifiedAggregate verifiedCeiling : Rat) : Prop :=
  c.sectionApplies "22" ∧
    (verifiedAggregate ≤ verifiedCeiling)

/-- Section 23. Captures the later redemption cohort for section 19(5.1). -/
def laterRedemptionCohort (c : Context) (firstParagraph51Pension : Prop) (redemptionDate : Nat) : Prop :=
  c.sectionApplies "23" ∧
    (firstParagraph51Pension ∧ 19911231 < redemptionDate)

/-- Section 24. Captures start month of reduction. -/
def reductionMonth (c : Context) (retiredAfter65 : Bool) (retirementMonth birthday65Month reductionStartMonth : Nat) : Prop :=
  c.sectionApplies "24" ∧
    (reductionStartMonth = (if retiredAfter65 then retirementMonth else birthday65Month) + 1)

/-- Section 25. Captures indexation dependency for increased pension. -/
def indexationCrossReferences (c : Context) (section20Increase r10IndexationRulesVerified : Prop) : Prop :=
  c.sectionApplies "25" ∧
    (section20Increase ∧ r10IndexationRulesVerified)

/-- Section 26. Captures external pension class for applying sections 24 and 25. -/
def otherPlanPensionCondition (c : Context) (receivesTeachersOrCivilServicePension : Prop) : Prop :=
  c.sectionApplies "26" ∧
    (receivesTeachersOrCivilServicePension)

/-- Section 27. Preserves dependency on incorporated R-10 provisions. -/
def externalPensionRules (c : Context) (applicableR10SectionsVerified : Prop) : Prop :=
  c.sectionApplies "27" ∧
    (applicableR10SectionsVerified)

/-- Section 27.1. Captures federal ceiling on Division I amounts. -/
def federalLimits (c : Context) (amount taxActCeiling : Rat) : Prop :=
  c.sectionApplies "27.1" ∧
    (amount ≤ taxActCeiling)

/-- Section 28. Captures pension payability start. -/
def retirementPayability (c : Context) (retirementDay firstPayableDay : Nat) : Prop :=
  c.sectionApplies "28" ∧
    (firstPayableDay = retirementDay)

/-- Section 29. Identifies eligible pension plan categories. -/
def priorPensionPlans (c : Context) (governmentRetirement teachersPension civilServicePension : Prop) : Prop :=
  c.sectionApplies "29" ∧
    (governmentRetirement ∨ teachersPension ∨ civilServicePension)

/-- Section 30. Captures late election for the section 29 route. -/
def lateElectionForSection29Cohort (c : Context) (section29Person : Prop) (electionDate : Nat) : Prop :=
  c.sectionApplies "30" ∧
    (section29Person ∧ 19870630 < electionDate)

/-- Section 30.1. Captures source pension for the sections 29 and 30 special rule. -/
def governmentPensionBaseline (c : Context) (governmentPlanPensionPayable : Prop) : Prop :=
  c.sectionApplies "30.1" ∧
    (governmentPlanPensionPayable)

/-- Section 31. Captures month-boundary end of pensioner payments. -/
def ordinaryDeathPaymentEndpoint (c : Context) (deathMonth firstMonthAfterEntitlement : Nat) : Prop :=
  c.sectionApplies "31" ∧
    (firstMonthAfterEntitlement = deathMonth + 1)

/-- Section 32. Captures one-half survivor amount on externally verified basis. -/
def survivorHalfPension (c : Context) (qualifiedSpouse : Prop) (verifiedAdjustedPension survivorPension : Rat) : Prop :=
  c.sectionApplies "32" ∧
    (qualifiedSpouse ∧ survivorPension = verifiedAdjustedPension / 2)

/-- Section 33. Captures formal relationship routes. -/
def formalSpousalRelationship (c : Context) (married civilUnion : Prop) : Prop :=
  c.sectionApplies "33" ∧
    (married ∨ civilUnion)

/-- Section 34. Captures spouse pension endpoint at next month boundary. -/
def spousePensionEnd (c : Context) (deathMonth firstMonthAfterEntitlement : Nat) : Prop :=
  c.sectionApplies "34" ∧
    (firstMonthAfterEntitlement = deathMonth + 1)

/-- Section 34.1. Captures refund trigger subject to sections 34.12 and 34.13. -/
def deathBeforeEligibilityRefund (c : Context) (diedBeforePensionEligibility qualificationsVerified : Prop) : Prop :=
  c.sectionApplies "34.1" ∧
    (diedBeforePensionEligibility ∧ qualificationsVerified)

/-- Section 34.1.1. Captures trigger for refund to successors. -/
def deathWithoutEntitledSpouse (c : Context) (pensionerDied entitledSpouse : Prop) : Prop :=
  c.sectionApplies "34.1.1" ∧
    (pensionerDied ∧ ¬ entitledSpouse)

/-- Section 34.1.2. Captures trigger for succession analysis. -/
def survivorPensionDeath (c : Context) (spouseDiedWhileReceivingDivisionIIIPension : Prop) : Prop :=
  c.sectionApplies "34.1.2" ∧
    (spouseDiedWhileReceivingDivisionIIIPension)

/-- Section 34.2. Captures short-service refund conditions. -/
def shortServiceRefund (c : Context) (ceasedMembership beforePensionEligibility : Prop) (creditedYears : Rat) : Prop :=
  c.sectionApplies "34.2" ∧
    (ceasedMembership ∧ beforePensionEligibility ∧ creditedYears < 2)

/-- Section 34.3. Captures entry conditions for possible refund. -/
def longerServiceRefundThreshold (c : Context) (ceasedMembership beforePensionAndDeferredEligibility : Prop) (creditedYears : Rat) : Prop :=
  c.sectionApplies "34.3" ∧
    (ceasedMembership ∧ beforePensionAndDeferredEligibility ∧ 2 ≤ creditedYears)

/-- Section 34.4. Captures return without refund. -/
def unrefundedReturn (c : Context) (section342Or343 appliesAgain refunded : Prop) : Prop :=
  c.sectionApplies "34.4" ∧
    (section342Or343 ∧ appliesAgain ∧ ¬ refunded)

/-- Section 34.5. Captures 211-day waiting period outside death cases. -/
def ordinaryRefundDay (c : Context) (notDeath : Prop) (lastCessation refundStart : Nat) : Prop :=
  c.sectionApplies "34.5" ∧
    (notDeath ∧ refundStart = lastCessation + 211)

/-- Section 34.6. Captures paid amounts and exempt contributions. -/
def includedContributionSources (c : Context) (paidAmount exemptContribution : Prop) : Prop :=
  c.sectionApplies "34.6" ∧
    (paidAmount ∨ exemptContribution)

/-- Section 34.7. Captures age-and-service cohort for deferred annuity. -/
def deferredAnnuityGate (c : Context) (ceasedBeforePensionEligibility : Prop) (age service : Rat) : Prop :=
  c.sectionApplies "34.7" ∧
    (ceasedBeforePensionEligibility ∧ 45 ≤ age ∧ 10 ≤ service)

/-- Section 34.8. Captures service category counted for eligibility. -/
def increaseServiceForAnnuity (c : Context) (eligibleForSection20Increase : Prop) : Prop :=
  c.sectionApplies "34.8" ∧
    (eligibleForSection20Increase)

/-- Section 34.9. Captures cancellation trigger. -/
def cancellationUponReturn (c : Context) (deferredAnnuity newPensionableEmploymentUnderPlan : Prop) : Prop :=
  c.sectionApplies "34.9" ∧
    (deferredAnnuity ∧ newPensionableEmploymentUnderPlan)

/-- Section 34.10. Captures the annual calculation method and sections 22 and 24. -/
def pensionMethodAndCrossReferences (c : Context) (pensionMethod sections22And24Applied : Prop) : Prop :=
  c.sectionApplies "34.10" ∧
    (pensionMethod ∧ sections22And24Applied)

/-- Section 34.11. Captures linked interest schedules. -/
def interestSchedules (c : Context) (interestAppliedUnderR10SchedulesVIAndVII : Prop) : Prop :=
  c.sectionApplies "34.11" ∧
    (interestAppliedUnderR10SchedulesVIAndVII)

/-- Section 34.12. Identifies refund adjustment issue when qualifying pension payments were made. -/
def priorPensionPaymentDeductionTrigger (c : Context) (refund qualifyingPriorPensionPayments : Prop) : Prop :=
  c.sectionApplies "34.12" ∧
    (refund ∧ qualifyingPriorPensionPayments)

/-- Section 34.13. Captures comparison between acquisition cost with interest and pension credit payments. -/
def pensionCreditDeathComparison (c : Context) (beneficiaryDied : Prop) (verifiedCostWithInterest verifiedPaidValue : Rat) : Prop :=
  c.sectionApplies "34.13" ∧
    (beneficiaryDied ∧ verifiedPaidValue < verifiedCostWithInterest)

/-- Section 34.14. Captures annual compounding and source of period rates. -/
def annualCompounding (c : Context) (compoundedAnnually scheduleVIRatesVerified : Prop) : Prop :=
  c.sectionApplies "34.14" ∧
    (compoundedAnnually ∧ scheduleVIRatesVerified)

/-- Section 34.15. Captures limited entitlement to a percentage of interest for affected contributions. -/
def limitedInterestPercentage (c : Context) (verifiedPercentageApplied : Prop) : Prop :=
  c.sectionApplies "34.15" ∧
    (verifiedPercentageApplied)

/-- Section 34.16. Identifies excluded category for deemed contribution timing. -/
def nontransferPlanContributionException (c : Context) (paidUnderPlanFromWhichServiceWasTransferred : Prop) : Prop :=
  c.sectionApplies "34.16" ∧
    (paidUnderPlanFromWhichServiceWasTransferred)

/-- Section 34.17. Preserves dependency on external statutory refund rules. -/
def externalRefundRules (c : Context) (verifiedIncorporatedRefundProvisions : Prop) : Prop :=
  c.sectionApplies "34.17" ∧
    (verifiedIncorporatedRefundProvisions)

/-- Section 35. Captures application gate and section 36 exclusion to applicable extent. -/
def beneficiaryApplicationGate (c : Context) (beneficiary applied section36Exception : Prop) : Prop :=
  c.sectionApplies "35" ∧
    (beneficiary ∧ applied ∧ ¬ section36Exception)

/-- Section 35.0.1. Captures temporal requirement for waiver. -/
def waiverBeforeDeath (c : Context) (qualifiedSpouse : Prop) (waiverDay deathDay : Nat) : Prop :=
  c.sectionApplies "35.0.1" ∧
    (qualifiedSpouse ∧ waiverDay < deathDay)

/-- Section 35.1. Captures July 11, 1997 deadline. -/
def temporaryApplicationDeadline (c : Context) (receivedByCommission : Prop) (receiptDate : Nat) : Prop :=
  c.sectionApplies "35.1" ∧
    (receivedByCommission ∧ receiptDate ≤ 19970711)

/-- Section 35.2. Captures ordinary retirement deadline for specified cohort. -/
def ordinaryTemporaryRetirementDeadline (c : Context) (paragraph1Met eligibleBeforeJuly2 : Prop) (retirementDate : Nat) : Prop :=
  c.sectionApplies "35.2" ∧
    (paragraph1Met ∧ eligibleBeforeJuly2 ∧ retirementDate ≤ 19970702)

/-- Section 35.3. Captures ordinary sunset boundary for unused measures. -/
def ordinarySunset (c : Context) (didNotUseMeasures : Prop) (date : Nat) : Prop :=
  c.sectionApplies "35.3" ∧
    (didNotUseMeasures ∧ date ≤ 19970702)

/-- Section 35.4. Captures age, combined total and membership conditions. -/
def combinedAgeAndService (c : Context) (memberAtRetirement : Prop) (age service : Rat) : Prop :=
  c.sectionApplies "35.4" ∧
    (memberAtRetirement ∧ 55 ≤ age ∧ 80 ≤ age + service)

/-- Section 35.5. Captures modified reduction cohort. -/
def alternativeReductionCohort (c : Context) (pensionUnderSection19Paragraph6 increaseUnderSection20 : Prop) : Prop :=
  c.sectionApplies "35.5" ∧
    (pensionUnderSection19Paragraph6 ∧ increaseUnderSection20)

/-- Section 35.6. Captures eligibility and death-before-expiry trigger. -/
def deathBeforeMeasureExpiry (c : Context) (couldUseMeasures : Prop) (deathDate expiryDate : Nat) : Prop :=
  c.sectionApplies "35.6" ∧
    (couldUseMeasures ∧ deathDate < expiryDate)

/-- Section 35.7. Captures cross-reference dependency for additions. -/
def additionalPensionAmounts (c : Context) (verifiedAmountsUnderIncorporatedSections : Prop) : Prop :=
  c.sectionApplies "35.7" ∧
    (verifiedAmountsUnderIncorporatedSections)

/-- Section 35.8. Captures committee duty to request actuarial work. -/
def actuarialRequest (c : Context) (r10PensionCommittee requestedActuarialWork : Prop) : Prop :=
  c.sectionApplies "35.8" ∧
    (r10PensionCommittee ∧ requestedActuarialWork)

/-- Section 35.9. Captures headroom requirement for added amounts. -/
def additionBelowCap (c : Context) (amountBeforeAddition ceiling : Rat) : Prop :=
  c.sectionApplies "35.9" ∧
    (amountBeforeAddition < ceiling)

/-- Section 36. Captures membership and statutory cross-reference. -/
def memberAccessToIncorporatedRules (c : Context) (planMember verifiedIncorporatedRules : Prop) : Prop :=
  c.sectionApplies "36" ∧
    (planMember ∧ verifiedIncorporatedRules)

/-- Section 37. Captures trigger for adapted R-10 Chapter VII rules. -/
def publicPlanReturnToWork (c : Context) (pensioner pensionableR10OrR121Employment : Prop) : Prop :=
  c.sectionApplies "37" ∧
    (pensioner ∧ pensionableR10OrR121Employment)

/-- Section 38. Identifies prior pension route to lifetime amount. -/
def priorPlanLifetimeAmount (c : Context) (teachersOrCivilServicePension section38Qualification : Prop) : Prop :=
  c.sectionApplies "38" ∧
    (teachersOrCivilServicePension ∧ section38Qualification)

/-- Section 39. Captures subtraction of statutory components. -/
def alternateAmountDifference (c : Context) (verifiedFirstAmount verifiedSecondAmount result : Rat) : Prop :=
  c.sectionApplies "39" ∧
    (result = verifiedFirstAmount - verifiedSecondAmount)

/-- Section 40. Captures 1.6% of $14,000 per untransferred teaching year. -/
def retainedTeachingBenefitAmount (c : Context) (eligibleTransferCohort : Prop) (untransferredTeachingYears benefit : Rat) : Prop :=
  c.sectionApplies "40" ∧
    (eligibleTransferCohort ∧ benefit = untransferredTeachingYears * 224)

/-- Section 41. Captures ordinary establishment age for section 39 amount and later-retirement override. -/
def ordinaryAlternatePaymentAge (c : Context) (femaleDeferredAnnuitant retiresAfter65 : Bool) (retirementAge resultingAge : Nat) : Prop :=
  c.sectionApplies "41" ∧
    (resultingAge = (if retiresAfter65 then retirementAge else if femaleDeferredAnnuitant then 60 else 65))

/-- Section 41.1. Captures listed family proceedings as trigger for partition-related process. -/
def courtApplicationEvent (c : Context) (listedFamilyProceedingCommenced : Prop) : Prop :=
  c.sectionApplies "41.1" ∧
    (listedFamilyProceedingCommenced)

/-- Section 41.1.1. Captures former cohabitation and civil-status conditions. -/
def formerCohabitingSpouseGate (c : Context) (ceasedLivingTogether neitherMarriedOrInCivilUnion : Prop) : Prop :=
  c.sectionApplies "41.1.1" ∧
    (ceasedLivingTogether ∧ neitherMarriedOrInCivilUnion)

/-- Section 41.2. Captures regulatory valuation requirement for partition and assignment. -/
def regulatoryValuation (c : Context) (benefitsEstablishedUnderRegulation : Prop) : Prop :=
  c.sectionApplies "41.2" ∧
    (benefitsEstablishedUnderRegulation)

/-- Section 41.3. Captures prescribed application and award trigger. -/
def paymentOnPrescribedApplication (c : Context) (prescribedApplication awardToSpouse : Prop) : Prop :=
  c.sectionApplies "41.3" ∧
    (prescribedApplication ∧ awardToSpouse)

/-- Section 41.4. Identifies property protected from alienation and seizure. -/
def protectedSums (c : Context) (sumPaid interestYielded resultingBenefits : Prop) : Prop :=
  c.sectionApplies "41.4" ∧
    (sumPaid ∨ interestYielded ∨ resultingBenefits)

/-- Section 41.5. Captures prior spousal payment as adjustment trigger. -/
def postPartitionPaymentAdjustmentTrigger (c : Context) (awardedSumsPaid : Prop) : Prop :=
  c.sectionApplies "41.5" ∧
    (awardedSumsPaid)

/-- Section 41.6. Captures extinction of other spousal benefits and cohabitation exception. -/
def extinctionFollowingPartition (c : Context) (separationFromBedAndBoard countedAccruedBenefits spouseObtainedPartition resumedCohabitation : Prop) : Prop :=
  c.sectionApplies "41.6" ∧
    (separationFromBedAndBoard ∧ countedAccruedBenefits ∧ spouseObtainedPartition ∧ ¬ resumedCohabitation)

end QuebecLaw.CertainTeachersPension.Provisions001To083
