namespace QuebecLaw.TeachersPension.Provisions068To134

/-- The legally applicable edition and its conditions must be verified. -/
def inApplicableEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- R-11, s. 28.5.9. Credit purchase uses R-10 §95 tariff and payments go to Consolidated Revenue Fund. -/
def pensionCreditTariffPayment (amountUnderR10Section95Tariff depositedToConsolidatedRevenueFund : Prop) : Prop :=
  amountUnderR10Section95Tariff ∧ depositedToConsolidatedRevenueFund

/-- R-11, s. 28.5.10. Add acquired credit to credited service for survivor eligibility even if installment payments unfinished. -/
def spouseEligibilityCreditedService (otherwiseCredited serviceForWhichPensionCreditGranted : Nat) : Nat :=
  otherwiseCredited + serviceForWhichPensionCreditGranted

/-- R-11, s. 28.5.11. R-10 §§73.1–73.7 apply with necessary changes. -/
def r10PensionCreditProvisionsApply (acquiredPensionCreditUnderDivision : Prop) : Prop :=
  acquiredPensionCreditUnderDivision

/-- R-11, s. 28.5.12. R-11 pays applicable management-plan member's accrued credit. -/
def managementPlanCreditPaymentGate (pensionCreditGrantedUnderDivision memberOfManagementPlanByFormerR10Provision : Prop) : Prop :=
  pensionCreditGrantedUnderDivision ∧ memberOfManagementPlanByFormerR10Provision

/-- R-11, s. 28.6. Partial funding calculation by actual minus counterfactual aggregate contributions. -/
def historicalFundingDifference (actualContributions hypotheticalContributions : Int) : Int :=
  actualContributions - hypotheticalContributions

/-- R-11, s. 29. Scaled exact three-band deduction with 40-year credited service exception. -/
def teacherAnnualContributionTimesTenThousand (pensionableSalary personalExemption maxPensionableEarnings : Nat) (hasFortyYearsCreditedService : Bool) : Nat :=
  if hasFortyYearsCreditedService then 0 else 808 * min pensionableSalary personalExemption + 628 * (min pensionableSalary maxPensionableEarnings - personalExemption) + 808 * (pensionableSalary - maxPensionableEarnings)

/-- R-11, s. 29.0.1. Deduction on certain short or limited unpaid absences unless qualifying program applies. -/
def unpaidAbsenceContribution (eligibleUnpaidAbsence thirtyConsecutiveDaysOrLess twentyPercentOrLessOfFullTime qualifyingTimeManagementProgram : Prop) : Prop :=
  eligibleUnpaidAbsence ∧ (thirtyConsecutiveDaysOrLess ∨ twentyPercentOrLessOfFullTime) ∧ ¬ qualifyingTimeManagementProgram

/-- R-11, s. 29.1. Insurer deducts §29 amount from qualifying lump sum absent credit-based exemption. -/
def insurerLumpSumDeduction (coveredMandatedInsuranceLumpSum section29SecondParagraphApplies : Prop) : Prop :=
  coveredMandatedInsuranceLumpSum ∧ ¬ section29SecondParagraphApplies

/-- R-11, s. 29.1.0.1. Employer withholds equivalent amount from paternity or adoption leave indemnity. -/
def parentalLeaveIndemnityWithholding (ordinaryWithholding actualWithholding : Nat) : Prop :=
  actualWithholding = ordinaryWithholding

/-- R-11, s. 29.1.1. Management personnel rate applies to covered employment with classification. -/
def managementEmploymentContributionRate (scheduleIEmployment withCorrespondingClassification : Prop) : Prop :=
  scheduleIEmployment ∧ withCorrespondingClassification

/-- R-11, s. 31. Standard matching concurrently with teacher contribution for non-listed employers. -/
def employerMatchingRemittance (employerNotListedInScheduleII_2 concurrentTeacherContributionRemittance : Prop) (teacherContribution employerPayment : Nat) : Prop :=
  employerNotListedInScheduleII_2 ∧ concurrentTeacherContributionRemittance ∧ employerPayment = teacherContribution

/-- R-11, s. 31.1. Insurer pays employer-equivalent amount concurrently in §29.1 case. -/
def insurerMatchingRemittance (section29_1Case concurrentTeacherContributionRemittance : Prop) (wouldOweAsEmployer actualPayment : Nat) : Prop :=
  section29_1Case ∧ concurrentTeacherContributionRemittance ∧ actualPayment = wouldOweAsEmployer

/-- R-11, s. 31.2. Payments under division must qualify under federal tax law. -/
def qualifyingEmployerPremiumRequired (paymentUnderDivision qualifyingEmployerPremium : Prop) : Prop :=
  paymentUnderDivision → qualifyingEmployerPremium

/-- R-11, s. 32. Eligibility branches based on cessation, age/service and qualifying disability. -/
def pensionEligibilityAtCessation (ceasedParticipation femaleTeacher qualifyingTotalPermanentDisability : Prop) (ageYears serviceYears : Nat) : Prop :=
  ceasedParticipation ∧ (65 ≤ ageYears ∨ 33 ≤ serviceYears ∨ (femaleTeacher ∧ 60 ≤ ageYears) ∨ (10 ≤ serviceYears ∧ 62 ≤ ageYears) ∨ (32 ≤ serviceYears ∧ 55 ≤ ageYears) ∨ qualifyingTotalPermanentDisability ∨ (femaleTeacher ∧ 10 ≤ serviceYears ∧ 58 ≤ ageYears) ∨ (22 ≤ serviceYears ∧ (55 ≤ ageYears ∨ (femaleTeacher ∧ 50 ≤ ageYears))))

/-- R-11, s. 33. School-year end entitlement if qualified within two months, except disability route. -/
def schoolYearEndPensionEntitlement (qualifiedWithinTwoMonthsAfterYearEnd qualifiesUnderSection32Paragraph6 : Prop) : Prop :=
  qualifiedWithinTwoMonthsAfterYearEnd ∧ ¬ qualifiesUnderSection32Paragraph6

/-- R-11, s. 33.1. Historical versions preserved for specified provisions when teacher ceased before 2010. -/
def pre2010RuleSelection (ceasedBeforeJan1_2010 : Prop) : Prop :=
  ceasedBeforeJan1_2010

/-- R-11, s. 33.2. 2 percent per credited year with distinct pre/post-1992 salary averages and total 40-year cap. -/
def pensionFormulaExact (salaryAverageUncapped salaryAverageCapped earlyYearsUnits laterYearsUnits yearUnitDenominator annualPension : Nat) : Prop :=
  0 < yearUnitDenominator ∧ earlyYearsUnits + laterYearsUnits ≤ 40 * yearUnitDenominator ∧ 50 * yearUnitDenominator * annualPension = salaryAverageUncapped * earlyYearsUnits + salaryAverageCapped * laterYearsUnits

/-- R-11, s. 33.3. Weighted average over selected contributory periods. -/
def weightedPensionAverageExact (weightedSalarySum totalContributoryUnits averageSalary : Nat) : Prop :=
  0 < totalContributoryUnits ∧ averageSalary * totalContributoryUnits = weightedSalarySum

/-- R-11, s. 35.1.1. Salary divided by eligible credited service before cap or applicable adjustments. -/
def pre2010SalaryAnnualizationExact (pensionableSalary creditedServiceUnits serviceUnitDenominator annualizedSalary : Nat) : Prop :=
  0 < serviceUnitDenominator ∧ 0 < creditedServiceUnits ∧ annualizedSalary * creditedServiceUnits = pensionableSalary * serviceUnitDenominator

/-- R-11, s. 35.1.2. Reinsert applicable excluded amount before applying annualized salary cap for second branch. -/
def lumpSumReinsertionBeforeSalaryCap (annualizedBeforeAdd excludedAmount section15_1Cap : Nat) : Nat :=
  min (annualizedBeforeAdd + excludedAmount) section15_1Cap

/-- R-11, s. 35.1.3. Subtract reinsertion before weighting and add after multiplication. -/
def annualizedSalaryAdjustedWeightExact (annualizedSalary priorAddition contributoryUnits unitDenominator weightedSalary : Nat) : Prop :=
  0 < unitDenominator ∧ priorAddition ≤ annualizedSalary ∧ weightedSalary * unitDenominator = (annualizedSalary - priorAddition) * contributoryUnits + priorAddition * unitDenominator

/-- R-11, s. 35.1.4. Contributory period denominator is 200 or 260 days depending on basis. -/
def contributoryYearDayBasis (dayBasis : Nat) : Prop :=
  dayBasis = 200 ∨ dayBasis = 260

/-- R-11, s. 35.1.5. Exclude related periods and salary from average where transferred on actuarially equivalent basis. -/
def priorPlanActuarialCreditExclusion (creditedOnActuariallyEquivalentBasis : Prop) : Prop :=
  creditedOnActuariallyEquivalentBasis

/-- R-11, s. 35.1.6. Adjusted salary plus allocated lump sum divided by harmonized service. -/
def post2009SalaryAnnualizationExact (adjustedSalary attributedLumpSum harmonizedServiceUnits serviceUnitDenominator annualizedSalary : Nat) : Prop :=
  0 < harmonizedServiceUnits ∧ 0 < serviceUnitDenominator ∧ annualizedSalary * harmonizedServiceUnits = (adjustedSalary + attributedLumpSum) * serviceUnitDenominator

/-- R-11, s. 35.1.7. Salary times applicable daily factor divided by contributory reference days. -/
def adjusted260DaySalaryExact (eligibleSalary dailyFactor referenceContributoryDays adjustedSalary : Nat) : Prop :=
  0 < referenceContributoryDays ∧ adjustedSalary * referenceContributoryDays = eligibleSalary * dailyFactor

/-- R-11, s. 35.1.8. Treat qualifying trailing pay as pensionable in year received even without credited service. -/
def cessationPayInFollowingYear (roleBasis260 ceasedAtYearEnd payForLastDaysReceivedFollowingYear : Prop) : Prop :=
  roleBasis260 ∧ ceasedAtYearEnd ∧ payForLastDaysReceivedFollowingYear

/-- R-11, s. 35.1.9. Exact result of T times N/200 times P minus A. -/
def adjusted200DaySalaryExact (basicFullTimeSalary contributoryDays proportionNumerator proportionDenominator absenceAdjustment adjustedSalary : Nat) : Prop :=
  0 < proportionDenominator ∧ (adjustedSalary + absenceAdjustment) * 200 * proportionDenominator = basicFullTimeSalary * contributoryDays * proportionNumerator

/-- R-11, s. 35.1.10. Subtract qualifying union-release pay from 260-day salary base. -/
def unionRelease260DaySalaryAdjustment (pensionableSalary paidByDesignatedBody adjustedBase : Nat) : Prop :=
  paidByDesignatedBody ≤ pensionableSalary ∧ adjustedBase = pensionableSalary - paidByDesignatedBody

/-- R-11, s. 35.1.11. Aggregate adjusted salaries for multiple jobs where total credited service at most one year and §35.1.12 does not apply. -/
def multipleEmploymentAdjustedSalary (adjustedSalaries : List Nat) : Nat :=
  adjustedSalaries.sum

/-- R-11, s. 35.1.12. Same-employer roles treated as one for adjusted salary only with aligned bases and calendars. -/
def multipleRolesDeemedSingleForSalary (simultaneous sameEmployer sameRemunerationBasis identicalSalaryReferencePeriodsOrCalendars : Prop) : Prop :=
  simultaneous ∧ sameEmployer ∧ sameRemunerationBasis ∧ identicalSalaryReferencePeriodsOrCalendars

/-- R-11, s. 35.1.13. Harmonized service equals adjusted days divided by reference-period contributory days. -/
def harmonized260DayServiceExact (roundedContributoryAndCreditedDayUnits denominatorDayUnits harmonizedUnits serviceUnitDenominator : Nat) : Prop :=
  0 < denominatorDayUnits ∧ 0 < serviceUnitDenominator ∧ harmonizedUnits * denominatorDayUnits = roundedContributoryAndCreditedDayUnits * serviceUnitDenominator

/-- R-11, s. 35.1.14. Harmonized service equals calendar-based contributory days divided by 200. -/
def harmonized200DayServiceExact (creditedDayUnits dayUnitDenominator harmonizedUnits serviceUnitDenominator : Nat) : Prop :=
  0 < dayUnitDenominator ∧ 0 < serviceUnitDenominator ∧ harmonizedUnits * 200 * dayUnitDenominator = creditedDayUnits * serviceUnitDenominator

/-- R-11, s. 35.1.15. Sum harmonized service for simultaneous jobs with credited service at most one year. -/
def multipleEmploymentHarmonizedService (harmonizedServiceUnitsByEmployment : List Nat) : Nat :=
  harmonizedServiceUnitsByEmployment.sum

/-- R-11, s. 35.1.16. Aligned simultaneous jobs deemed one for harmonized service. -/
def multipleRolesDeemedSingleForService (simultaneous sameEmployer sameRemunerationBasis identicalSalaryReferencePeriodsOrCalendars : Prop) : Prop :=
  simultaneous ∧ sameEmployer ∧ sameRemunerationBasis ∧ identicalSalaryReferencePeriodsOrCalendars

/-- R-11, s. 35.1.17. Eligible credited days divided by 200 or 260 according to remuneration basis. -/
def contributoryPeriodExact (basisDays eligibleDayUnits dayUnitDenominator periodUnits periodUnitDenominator : Nat) : Prop :=
  (basisDays = 200 ∨ basisDays = 260) ∧ 0 < dayUnitDenominator ∧ 0 < periodUnitDenominator ∧ periodUnits * basisDays * dayUnitDenominator = eligibleDayUnits * periodUnitDenominator

/-- R-11, s. 35.1.18. Government may prescribe contributory-period method for simultaneous jobs. -/
def multiEmploymentPeriodRegulation (simultaneousMultiplePensionableJobsInYear : Prop) : Prop :=
  simultaneousMultiplePensionableJobsInYear

/-- R-11, s. 35.1.19. Eligible transferred plan data feeds annualized salary and contributory periods, subject to exclusion. -/
def priorPlanDataUseGate (teacherServiceTransferredFromListedPlan creditedOnActuariallyEquivalentBasis : Prop) : Prop :=
  teacherServiceTransferredFromListedPlan ∧ ¬ creditedOnActuariallyEquivalentBasis

/-- R-11, s. 35.1.20. Allocate qualifying adjustments among related prior years. -/
def distributePriorYearLumpSum (includedInPensionableSalary paidAfter2006 relatesToEarlierYearAdjustment : Prop) : Prop :=
  includedInPensionableSalary ∧ paidAfter2006 ∧ relatesToEarlierYearAdjustment

/-- R-11, s. 36. Statutory $7,000 floor for §33.2(1) average salary. -/
def averageSalaryFloor (computedAverageCents : Nat) : Nat :=
  max computedAverageCents 700000

/-- R-11, s. 37. Section 32(7) early reduction of 0.5 percent per month. -/
def paragraphSevenEarlyReductionExact (monthsEarly basePensionCents reductionCents : Nat) : Prop :=
  200 * reductionCents = monthsEarly * basePensionCents

/-- R-11, s. 38. Ordinary 0.7 percent integration per covered credited year up to 35 years, applied to capped salary base. -/
def ordinaryIntegrationReductionExact (creditedYears averagePensionableSalary averageMaximumPensionableEarnings reduction : Nat) : Prop :=
  1000 * reduction = 7 * min creditedYears 35 * min averagePensionableSalary averageMaximumPensionableEarnings

/-- R-11, s. 39. Two exceptions from §38 reduction. -/
def integrationReductionException (retiredIn1966 retiredForDisabilityBeforeJan1_1970 : Prop) : Prop :=
  retiredIn1966 ∨ retiredForDisabilityBeforeJan1_1970

/-- R-11, s. 40.1. Specified pensions granted only within federal tax limits. -/
def taxPensionLimitCompliance (subdivision2Or2_0_1Amount withinIncomeTaxActLimits : Prop) : Prop :=
  subdivision2Or2_0_1Amount → withinIncomeTaxActLimits

/-- R-11, s. 41. Retirement date ordinarily starts entitlement to payment. -/
def pensionPaymentStart (retirementDay : Nat) : Nat :=
  retirementDay

/-- R-11, s. 41.1. Qualifying disability ends teacher status with deemed retirement tied to grant. -/
def disabilityDeemedRetirement (qualifiedForSection32Paragraph6 : Prop) : Prop :=
  qualifiedForSection32Paragraph6

/-- R-11, s. 42. Ending boundary on first day of month after death. -/
def pensionPaymentEnd (firstDayOfMonthFollowingDeath : Nat) : Nat :=
  firstDayOfMonthFollowingDeath

/-- R-11, s. 44. Half of appropriate base for spouse's life pension. -/
def survivingSpouseHalfPensionExact (applicableBasisPension survivorPension : Nat) : Prop :=
  2 * survivorPension = applicableBasisPension

/-- R-11, s. 45. Survivor right if deferred or other covered beneficiary dies before pension paid/payable. -/
def pendingPensionSpouseEligibility (coveredSection50Or53Beneficiary diesBeforePayableOrPaid : Prop) : Prop :=
  coveredSection50Or53Beneficiary ∧ diesBeforePayableOrPaid

/-- R-11, s. 45.1. 66 and two-thirds percent cap on defined unreduced survivor branches. -/
def survivingSpousePensionCap (baseAfterSection38 survivorPension : Nat) : Prop :=
  3 * survivorPension ≤ 2 * baseAfterSection38

/-- R-11, s. 46. Spouse includes marriage/civil union or qualifying de facto spouse. -/
def planSurvivingSpouse (marriedOrCivilUnion neitherMarriedNorCivilUnion threeYearConjugalRelationship publiclyRepresentedAsSpouse conjugalRelationshipDuringPriorYear qualifyingBirthOrAdoption : Prop) : Prop :=
  marriedOrCivilUnion ∨ (neitherMarriedNorCivilUnion ∧ ((threeYearConjugalRelationship ∧ publiclyRepresentedAsSpouse) ∨ (conjugalRelationshipDuringPriorYear ∧ qualifyingBirthOrAdoption)))

/-- R-11, s. 47. Age, unmarried status and enrollment gate for covered child. -/
def eligibleSurvivingChild (unmarried fullTimeAtDesignatedInstitution : Prop) (ageYears : Nat) : Prop :=
  unmarried ∧ (ageYears < 18 ∨ (ageYears < 21 ∧ fullTimeAtDesignatedInstitution))

end QuebecLaw.TeachersPension.Provisions068To134
