import Std

namespace QuebecLaw.CivilServiceSuperannuation.Provisions093To184

/-- Applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  verifiedTemporalAndPlanScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.verifiedTemporalAndPlanScope

/-- Section 62.10. Pre-2010 service credited under listed plans uses the applicable 200- or 260-day basis after post-2009 cessation. -/
def pre2010TransferredServiceValuation (a : Applicability) (payBasisDays : Nat)  (ceasedAfter2009 pre2010TransferredTeachersOrCorrectionalService : Prop) : Prop :=
  a.verified ∧ (ceasedAfter2009 ∧ pre2010TransferredTeachersOrCorrectionalService ∧ (payBasisDays = 200 ∨ payBasisDays = 260))

/-- Section 62.11. Annualization of adjusted salary plus allocated lump sum over harmonized service, before section 62.1 limit. -/
def annualizedSalaryBeforeLimit (a : Applicability) (adjusted attributedLumpSum serviceNumerator serviceDenominator annualized : Nat) : Prop :=
  a.verified ∧ (0 < serviceNumerator ∧ 0 < serviceDenominator ∧ annualized * serviceNumerator = (adjusted + attributedLumpSum) * serviceDenominator)

/-- Section 62.12. 260-day adjusted salary after subtracting prior-year lump sum, using verified integral daily factor. -/
def adjusted260DaySalary (a : Applicability) (pensionable priorYearLumpSum dailyFactor contributoryDays adjusted : Nat) : Prop :=
  a.verified ∧ (priorYearLumpSum ≤ pensionable ∧ 0 < contributoryDays ∧ adjusted * contributoryDays = (pensionable - priorYearLumpSum) * dailyFactor)

/-- Section 62.13. Post-2009 year-end salary paid at start of next year belongs to payment year even with no new service. -/
def salaryWithoutCurrentService (a : Applicability) (uses260DayBasis ceasedAtYearEnd lastCreditedService paidAtStartOfNextYear : Prop) : Prop :=
  a.verified ∧ (uses260DayBasis ∧ ceasedAtYearEnd ∧ lastCreditedService ∧ paidAtStartOfNextYear)

/-- Section 62.14. 200-day annualized salary and contributory period route using verified imported methods. -/
def twoHundredDayValuation (a : Applicability) (post2009Service uses200DayBasis verifiedImportedMethod : Prop) : Prop :=
  a.verified ∧ (post2009Service ∧ uses200DayBasis ∧ verifiedImportedMethod)

/-- Section 62.15. Exclude designated body payments during paid union release and excess on unpaid release from adjusted salary. -/
def designatedBodySalaryTreatment (a : Applicability) (post2009Service uses260DayBasis paidByDesignatedBody paidUnionRelease excessOnUnpaidRelease : Prop) : Prop :=
  a.verified ∧ (post2009Service ∧ uses260DayBasis ∧ paidByDesignatedBody ∧ (paidUnionRelease ∨ excessOnUnpaidRelease))

/-- Section 62.16. Aggregate adjusted salaries for ordinary concurrent service not exceeding one year. -/
def aggregateAdjustedSalaries (a : Applicability) (individual : List Nat) (adjusted : Nat)  (simultaneous post2009 withinOneYear section6217Applies : Prop) : Prop :=
  a.verified ∧ (simultaneous ∧ post2009 ∧ withinOneYear ∧ ¬ section6217Applies ∧ adjusted = individual.sum)

/-- Section 62.17. Deem one employment for adjusted salary when employer, pay basis and relevant periods match. -/
def oneEmploymentForSalary (a : Applicability) (concurrent sameEmployer post2009 samePayBasis identicalReferencePeriodsOrCalendars : Prop) : Prop :=
  a.verified ∧ (concurrent ∧ sameEmployer ∧ post2009 ∧ samePayBasis ∧ identicalReferencePeriodsOrCalendars)

/-- Section 62.18. Scope and purpose of 260-day harmonized-service calculation. -/
def reconcileHarmonizedService (a : Applicability) (uses260DayBasis post2009 reconcilesAnnualSalary : Prop) : Prop :=
  a.verified ∧ (uses260DayBasis ∧ post2009 ∧ reconcilesAnnualSalary)

/-- Section 62.19. Aggregate harmonized service where total credited employment service does not exceed a year, using a common verified unit. -/
def aggregateHarmonizedService (a : Applicability) (credited : List Nat) (total : Nat)  (post2009 concurrent withinOneYear section6220Applies : Prop) : Prop :=
  a.verified ∧ (post2009 ∧ concurrent ∧ withinOneYear ∧ ¬ section6220Applies ∧ total = credited.sum)

/-- Section 62.20. Deem one employment for harmonized service when employer, pay basis and relevant periods match. -/
def oneEmploymentForHarmonizedService (a : Applicability) (concurrent sameEmployer post2009 samePayBasis identicalReferencePeriodsOrCalendars : Prop) : Prop :=
  a.verified ∧ (concurrent ∧ sameEmployer ∧ post2009 ∧ samePayBasis ∧ identicalReferencePeriodsOrCalendars)

/-- Section 62.21. Ordinary post-2009 260-day contributory period ratio using verified whole eligible days. -/
def contributoryPeriod260Day (a : Applicability) (eligibleDays numerator denominator : Nat) : Prop :=
  a.verified ∧ (0 < denominator ∧ 260 * numerator = denominator * eligibleDays)

/-- Section 62.22. Government may prescribe method for contributory period in covered concurrent-employment case. -/
def concurrentPeriodRegulation (a : Applicability) (ceasedAfter2009 simultaneousCoveredEmployment governmentRegulation : Prop) : Prop :=
  a.verified ∧ (ceasedAfter2009 ∧ simultaneousCoveredEmployment ∧ governmentRegulation)

/-- Section 62.23. Post-2009 correctional-plan credited service within verified transfer route for average salary. -/
def correctionalServiceTransferScope (a : Applicability) (post2009Service creditedUnderCorrectionalPlan countedByTransfer : Prop) : Prop :=
  a.verified ∧ (post2009Service ∧ creditedUnderCorrectionalPlan ∧ countedByTransfer)

/-- Section 62.24. Allocate lump-sum adjustments paid after 2006 among covered prior years. -/
def priorYearLumpSum (a : Applicability) (adjustsPriorYearSalary includedInPaymentYearSalary paidAfter2006 attributedToCoveredYears : Prop) : Prop :=
  a.verified ∧ (adjustsPriorYearSalary ∧ includedInPaymentYearSalary ∧ paidAfter2006 ∧ attributedToCoveredYears)

/-- Section 63.2. $7,000 floor for section 62.4 paragraph 1. -/
def averageSalaryFloor (a : Applicability) (annualSalaryCents : Nat) : Prop :=
  a.verified ∧ (700000 ≤ annualSalaryCents)

/-- Section 63.3. Reduction starts in month after later of age 65 and retirement, using serial months. -/
def reductionEffectiveMonth (a : Applicability) (monthAfter65 monthAfterRetirement appliesFrom : Nat) : Prop :=
  a.verified ∧ (appliesFrom = max monthAfter65 monthAfterRetirement)

/-- Section 63.4. Three historical exclusions from reduction. -/
def reductionException (a : Applicability) (retiredIn1966 disabilityBefore1970 sureteDepartedBeforeSeptember1971 : Prop) : Prop :=
  a.verified ∧ (retiredIn1966 ∨ disabilityBefore1970 ∨ sureteDepartedBeforeSeptember1971)

/-- Section 63.6. Add ten years for five or more years of qualifying employment as of statutory date. -/
def fullTenYearServiceAddition (a : Applicability) (eligibleMonths addedMonths : Nat)  (participatedOnRelevantDate ceased : Prop) : Prop :=
  a.verified ∧ (participatedOnRelevantDate ∧ ceased ∧ 60 ≤ eligibleMonths ∧ addedMonths = 120)

/-- Section 63.7. Government may count section 63.6 additional years for survivor benefits. -/
def survivorServiceAddition (a : Applicability) (governmentCountsAddition addedUnder636 survivorPension : Prop) : Prop :=
  a.verified ∧ (governmentCountsAddition ∧ addedUnder636 ∧ survivorPension)

/-- Section 63.7.1. Referenced computed benefits cannot exceed verified federal income tax limit. -/
def incomeTaxCap (a : Applicability) (computedPayable incomeTaxLimit : Nat) : Prop :=
  a.verified ∧ (computedPayable ≤ incomeTaxLimit)

/-- Section 63.8. Ordinary joint employment and benefits window from age 65 until statutory age-69 year cutoff. -/
def employmentAndBenefitsFrom65 (a : Applicability) (age : Nat)  (holdsPensionableEmployment beforeEndOfAge69Year : Prop) : Prop :=
  a.verified ∧ (65 ≤ age ∧ holdsPensionableEmployment ∧ beforeEndOfAge69Year)

/-- Section 64. Index pension annually at time prescribed under section 119 of Quebec Pension Plan Act. -/
def annualIndexingTiming (a : Applicability) (annualIndexation prescribedUnderQPP119 : Prop) : Prop :=
  a.verified ∧ (annualIndexation ∧ prescribedUnderQPP119)

/-- Section 64.1. Prorated first indexing by paid or payable days over days in applicable year, before rounding. -/
def firstIndexingProration (a : Applicability) (daysPaid daysInRelevantYear rateNumerator proratedNumerator : Nat) : Prop :=
  a.verified ∧ (0 < daysInRelevantYear ∧ daysPaid ≤ daysInRelevantYear ∧ proratedNumerator * daysInRelevantYear = rateNumerator * daysPaid)

/-- Section 65. Base scope for pre-2000 minimum pension, excluding child and section 83 pensions. -/
def historicalMinimumScope (a : Applicability) (creditedYears : Nat)  (grantedBefore2000 childPension section83Pension : Prop) : Prop :=
  a.verified ∧ (10 ≤ creditedYears ∧ grantedBefore2000 ∧ ¬ childPension ∧ ¬ section83Pension)

/-- Section 66. Interrupted service generally excluded unless verified exception applies. -/
def interruptedServiceExcluded (a : Applicability) (interrupted statutoryException : Prop) : Prop :=
  a.verified ∧ (interrupted ∧ ¬ statutoryException)

/-- Section 66.1. Application for credit for qualifying unpaid absence while holding pensionable employment. -/
def absenceCreditApplication (a : Applicability) (applied unpaidAbsence heldPensionableEmployment meetsApplicableConditions : Prop) : Prop :=
  a.verified ∧ (applied ∧ unpaidAbsence ∧ heldPensionableEmployment ∧ meetsApplicableConditions)

/-- Section 66.1.0.1. Credit route for qualifying unpaid absence starting after June 12, 1969 and before January 1, 2002. -/
def additionalAbsenceCreditApplication (a : Applicability) (startDateKey : Nat)  (applied unpaidAbsence heldPensionableEmployment : Prop) : Prop :=
  a.verified ∧ (applied ∧ unpaidAbsence ∧ heldPensionableEmployment ∧ 19690612 < startDateKey ∧ startDateKey < 20020101)

/-- Section 66.1.1. Prior teacher service credit route for person joining pension plan. -/
def teacherCreditTransfer (a : Applicability) (ceasedTeachersPlan nowCivilServicePlan serviceCreditableUnderRoute : Prop) : Prop :=
  a.verified ∧ (ceasedTeachersPlan ∧ nowCivilServicePlan ∧ serviceCreditableUnderRoute)

/-- Section 66.2. Timely redemption cost equals contributions otherwise withheld. -/
def timelyRedemptionCost (a : Applicability) (cost hypotheticalContributions : Nat)  (eligibleAbsence receivedWithinSixMonths : Prop) : Prop :=
  a.verified ∧ (eligibleAbsence ∧ receivedWithinSixMonths ∧ cost = hypotheticalContributions)

/-- Section 66.3. Redemption application within 180 days of the pension reduction decision for eligible prior credits. -/
def serviceReductionAdjustmentScope (a : Applicability) (daysAfterDecision : Nat)  (pensioner serviceReduced entitledOrWouldBeEntitledAtCessation applied : Prop) : Prop :=
  a.verified ∧ (pensioner ∧ serviceReduced ∧ entitledOrWouldBeEntitledAtCessation ∧ applied ∧ daysAfterDecision ≤ 180)

/-- Section 67. Post-1988 maternity leave credit without contributions, capped at 135 contributory days. -/
def maternityCreditCeiling (a : Applicability) (creditedContributoryDays : Nat)  (leaveBeganAfter1988 noContributions : Prop) : Prop :=
  a.verified ∧ (leaveBeganAfter1988 ∧ noContributions ∧ creditedContributoryDays ≤ 135)

/-- Section 67.1. Up to 90 days for qualifying service gap. -/
def makeUpServiceCeiling (a : Applicability) (addedDays : Nat)  (eligibleGap post1978Service : Prop) : Prop :=
  a.verified ∧ (eligibleGap ∧ post1978Service ∧ addedDays ≤ 90)

/-- Section 67.2. Prior service recognized for entitlement only in specified plans. -/
def entitlementOnlyPriorService (a : Applicability) (recognizedOnlyForEntitlement priorTeachersOrCorrectionalPlan : Prop) : Prop :=
  a.verified ∧ (recognizedOnlyForEntitlement ∧ priorTeachersOrCorrectionalPlan)

/-- Section 68. Ordinary pension payable from eligible officer’s retirement date. -/
def paymentBeginsAtRetirement (a : Applicability) (retirementDay payableDay : Nat)  (entitled : Prop) : Prop :=
  a.verified ∧ (entitled ∧ payableDay = retirementDay)

/-- Section 68.1. Total permanent disability route ceases officer status and deems retirement. -/
def disabilityRetirementDeeming (a : Applicability) (eligibleUnderSection56TotalPermanentDisability : Prop) : Prop :=
  a.verified ∧ (eligibleUnderSection56TotalPermanentDisability)

/-- Section 69. 7.25% withholding on first verified salary bracket, before rounding. -/
def baseContributionBracket (a : Applicability) (pensionableBracket withheld : Nat) : Prop :=
  a.verified ∧ (10000 * withheld = 725 * pensionableBracket)

/-- Section 69.0.0.1. Withhold amount that would have applied without qualifying absence. -/
def absenceEquivalentContribution (a : Applicability) (withheld hypothetical : Nat)  (qualifyingAbsence : Prop) : Prop :=
  a.verified ∧ (qualifyingAbsence ∧ withheld = hypothetical)

/-- Section 69.0.1. Insurer deduction from mandatory plan lump sum subject to section 69 exception. -/
def insurerContributionDeduction (a : Applicability) (mandatorySupplementaryPlan lumpSumBenefit exceptionUnder69 : Prop) : Prop :=
  a.verified ∧ (mandatorySupplementaryPlan ∧ lumpSumBenefit ∧ ¬ exceptionUnder69)

/-- Section 69.0.1.1. Paternity or adoption indemnity withholding equals amount without leave. -/
def leaveIndemnityDeduction (a : Applicability) (withheld hypothetical : Nat)  (paternityOrAdoptionIndemnity : Prop) : Prop :=
  a.verified ∧ (paternityOrAdoptionIndemnity ∧ withheld = hypothetical)

/-- Section 69.0.2. Coverage of contribution rate reduction and exclusion of specified purposes. -/
def managementRateReductionScope (a : Applicability) (matchingScheduleIEmployment contributionCalculation excludedPurpose : Prop) : Prop :=
  a.verified ∧ (matchingScheduleIEmployment ∧ contributionCalculation ∧ ¬ excludedPurpose)

/-- Section 72. Ordinary matching payment to Retraite Québec with officer contributions. -/
def ordinaryEmployerRemittance (a : Applicability) (paid officerContribution : Nat)  (notScheduleII2 ordinaryRoute paidWithOfficerRemittance : Prop) : Prop :=
  a.verified ∧ (notScheduleII2 ∧ ordinaryRoute ∧ paidWithOfficerRemittance ∧ paid = officerContribution)

/-- Section 72.2. Insurer pays matching employer-equivalent amount when sending contributions. -/
def insurerMatchingRemittance (a : Applicability) (paid hypotheticalEmployerContribution : Nat)  (section6901Case paidWithContributions : Prop) : Prop :=
  a.verified ∧ (section6901Case ∧ paidWithContributions ∧ paid = hypotheticalEmployerContribution)

/-- Section 72.3. Payments under specified provisions must qualify as employer premiums. -/
def qualifyingEmployerPremium (a : Applicability) (paidUnder72FirstParagraphOr722 qualifyingPremiumForTax : Prop) : Prop :=
  a.verified ∧ (paidUnder72FirstParagraphOr722 → qualifyingPremiumForTax)

/-- Section 74. Retraite Québec may commute covered pensions of at most $811 annually on application. -/
def eligibleCashCommutation (a : Applicability) (annualCents : Nat)  (beneficiary applied pensionPayable excludedBy638 childPension disabilityPension : Prop) : Prop :=
  a.verified ∧ (beneficiary ∧ applied ∧ pensionPayable ∧ ¬ excludedBy638 ∧ ¬ childPension ∧ ¬ disabilityPension ∧ annualCents ≤ 81100)

/-- Section 76. Ordinary spouse pension of 60% on verified reduced pension basis. -/
def ordinarySpouseLifePension (a : Applicability) (adjustedBasis spousePension : Nat)  (survivorQualified reducedBasisRoute : Prop) : Prop :=
  a.verified ∧ (survivorQualified ∧ reducedBasisRoute ∧ 100 * spousePension = 60 * adjustedBasis)

/-- Section 77. Marriage, civil union and three-year publicly represented conjugal route. -/
def ordinarySpouseRecognition (a : Applicability) (yearsCohabiting : Nat)  (marriage civilUnion neitherInMarriageOrCivilUnion conjugalImmediatelyBeforeDeath publiclyRepresented : Prop) : Prop :=
  a.verified ∧ (marriage ∨ civilUnion ∨ (neitherInMarriageOrCivilUnion ∧ conjugalImmediatelyBeforeDeath ∧ 3 ≤ yearsCohabiting ∧ publiclyRepresented))

/-- Section 78. Child pension age gate, including qualified full-time students under 21. -/
def childAgeAndStudyGate (a : Applicability) (age : Nat)  (unmarried fullTime designatedInstitution : Prop) : Prop :=
  a.verified ∧ (unmarried ∧ (age < 18 ∨ (age < 21 ∧ fullTime ∧ designatedInstitution)))

/-- Section 79. Pension for child under 18 paid to person of whom child is dependent. -/
def minorPensionPayee (a : Applicability) (age : Nat)  (paidToPersonSupportingChild : Prop) : Prop :=
  a.verified ∧ (age < 18 → paidToPersonSupportingChild)

/-- Section 80. Survivor pension runs until first day of month after cessation of eligibility. -/
def survivorPensionEnd (a : Applicability) (endDay firstDayNextMonth : Nat)  (entitlementCeased : Prop) : Prop :=
  a.verified ∧ (entitlementCeased ∧ endDay = firstDayNextMonth)

/-- Section 81. Deduct verified pension benefits in contribution refund computation. -/
def refundReducedByPriorPensions (a : Applicability) (contributions priorBenefits refund : Nat) : Prop :=
  a.verified ∧ (priorBenefits ≤ contributions ∧ refund = contributions - priorBenefits)

/-- Section 82. Ordinary refund branch upon cessation before pension or deferred-only entitlement. -/
def ordinaryRefundEligibility (a : Applicability) (ceasedParticipating pensionEntitled onlyDeferredPension remainsMember : Prop) : Prop :=
  a.verified ∧ (ceasedParticipating ∧ ¬ pensionEntitled ∧ ¬ onlyDeferredPension ∧ ¬ remainsMember)

/-- Section 82.1. Include paid contributions and verified exempt contributions in refundable base. -/
def reimbursableContributionBase (a : Applicability) (paid exempt aggregate : Nat) : Prop :=
  a.verified ∧ (aggregate = paid + exempt)

/-- Section 82.2. No interest in refund for contributions transferred by statutory agreement. -/
def transferWithoutRefundInterest (a : Applicability) (transferredUnderAuthorizedAgreement : Prop) : Prop :=
  a.verified ∧ (transferredUnderAuthorizedAgreement)

/-- Section 82.3. Prescribed refund application filed with Retraite Québec. -/
def fileRefundClaim (a : Applicability) (filedWithRetraiteQuebec usesPrescribedForm : Prop) : Prop :=
  a.verified ∧ (filedWithRetraiteQuebec ∧ usesPrescribedForm)

/-- Section 82.4. Validity of waiver or revocation, including receipt before death and complete benefits scope. -/
def validSpouseWaiverOrRevocation (a : Applicability) (allSpousalBenefits receivedBeforeDeath noticeContainsRequiredInformation : Prop) : Prop :=
  a.verified ∧ (allSpousalBenefits ∧ receivedBeforeDeath ∧ noticeContainsRequiredInformation)

/-- Section 83. Deferred-only entitlement upon cessation after ten-year qualifying service and before ordinary pension eligibility. -/
def ordinaryDeferredOnlyEligibility (a : Applicability) (creditedYears : Nat)  (ceased ordinaryPensionEligible excludedTransferredService : Prop) : Prop :=
  a.verified ∧ (10 ≤ creditedYears ∧ ceased ∧ ¬ ordinaryPensionEligible ∧ ¬ excludedTransferredService)

/-- Section 84. Age-based deferred pension commencement routes. -/
def deferredAgeGate (a : Applicability) (age : Nat)  (femaleOfficer : Prop) : Prop :=
  a.verified ∧ (65 ≤ age ∨ (femaleOfficer ∧ 60 ≤ age))

/-- Section 85. Pension route based on credited service when Assembly membership begins before grant. -/
def assemblyMemberPensionRoute (a : Applicability) (becameAssemblyMember beforePensionGranted creditedService : Prop) : Prop :=
  a.verified ∧ (becameAssemblyMember ∧ beforePensionGranted ∧ creditedService)

/-- Section 86. Spouse and child pensions become payable if death precedes commencement under sections 84 and 85. -/
def survivorsBeforeDeferredPayment (a : Applicability) (officerDied beforePaymentUnder84Or85 entitledSurvivor : Prop) : Prop :=
  a.verified ∧ (officerDied ∧ beforePaymentUnder84Or85 ∧ entitledSurvivor)

/-- Section 87. Refund to successors at death under either statutory branch. -/
def contributionRefundToSuccessors (a : Applicability) (officerDiedBeforePensionCouldBeGranted deathOfPensioner noPensionPayable : Prop) : Prop :=
  a.verified ∧ (officerDiedBeforePensionCouldBeGranted ∨ (deathOfPensioner ∧ noPensionPayable))

/-- Section 87.1. Remaining contributions refunded to successors if statutory conditions verified. -/
def benefitShortfallRefund (a : Applicability) (benefits contributions difference : Nat)  (subjectConditionsMet : Prop) : Prop :=
  a.verified ∧ (benefits < contributions ∧ difference = contributions - benefits ∧ subjectConditionsMet)

/-- Section 89. Ordinary disability pension ends first day next month after ground ceases. -/
def ordinaryDisabilityPaymentCessation (a : Applicability) (endDate followingMonthStart : Nat)  (qualifyingDisabilityPension disabilityReasonCeased : Prop) : Prop :=
  a.verified ∧ (qualifyingDisabilityPension ∧ disabilityReasonCeased ∧ endDate = followingMonthStart)

/-- Section 89.2. Benefits continue for pensioner holding pensionable employment under any specified plan. -/
def retainedPensionWhileEmployed (a : Applicability) (pensioner participatesInTeachers participatesInGovernmentPlan participatesInManagementPlan : Prop) : Prop :=
  a.verified ∧ (pensioner ∧ (participatesInTeachers ∨ participatesInGovernmentPlan ∨ participatesInManagementPlan))

/-- Section 90. Teacher service credit where associated contributions have not been refunded. -/
def teachersPlanCredit (a : Applicability) (serviceCreditedUnderTeachersPlan contributionsRefunded : Prop) : Prop :=
  a.verified ∧ (serviceCreditedUnderTeachersPlan ∧ ¬ contributionsRefunded)

/-- Section 91. Credit rule for qualifying Sûreté member entering plan before July 1973. -/
def suretePriorServiceCredit (a : Applicability) (sureteMember enteredCoveredServiceBeforeJuly1973 qualifyingFormerService : Prop) : Prop :=
  a.verified ∧ (sureteMember ∧ enteredCoveredServiceBeforeJuly1973 ∧ qualifyingFormerService)

/-- Section 94. Ordinary historical entry by notice for officers holding covered education office April 1, 1942. -/
def legacyEducationOfficerNotice (a : Applicability) (coveredEducationOfficeOnApril1942 noticeBefore1949 : Prop) : Prop :=
  a.verified ∧ (coveredEducationOfficeOnApril1942 ∧ noticeBefore1949)

/-- Section 95. Written notice and contribution conditions for former cinema bureau president to redeem prior service. -/
def formerCinemaChairServiceBuyback (a : Applicability) (formerlyChaired nowMember noticeWithinFirstContributionYear paidHypotheticalDeductions : Prop) : Prop :=
  a.verified ∧ (formerlyChaired ∧ nowMember ∧ noticeWithinFirstContributionYear ∧ paidHypotheticalDeductions)

end QuebecLaw.CivilServiceSuperannuation.Provisions093To184
