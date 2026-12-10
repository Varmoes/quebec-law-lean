import Std.Internal.Rat

namespace QuebecLaw.ManagementPersonnelPension.Provisions001To092

open Std.Internal (Rat)

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1. Selected Schedule I entry route for appropriately classified non-unionizable employees. -/
def ordinaryPlanCoverage (c : Context) (appointedOrHiredFrom2001 appropriatelyClassified listedNonunionEmployment : Prop) : Prop :=
  c.sectionApplies "1" ∧
    (appointedOrHiredFrom2001 ∧ appropriatelyClassified ∧ listedNonunionEmployment)

/-- Section 2. Continued coverage under qualifying pre-2001 order. -/
def continuedPre2001OrderCoverage (c : Context) (rregopNonunionMemberDecember312000 prescribedPre2001Order stillCoveredByOrder : Prop) : Prop :=
  c.sectionApplies "2" ∧
    (rregopNonunionMemberDecember312000 ∧ prescribedPre2001Order ∧ stillCoveredByOrder)

/-- Section 3. Selected age and regulation exclusions. -/
def selectedPlanExclusions (c : Context) (under18 becameEmployeeOnOrAfterAge71YearEnd excludedByRegulation : Prop) : Prop :=
  c.sectionApplies "3" ∧
    (under18 ∨ becameEmployeeOnOrAfterAge71YearEnd ∨ excludedByRegulation)

/-- Section 4. Employee classification and qualified pensioner exception. -/
def ordinaryEmployeeDeeming (c : Context) (planApplies pensioner applicablePensionerException : Prop) : Prop :=
  c.sectionApplies "4" ∧
    (planApplies ∧ (¬ pensioner ∨ applicablePensionerException))

/-- Section 5. Membership ends December 31 in calendar year turning 71. -/
def membershipEndAt71 (c : Context) (yearTurns71 year month day : Nat) : Prop :=
  c.sectionApplies "5" ∧
    (year = yearTurns71 ∧ month = 12 ∧ day = 31)

/-- Section 6. First-day membership rule for pensionable employment. -/
def ordinaryMembershipStart (c : Context) (firstPensionableEmploymentDay actualStart : Nat) : Prop :=
  c.sectionApplies "6" ∧
    (actualStart = firstPensionableEmploymentDay)

/-- Section 7. Schedule I pensionability requires at least 20 percent of full-time hours and corresponding classification. -/
def minimumScheduleOnePensionableTime (c : Context) (scheduleOneRole properClassification : Prop) (fullTimeShare : Rat) : Prop :=
  c.sectionApplies "7" ∧
    (scheduleOneRole ∧ properClassification ∧ 1 / 5 ≤ fullTimeShare)

/-- Section 7.1. Ordinary definition of absence without pay. -/
def ordinaryUnpaidAbsence (c : Context) (employmentConditionsProvide employerAuthorized unpaid otherwiseExpectedOrCouldWork : Prop) : Prop :=
  c.sectionApplies "7.1" ∧
    (employmentConditionsProvide ∧ employerAuthorized ∧ unpaid ∧ otherwiseExpectedOrCouldWork)

/-- Section 9. Participation continues while membership continues. -/
def ongoingParticipation (c : Context) (remainsMember participationContinues : Prop) : Prop :=
  c.sectionApplies "9" ∧
    (remainsMember → participationContinues)

/-- Section 9.1. Exclude periods with verified nonemployee status despite normally mandatory participation. -/
def nonemployeePeriodNotRecognized (c : Context) (decisionOrSettlementEstablishesNotEmployee participationRecognized : Prop) : Prop :=
  c.sectionApplies "9.1" ∧
    (decisionOrSettlementEstablishesNotEmployee → ¬ participationRecognized)

/-- Section 10. 24 months at or above 40 percent, otherwise 48 qualifying consecutive months. -/
def ordinaryQualificationPeriod (c : Context) (eligibleEmployment : Prop) (fullTimeShare : Rat) (consecutiveMonths : Nat) : Prop :=
  c.sectionApplies "10" ∧
    (eligibleEmployment ∧ (if 2 / 5 ≤ fullTimeShare then 24 else 48) ≤ consecutiveMonths)

/-- Section 10.1. Aggregate qualifying employment shares. -/
def aggregateConcurrentWorkShare (c : Context) (qualifyingConcurrentEmployments : Prop) (sumOfShares totalShare : Rat) : Prop :=
  c.sectionApplies "10.1" ∧
    (qualifyingConcurrentEmployments ∧ totalShare = sumOfShares)

/-- Section 10.2. Qualification balance doubles or halves upon qualifying change of work share. -/
def convertQualificationBalance (c : Context) (movesToLowShare movesToHighShare : Prop) (oldBalance newBalance : Rat) : Prop :=
  c.sectionApplies "10.2" ∧
    ((movesToLowShare ∧ newBalance = 2 * oldBalance) ∨ (movesToHighShare ∧ newBalance = oldBalance / 2))

/-- Section 11. Employment deemed held while on qualifying employment stability measure. -/
def qualificationDuringEmploymentStability (c : Context) (coveredEmploymentStabilityMeasure : Prop) : Prop :=
  c.sectionApplies "11" ∧
    (coveredEmploymentStabilityMeasure)

/-- Section 12. Qualification period starts first day of qualifying employment. -/
def qualificationStartDate (c : Context) (firstDayHoldingSection7Employment qualificationStart : Nat) : Prop :=
  c.sectionApplies "12" ∧
    (qualificationStart = firstDayHoldingSection7Employment)

/-- Section 13. Qualification and additional period deemed complete at qualifying death. -/
def deemedQualificationOnDeath (c : Context) (diedBeforeQualificationOrAdditionalPeriod heldQualifyingEmploymentAtDeath : Prop) : Prop :=
  c.sectionApplies "13" ∧
    (diedBeforeQualificationOrAdditionalPeriod ∧ heldQualifyingEmploymentAtDeath)

/-- Section 14. Selected former RREGOP non-unionizable transition for completed 24 months. -/
def formerNonunionizableQualification (c : Context) (coveredUnderSection1SecondParagraphOr2 completedRegulatory24Months : Prop) : Prop :=
  c.sectionApplies "14" ∧
    (coveredUnderSection1SecondParagraphOr2 ∧ completedRegulatory24Months)

/-- Section 15. Count qualifying pre-2001 employment in former 24-month period. -/
def includePre2001QualificationPeriod (c : Context) (memberWithinHistoricalTarget pre2001PeriodQualifiedUnderHistoricalRule included : Prop) : Prop :=
  c.sectionApplies "15" ∧
    (memberWithinHistoricalTarget ∧ pre2001PeriodQualifiedUnderHistoricalRule → included)

/-- Section 16. Trigger for ending qualification under unionizable employment rule. -/
def ceaseQualificationOnUnionizableEmployment (c : Context) (holdsUnionizableEmployment statutoryConditionsMet : Prop) : Prop :=
  c.sectionApplies "16" ∧
    (holdsUnionizableEmployment ∧ statutoryConditionsMet)

/-- Section 17. Coverage ends on last day of qualifying employment. -/
def lastQualifyingEmploymentCoverageEnd (c : Context) (lastDayHoldingSection7Employment finalCoverageDay : Nat) : Prop :=
  c.sectionApplies "17" ∧
    (finalCoverageDay = lastDayHoldingSection7Employment)

/-- Section 18. Regulation may recognize prior non-union service for statutory periods. -/
def recognizePriorNonunionService (c : Context) (governmentRegulation qualifyingNonunionService recognizedForQualificationOr60Months : Prop) : Prop :=
  c.sectionApplies "18" ∧
    (governmentRegulation ∧ qualifyingNonunionService ∧ recognizedForQualificationOr60Months)

/-- Section 18.1. Deemed qualification and completion of applicable additional period on qualifying appointment. -/
def appointedPersonDeemedQualified (c : Context) (governmentOrderAppointmentOrAssemblyResolution planMembershipUnderOrderOrResolution : Prop) : Prop :=
  c.sectionApplies "18.1" ∧
    (governmentOrderAppointmentOrAssemblyResolution ∧ planMembershipUnderOrderOrResolution)

/-- Section 19. Continued membership during qualifying basic long-term insurance. -/
def continueMembershipDuringBasicInsurance (c : Context) (qualifiedPlanMember receivesMandatoryBasicLongTermInsurance : Prop) : Prop :=
  c.sectionApplies "19" ∧
    (qualifiedPlanMember ∧ receivesMandatoryBasicLongTermInsurance)

/-- Section 19.2. Continued membership of covered prosecutor during supplementary insurance. -/
def continueMembershipDuringProsecutorInsurance (c : Context) (prosecutor qualifiedPlanMember receivesMandatorySupplementaryInsurance : Prop) : Prop :=
  c.sectionApplies "19.2" ∧
    (prosecutor ∧ qualifiedPlanMember ∧ receivesMandatorySupplementaryInsurance)

/-- Section 20. Selected alternative coverage for specified Schedule II persons. -/
def scheduleTwoSpecialCoverage (c : Context) (scheduleTwoEmployeeOrPerson properlyClassifiedScheduleOneNonunionEmployment satisfiesSpecificRule : Prop) : Prop :=
  c.sectionApplies "20" ∧
    (scheduleTwoEmployeeOrPerson ∧ properlyClassifiedScheduleOneNonunionEmployment ∧ satisfiesSpecificRule)

/-- Section 21. Selected qualified employment and remuneration route. -/
def selectedSalaryThresholdCoverage (c : Context) (appropriatelyClassifiedScheduleOneNonunionEmployment satisfiesStatutoryRemunerationCondition : Prop) : Prop :=
  c.sectionApplies "21" ∧
    (appropriatelyClassifiedScheduleOneNonunionEmployment ∧ satisfiesStatutoryRemunerationCondition)

/-- Section 22. Coverage trigger on return to supplemental-plan employment. -/
def formerSupplementalMemberCoverage (c : Context) (ceasedSupplementalMembership laterPensionableEmploymentUnderThatPlan : Prop) : Prop :=
  c.sectionApplies "22" ∧
    (ceasedSupplementalMembership ∧ laterPensionableEmploymentUnderThatPlan)

/-- Section 22.1. Research centre eligibility routes tied to employment and budget. -/
def researchCentrePlanCoverage (c : Context) (researchCentreEmployment remunerationFromCentreBudget notSecondParagraphExcepted remainingConditionsMet : Prop) : Prop :=
  c.sectionApplies "22.1" ∧
    (researchCentreEmployment ∧ remunerationFromCentreBudget ∧ notSecondParagraphExcepted ∧ remainingConditionsMet)

/-- Section 22.2. Research centre classification by governance cross-reference. -/
def researchCentreDefinition (c : Context) (qualifyingResearchOrganization listedInGovernanceSections88Through91 : Prop) : Prop :=
  c.sectionApplies "22.2" ∧
    (qualifyingResearchOrganization ∧ listedInGovernanceSections88Through91)

/-- Section 23. Special Government rules for designated classes subject to Chapter VIII. -/
def specialDesignatedClassRules (c : Context) (governmentDesignatedClass establishedSpecialProvision preservesChapterVIII : Prop) : Prop :=
  c.sectionApplies "23" ∧
    (governmentDesignatedClass ∧ establishedSpecialProvision ∧ preservesChapterVIII)

/-- Section 24. Special pension plan for designated excluded full-time classes. -/
def specialFullTimePensionPlan (c : Context) (designatedFullTimeClass excludedUnderSection3Paragraph7 governmentEstablishedPlan : Prop) : Prop :=
  c.sectionApplies "24" ∧
    (designatedFullTimeClass ∧ excludedUnderSection3Paragraph7 ∧ governmentEstablishedPlan)

/-- Section 24.1. Government order identifying authority to confirm classification. -/
def confirmationOfNonunionizableClassification (c : Context) (governmentOrder identifiesAuthorizedPerson employmentDesignatedScheduleOne : Prop) : Prop :=
  c.sectionApplies "24.1" ∧
    (governmentOrder ∧ identifiesAuthorizedPerson ∧ employmentDesignatedScheduleOne)

/-- Section 25. Ordinary annual pensionable salary equals paid basic salary. -/
def ordinaryPensionableSalary (c : Context) (ordinaryEmploymentCase : Prop) (basicSalaryPaid pensionableSalary : Rat) : Prop :=
  c.sectionApplies "25" ∧
    (ordinaryEmploymentCase ∧ pensionableSalary = basicSalaryPaid)

/-- Section 25.1. Later payment for last days of membership attributed to service year. -/
def yearEndSalaryAttribution (c : Context) (ceasesAtYearEnd paymentEarlyFollowingYear forLastCreditedDays : Prop) (serviceYear attributedYear : Nat) : Prop :=
  c.sectionApplies "25.1" ∧
    (ceasesAtYearEnd ∧ paymentEarlyFollowingYear ∧ forLastCreditedDays ∧ attributedYear = serviceYear)

/-- Section 26. Prior-year adjustment included in payment year even without service credited. -/
def lumpSumPaymentYearAttribution (c : Context) (qualifyingPriorYearAdjustment : Prop) (paymentYear attributedYear : Nat) : Prop :=
  c.sectionApplies "26" ∧
    (qualifyingPriorYearAdjustment ∧ attributedYear = paymentYear)

/-- Section 27. Combine employer salary with covered paid-release remuneration. -/
def paidAssociationOrUnionReleaseSalary (c : Context) (qualifyingPaidRelease : Prop) (employerSalary eligibleAssociationOrBodyPay pensionableSalary : Rat) : Prop :=
  c.sectionApplies "27" ∧
    (qualifyingPaidRelease ∧ pensionableSalary = employerSalary + eligibleAssociationOrBodyPay)

/-- Section 28. Qualifying basic salary is floor for annual pensionable salary. -/
def pensionableSalaryBasicFloor (c : Context) (basicSalaryEligibleForFloor pensionableSalary : Rat) : Prop :=
  c.sectionApplies "28" ∧
    (basicSalaryEligibleForFloor ≤ pensionableSalary)

/-- Section 28.1. Impute salary for redeemed absence under section 38 or 118. -/
def redeemedUnpaidAbsenceSalary (c : Context) (redeemedUnder38Or118 : Prop) (salaryWouldHaveReceived pensionableSalary : Rat) : Prop :=
  c.sectionApplies "28.1" ∧
    (redeemedUnder38Or118 → pensionableSalary = salaryWouldHaveReceived)

/-- Section 29. Concurrent salary sum for at most one year of credited service. -/
def ordinaryConcurrentEmploymentSalary (c : Context) (creditedYears aggregateSalary pensionableSalary : Rat) : Prop :=
  c.sectionApplies "29" ∧
    (creditedYears ≤ 1 → pensionableSalary = aggregateSalary)

/-- Section 30. Full-year salary capped by federal defined-benefit limit. -/
def ordinaryPensionableSalaryCap (c : Context) (ordinaryFullYearApplies : Prop) (federalLimitSalary pensionableSalary : Rat) : Prop :=
  c.sectionApplies "30" ∧
    (ordinaryFullYearApplies → pensionableSalary ≤ federalLimitSalary)

/-- Section 30.1. Section 30 exclusion for years before 1992. -/
def definedBenefitCapReferenceYear (c : Context) (serviceYear : Nat) : Prop :=
  c.sectionApplies "30.1" ∧
    (1992 ≤ serviceYear)

/-- Section 31. Service fraction from eligible and prescribed annual days. -/
def serviceCreditFraction (c : Context) (eligibleDays annualDays creditedService : Rat) : Prop :=
  c.sectionApplies "31" ∧
    ((annualDays = 200 ∨ annualDays = 260) ∧ 0 ≤ eligibleDays ∧ eligibleDays ≤ annualDays ∧ creditedService = eligibleDays / annualDays)

/-- Section 32. Ordinary one-year credited service ceiling for concurrent employments with same employer. -/
def ordinarySameEmployerServiceCap (c : Context) (qualifyingConcurrentEmploymentSameEmployer : Prop) (creditedService : Rat) : Prop :=
  c.sectionApplies "32" ∧
    (qualifyingConcurrentEmploymentSameEmployer → creditedService ≤ 1)

/-- Section 33. Manage nonqualified simultaneous membership with combined one-year ceiling. -/
def concurrentManagementAndRREGOPCreditCap (c : Context) (notManagementQualified concurrentMemberOfBothPlans : Prop) (managementCredit rregopCredit : Rat) : Prop :=
  c.sectionApplies "33" ∧
    (notManagementQualified ∧ concurrentMemberOfBothPlans → managementCredit + rregopCredit ≤ 1)

/-- Section 33.1. Combined annual service limit with correctional peace officer plan. -/
def coordinateCorrectionalPlanService (c : Context) (correctionalPlanSection17Applies : Prop) (managementCredit correctionalCredit : Rat) : Prop :=
  c.sectionApplies "33.1" ∧
    (correctionalPlanSection17Applies → managementCredit + correctionalCredit ≤ 1)

/-- Section 34. Qualifying salary insurance periods can receive service credit. -/
def salaryInsuranceServiceCredit (c : Context) (qualifyingInsuranceOrStatutoryAlternative creditWithinRules : Prop) : Prop :=
  c.sectionApplies "34" ∧
    (qualifyingInsuranceOrStatutoryAlternative ∧ creditWithinRules)

/-- Section 34.1. Insurer pays mandatory long-term contributions through contract date. -/
def insurerContributionDuty (c : Context) (qualifiedBasicLongTermInsurance beforeContractEnd paidIntoPlan : Prop) : Prop :=
  c.sectionApplies "34.1" ∧
    (qualifiedBasicLongTermInsurance ∧ beforeContractEnd → paidIntoPlan)

/-- Section 35. One following year of membership when still disabled at end of two-year maximum. -/
def membershipAfterTwoYearInsurance (c : Context) (coveredBySection34TwoYearLimit disabledAtEnd withinFollowingYear : Prop) : Prop :=
  c.sectionApplies "35" ∧
    (coveredBySection34TwoYearLimit ∧ disabledAtEnd ∧ withinFollowingYear)

/-- Section 36. Up to 135 days credited without contributions. -/
def maternityServiceCredit (c : Context) (qualifyingMaternityOrPregnancyAbsence : Prop) (creditedDays : Rat) : Prop :=
  c.sectionApplies "36" ∧
    (qualifyingMaternityOrPregnancyAbsence ∧ 0 ≤ creditedDays ∧ creditedDays ≤ 135)

/-- Section 37. Fully compensated sick leave credit needs contributions unless forty years credited. -/
def sickLeaveContributionPrerequisite (c : Context) (fullyAccumulatedSickLeave compensatedDaysCredited contributionsPaid : Prop) (creditedYears : Rat) : Prop :=
  c.sectionApplies "37" ∧
    (fullyAccumulatedSickLeave ∧ compensatedDaysCredited → (contributionsPaid ∨ 40 ≤ creditedYears))

/-- Section 37.1. Eligible reference-period days over 260 for harmonization. -/
def harmonized260DayService (c : Context) (salaryReferencePeriodVerified : Prop) (eligibleDays harmonized : Rat) : Prop :=
  c.sectionApplies "37.1" ∧
    (salaryReferencePeriodVerified ∧ harmonized = eligibleDays / 260)

/-- Section 37.2. Aggregate harmonized service when combined credited service at most one year. -/
def sumConcurrentHarmonizedService (c : Context) (qualifyingConcurrent : Prop) (creditedYears aggregate harmonized : Rat) : Prop :=
  c.sectionApplies "37.2" ∧
    (qualifyingConcurrent ∧ creditedYears ≤ 1 → harmonized = aggregate)

/-- Section 37.3. Scale service by coordinated fraction under section 33.1. -/
def harmonizedServiceCorrectionalScaling (c : Context) (ordinaryHarmonized coordinatedCredit ordinaryCredit harmonized : Rat) : Prop :=
  c.sectionApplies "37.3" ∧
    (0 < ordinaryCredit ∧ harmonized = ordinaryHarmonized * coordinatedCredit / ordinaryCredit)

/-- Section 38. Redemption with strict day or share cutoffs for covered later absence. -/
def unpaidAbsenceRedemption (c : Context) (pensionableDuringAbsence appliedWithContributionCondition absenceEndedAfterJune2002 partTime : Prop) (consecutiveDays : Nat) (partTimeShare : Rat) : Prop :=
  c.sectionApplies "38" ∧
    (pensionableDuringAbsence ∧ appliedWithContributionCondition ∧ (absenceEndedAfterJune2002 → ((¬ partTime ∧ 30 < consecutiveDays) ∨ (partTime ∧ 1 / 5 < partTimeShare))))

/-- Section 39. Ordinary redemption cost equals 200 percent of prorated contributions. -/
def ordinaryUnpaidAbsenceRedemptionCost (c : Context) (ordinaryCostBranch : Prop) (proratedHypotheticalContributions cost : Rat) : Prop :=
  c.sectionApplies "39" ∧
    (ordinaryCostBranch ∧ cost = 2 * proratedHypotheticalContributions)

/-- Section 39.1. Half-cost redemption for qualifying family or protected absence. -/
def specialFamilyLeaveRedemptionCost (c : Context) (qualifyingFamilyOrProtectedLeave : Prop) (section39Amount cost : Rat) : Prop :=
  c.sectionApplies "39.1" ∧
    (qualifyingFamilyOrProtectedLeave ∧ cost = section39Amount / 2)

/-- Section 40. Cash, instalment, or permitted sick leave payment. -/
def redemptionPaymentOptions (c : Context) (cash authorizedInstallments accumulatedSickLeave allowedUnderEmploymentConditions : Prop) : Prop :=
  c.sectionApplies "40" ∧
    (cash ∨ authorizedInstallments ∨ (accumulatedSickLeave ∧ allowedUnderEmploymentConditions))

/-- Section 41. Ordinary deduction at prescribed rate on salary excess above statutory exemption. -/
def ordinaryEmployerContributionDeduction (c : Context) (coveredOrdinaryEmployee salaryAboveThreshold : Prop) (rate qualifyingSalaryExcess deduction : Rat) : Prop :=
  c.sectionApplies "41" ∧
    (coveredOrdinaryEmployee ∧ salaryAboveThreshold ∧ deduction = rate * qualifyingSalaryExcess)

/-- Section 41.1. Short unpaid absence deduction based on notional ordinary salary. -/
def shortAbsenceNotionalDeduction (c : Context) (qualifyingUnpaidAbsence partTime : Prop) (consecutiveDays : Nat) (partTimeShare notionalDeduction actualDeduction : Rat) : Prop :=
  c.sectionApplies "41.1" ∧
    (qualifyingUnpaidAbsence ∧ ((¬ partTime ∧ consecutiveDays ≤ 30) ∨ (partTime ∧ partTimeShare ≤ 1 / 5)) ∧ actualDeduction = notionalDeduction)

/-- Section 42. Four-point increase before legacy cohort cap. -/
def legacyContributionRateIncrease (c : Context) (coveredHistoricalElection : Prop) (ordinaryRate uncappedIncreasedRate : Rat) : Prop :=
  c.sectionApplies "42" ∧
    (coveredHistoricalElection ∧ uncappedIncreasedRate = ordinaryRate + 1 / 25)

/-- Section 43. Insurer withholds statutory amount from covered rehabilitation lump sum. -/
def rehabilitationInsurerDeduction (c : Context) (coveredSupplementaryMandatoryInsurance rehabilitativeSalaryProtectionLump exceptionUnder41 : Prop) (statutoryDeduction withheld : Rat) : Prop :=
  c.sectionApplies "43" ∧
    (coveredSupplementaryMandatoryInsurance ∧ rehabilitativeSalaryProtectionLump ∧ ¬ exceptionUnder41 → withheld = statutoryDeduction)

/-- Section 43.1. Parental-leave indemnity deduction equals otherwise applicable withholding. -/
def parentalIndemnityDeduction (c : Context) (coveredPaternityNonBirthingOrAdoptionIndemnity : Prop) (ordinaryHypotheticalDeduction withheld : Rat) : Prop :=
  c.sectionApplies "43.1" ∧
    (coveredPaternityNonBirthingOrAdoptionIndemnity → withheld = ordinaryHypotheticalDeduction)

/-- Section 43.2. Recompute deductions for specified salary adjustments. -/
def recomputePensionDeduction (c : Context) (listedConcurrentSalaryAdjustment recomputed : Prop) : Prop :=
  c.sectionApplies "43.2" ∧
    (listedConcurrentSalaryAdjustment → recomputed)

/-- Section 44. Ordinary contemporaneous employer match subject to Schedule IV. -/
def employerMatchesContribution (c : Context) (notScheduleFourEmployer contemporaneousRemittance : Prop) (employeeContribution matched : Rat) : Prop :=
  c.sectionApplies "44" ∧
    (notScheduleFourEmployer → contemporaneousRemittance ∧ matched = employeeContribution)

/-- Section 46. Insurer matches employee contributions under section 43. -/
def insurerMatchesContribution (c : Context) (section43Applies contemporaneousRemittance : Prop) (employeeContribution matched : Rat) : Prop :=
  c.sectionApplies "46" ∧
    (section43Applies → contemporaneousRemittance ∧ matched = employeeContribution)

/-- Section 47. Specified payments must be qualifying federal employer premiums. -/
def employerPremiumQualification (c : Context) (underSpecifiedSections qualifyingFederalPremium : Prop) : Prop :=
  c.sectionApplies "47" ∧
    (underSpecifiedSections → qualifyingFederalPremium)

/-- Section 48. Minister determines possible capitalization for undertakings and guarantees. -/
def capitalizableAmountsDetermination (c : Context) (governmentUndertakingsOrGuarantees ministerDeterminesCapitalizableAmount : Prop) : Prop :=
  c.sectionApplies "48" ∧
    (governmentUndertakingsOrGuarantees ∧ ministerDeterminesCapitalizableAmount)

/-- Section 49. First-paragraph pension routes including minimum ages and service. -/
def ordinaryPensionEligibility (c : Context) (ceasedMembership ordinaryFirstParagraphApplies reducedRouteConditionsMet : Prop) (age serviceYears : Rat) : Prop :=
  c.sectionApplies "49" ∧
    (ceasedMembership ∧ ordinaryFirstParagraphApplies ∧ (61 ≤ age ∨ (56 ≤ age ∧ 35 ≤ serviceYears) ∨ (58 ≤ age ∧ 90 ≤ age + serviceYears) ∨ (55 ≤ age ∧ reducedRouteConditionsMet)))

/-- Section 50. Qualifying teacher pension at school-year end if eligible within two months. -/
def teacherPensionAtSchoolYearEnd (c : Context) (eligibleTeacher qualifiesWithinTwoMonths : Prop) (schoolYearEnd grantDay : Nat) : Prop :=
  c.sectionApplies "50" ∧
    (eligibleTeacher ∧ qualifiesWithinTwoMonths ∧ grantDay = schoolYearEnd)

/-- Section 50.1. Historic applicable version for covered pre-2010 cessation. -/
def pre2010CessationVersion (c : Context) (cessationDate versionDate : Nat) : Prop :=
  c.sectionApplies "50.1" ∧
    (cessationDate < 20100101 ∧ versionDate = cessationDate)

/-- Section 50.2. Two-percent annual accrual with separate average salaries and 40-year cap. -/
def post2009AnnualPension (c : Context) (cessationAfter2009 : Prop) (pre1992Years laterYears uncappedAverage cappedAverage annualAmount : Rat) : Prop :=
  c.sectionApplies "50.2" ∧
    (cessationAfter2009 ∧ 0 ≤ pre1992Years ∧ 0 ≤ laterYears ∧ pre1992Years + laterYears ≤ 40 ∧ annualAmount = (pre1992Years * uncappedAverage + laterYears * cappedAverage) / 50)

/-- Section 50.3. Weighted statutory average of selected salaries over up to five years. -/
def weightedAveragePensionableSalary (c : Context) (highestSalarySelectionValid : Prop) (weightedSalaryTotal periodTotal averageSalary : Rat) : Prop :=
  c.sectionApplies "50.3" ∧
    (highestSalarySelectionValid ∧ 0 < periodTotal ∧ periodTotal ≤ 5 ∧ averageSalary = weightedSalaryTotal / periodTotal)

/-- Section 53.1. Uncapped pre-2010 annualized salary ratio. -/
def annualizePre2010UncappedSalary (c : Context) (pre2010 : Prop) (pensionableSalary eligibleCreditedService annualized : Rat) : Prop :=
  c.sectionApplies "53.1" ∧
    (pre2010 ∧ 0 < eligibleCreditedService ∧ annualized = pensionableSalary / eligibleCreditedService)

/-- Section 53.2. Restore qualifying adjustment after prescribed annualization. -/
def addBackQualifyingHistoricAdjustment (c : Context) (qualifyingAdjustment : Prop) (preAddBackAnnualizedSalary adjustment resultingSalary : Rat) : Prop :=
  c.sectionApplies "53.2" ∧
    (qualifyingAdjustment ∧ resultingSalary = preAddBackAnnualizedSalary + adjustment)

/-- Section 53.3. Remove separately treated add-on from weighting and restore afterward. -/
def weightedHistoricSalaryAdjustment (c : Context) (annualizedWithAddOn addOn contributoryPeriod weighted : Rat) : Prop :=
  c.sectionApplies "53.3" ∧
    (weighted = (annualizedWithAddOn - addOn) * contributoryPeriod + addOn)

/-- Section 53.4. Contributory period fraction for pre-2010 employment. -/
def pre2010ContributoryFraction (c : Context) (pre2010 : Prop) (eligibleDays yearBasis period : Rat) : Prop :=
  c.sectionApplies "53.4" ∧
    (pre2010 ∧ (yearBasis = 200 ∨ yearBasis = 260) ∧ 0 ≤ eligibleDays ∧ period = eligibleDays / yearBasis)

/-- Section 53.5. Use prior-plan data for qualifying credited service. -/
def qualifyingPriorPlanData (c : Context) (qualifyingPriorPlanService exceptionApplies previousPlanDataUsed : Prop) : Prop :=
  c.sectionApplies "53.5" ∧
    (qualifyingPriorPlanService ∧ ¬ exceptionApplies → previousPlanDataUsed)

/-- Section 53.6. Post-2009 salary ratio with harmonized service and allocated lump sums. -/
def annualizePost2009UncappedSalary (c : Context) (post2009 : Prop) (adjustedSalary allocatedLumpSum harmonizedService annualized : Rat) : Prop :=
  c.sectionApplies "53.6" ∧
    (post2009 ∧ 0 < harmonizedService ∧ annualized = (adjustedSalary + allocatedLumpSum) / harmonizedService)

/-- Section 53.7. 260-day adjusted salary linked to salary reference period. -/
def adjustedSalary260DayBasis (c : Context) (basis260 correctSalaryReferencePeriod adjustedSalaryFromReferencePeriod : Prop) : Prop :=
  c.sectionApplies "53.7" ∧
    (basis260 ∧ correctSalaryReferencePeriod ∧ adjustedSalaryFromReferencePeriod)

/-- Section 53.8. 200-day adjusted salary uses relevant school calendar parts. -/
def adjustedSalary200DayBasis (c : Context) (basis200 qualifyingSchoolCalendarParts adjustedSalaryFromCalendar : Prop) : Prop :=
  c.sectionApplies "53.8" ∧
    (basis200 ∧ qualifyingSchoolCalendarParts ∧ adjustedSalaryFromCalendar)

/-- Section 53.9. 260-day paid release designated-body pay deducted and treated as attributed lump sum. -/
def paidUnionReleaseAdjustment (c : Context) (basis260 qualifyingPaidUnionRelease : Prop) (pensionableSalary designatedBodyPay adjustedSalary attributedLumpSum : Rat) : Prop :=
  c.sectionApplies "53.9" ∧
    (basis260 ∧ qualifyingPaidUnionRelease ∧ adjustedSalary = pensionableSalary - designatedBodyPay ∧ attributedLumpSum = designatedBodyPay)

/-- Section 53.10. Aggregate associated adjusted salaries when at most one year of credit. -/
def ordinaryConcurrentAdjustedSalarySum (c : Context) (notGovernedBy53_11 concurrent : Prop) (totalCreditedService sumOfAdjustedSalaries adjusted : Rat) : Prop :=
  c.sectionApplies "53.10" ∧
    (notGovernedBy53_11 ∧ concurrent ∧ totalCreditedService ≤ 1 → adjusted = sumOfAdjustedSalaries)

/-- Section 53.11. Deem one employment for computation when bases and periods coincide. -/
def deemSingleEmploymentForAdjustedSalary (c : Context) (concurrentSameEmployer sameRemunerationBasis identicalCalendarOrReferencePeriods : Prop) : Prop :=
  c.sectionApplies "53.11" ∧
    (concurrentSameEmployer ∧ sameRemunerationBasis ∧ identicalCalendarOrReferencePeriods)

/-- Section 53.12. Scale adjusted salary by correctional plan coordination ratio. -/
def scaleAdjustedSalaryByCoordination (c : Context) (creditUnder33_1 : Prop) (ordinaryAdjusted coordinatedCredit ordinaryCredit adjusted : Rat) : Prop :=
  c.sectionApplies "53.12" ∧
    (creditUnder33_1 ∧ 0 < ordinaryCredit ∧ adjusted = ordinaryAdjusted * coordinatedCredit / ordinaryCredit)

/-- Section 53.13. Harmonize 200-day salary and credited days over relevant school-year parts. -/
def harmonization200DayBasis (c : Context) (basis200 schoolYearPartsVerified harmonizationReconcilesSalaryAndService : Prop) : Prop :=
  c.sectionApplies "53.13" ∧
    (basis200 ∧ schoolYearPartsVerified ∧ harmonizationReconcilesSalaryAndService)

/-- Section 53.14. Aggregate harmonized service for concurrent jobs with no more than one credited year. -/
def ordinaryConcurrentHarmonizedServiceSum (c : Context) (notGovernedBy53_15 concurrent : Prop) (creditedService sumOfHarmonizedServices resultingHarmonizedService : Rat) : Prop :=
  c.sectionApplies "53.14" ∧
    (notGovernedBy53_15 ∧ concurrent ∧ creditedService ≤ 1 → resultingHarmonizedService = sumOfHarmonizedServices)

end QuebecLaw.ManagementPersonnelPension.Provisions001To092
