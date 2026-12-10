import Std.Internal.Rat

namespace QuebecLaw.CivilServiceSuperannuation.Provisions001To092

open Std.Internal (Rat)

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1. Selected Division I personnel scope. -/
def selectedDivisionOneCoverage (c : Context) (civilServantUnderPublicServiceAct permanentAssemblyStaff otherListedPerson : Prop) : Prop :=
  c.sectionApplies "1" ∧
    (civilServantUnderPublicServiceAct ∨ permanentAssemblyStaff ∨ otherListedPerson)

/-- Section 2. Five ordinary Division I pension eligibility routes. -/
def divisionOneOrdinaryPensionEligibility (c : Context) (age serviceYears : Rat) (unableOrdinaryDutiesByDisability : Prop) : Prop :=
  c.sectionApplies "2" ∧
    (35 ≤ serviceYears ∨ (10 ≤ serviceYears ∧ 60 ≤ age) ∨ (10 ≤ serviceYears ∧ unableOrdinaryDutiesByDisability) ∨ (32 ≤ serviceYears ∧ 55 ≤ age) ∨ 65 ≤ age)

/-- Section 3. Officer status ends on December 31 of calendar year turning 69. -/
def divisionOneOfficerEndAt69 (c : Context) (yearTurns69 year month day : Nat) : Prop :=
  c.sectionApplies "3" ∧
    (year = yearTurns69 ∧ month = 12 ∧ day = 31)

/-- Section 4. Pension service computed under sections 58–60.1. -/
def divisionOneServiceCreditCrossReference (c : Context) (applies58Through60_1 : Prop) : Prop :=
  c.sectionApplies "4" ∧
    (applies58Through60_1)

/-- Section 5. Adapted Division II computation for Division I only. -/
def divisionOneCalculationAdaptations (c : Context) (uses63Through63_6 threeReplacesFiveIn63_1 disregards63_4ReferenceAsPrescribed : Prop) : Prop :=
  c.sectionApplies "5" ∧
    (uses63Through63_6 ∧ threeReplacesFiveIn63_1 ∧ disregards63_4ReferenceAsPrescribed)

/-- Section 8. Annual increase on pre-July 1982 service portion at Pension Index rate. -/
def indexPreJuly1982PensionPortion (c : Context) (portion indexRate increase : Rat) : Prop :=
  c.sectionApplies "8" ∧
    (increase = portion * indexRate)

/-- Section 8.1. Prorate initial indexation by eligible days in retirement year. -/
def firstIndexationProration (c : Context) (annualIncrease payableDaysInRetirementYear daysInYear increase : Rat) : Prop :=
  c.sectionApplies "8.1" ∧
    (0 < daysInYear ∧ 0 ≤ payableDaysInRetirementYear ∧ payableDaysInRetirementYear ≤ daysInYear ∧ increase = annualIncrease * payableDaysInRetirementYear / daysInYear)

/-- Section 10. Indexed minimum for qualifying pre-July 1982 pension, excluding child and deferred benefits. -/
def preJuly1982PensionMinimum (c : Context) (pensionPayableBeforeJuly1982 atLeastTenCreditedYears childOrSection27Benefit : Prop) (pension indexedStatutoryFloor : Rat) : Prop :=
  c.sectionApplies "10" ∧
    (pensionPayableBeforeJuly1982 ∧ atLeastTenCreditedYears ∧ ¬ childOrSection27Benefit → indexedStatutoryFloor ≤ pension)

/-- Section 11. Uncredited ordinary time outside civil service. -/
def serviceInterruptionDefault (c : Context) (ceasedCivilService qualifyingException : Prop) : Prop :=
  c.sectionApplies "11" ∧
    (ceasedCivilService ∧ ¬ qualifyingException)

/-- Section 19. Selected included base and imputed salary amounts and regulated additions. -/
def divisionOneBaseSalary (c : Context) (basePaid insuredAbsenceSalary maternitySalary permittedAdditionalPay pensionableSalary : Rat) : Prop :=
  c.sectionApplies "19" ∧
    (pensionableSalary = basePaid + insuredAbsenceSalary + maternitySalary + permittedAdditionalPay)

/-- Section 20. Prior-year adjustment assigned payment year or last credited-service year. -/
def divisionOneLumpSumAllocation (c : Context) (payYearCreditedService qualifyingAdjustment : Prop) (payYear lastCreditedYear assignedYear : Nat) : Prop :=
  c.sectionApplies "20" ∧
    (qualifyingAdjustment ∧ ((payYearCreditedService ∧ assignedYear = payYear) ∨ (¬ payYearCreditedService ∧ assignedYear = lastCreditedYear)))

/-- Section 21. Pensionable salary at least qualifying basic entitlement. -/
def divisionOnePensionableSalaryFloor (c : Context) (qualifiedBasicEntitlement pensionableSalary : Rat) : Prop :=
  c.sectionApplies "21" ∧
    (qualifiedBasicEntitlement ≤ pensionableSalary)

/-- Section 22. Aggregate salary up to one year, otherwise specified full-salary ceiling. -/
def divisionOneSimultaneousEmploymentSalary (c : Context) (totalCreditedService aggregatePaid selectedFullSalary pensionableSalary : Rat) : Prop :=
  c.sectionApplies "22" ∧
    ((totalCreditedService ≤ 1 ∧ pensionableSalary = aggregatePaid) ∨ (1 < totalCreditedService ∧ pensionableSalary ≤ selectedFullSalary))

/-- Section 22.1. Federal defined-benefit pensionable salary cap. -/
def divisionOneDefinedBenefitSalaryCap (c : Context) (salaryNecessaryForDefinedBenefitLimit pensionableSalary : Rat) : Prop :=
  c.sectionApplies "22.1" ∧
    (pensionableSalary ≤ salaryNecessaryForDefinedBenefitLimit)

/-- Section 25. Adapted application of sections 68 and 74–81. -/
def divisionOneAdaptedTransitionProvisions (c : Context) (applies68And74Through81WithNecessaryModifications : Prop) : Prop :=
  c.sectionApplies "25" ∧
    (applies68And74Through81WithNecessaryModifications)

/-- Section 26. Refund eligibility on specified separation before pension entitlement. -/
def divisionOneContributionRefund (c : Context) (resignedDismissedOrOfficeAbolished notYetPensionOrDeferredAnnuityEligible : Prop) : Prop :=
  c.sectionApplies "26" ∧
    (resignedDismissedOrOfficeAbolished ∧ notYetPensionOrDeferredAnnuityEligible)

/-- Section 27. Deferred annuity after ten years absent pension or transfer exception. -/
def divisionOneDeferredAnnuityEligibility (c : Context) (ceasedParticipation notYetPensionEligible transferOrAgreementException : Prop) (serviceYears : Rat) : Prop :=
  c.sectionApplies "27" ∧
    (ceasedParticipation ∧ notYetPensionEligible ∧ 10 ≤ serviceYears ∧ ¬ transferOrAgreementException)

/-- Section 28. Deferred annuity payment triggers. -/
def divisionOneDeferredAnnuityPaymentTrigger (c : Context) (age : Rat) (qualifyingDisability receivingAssemblyPension : Prop) : Prop :=
  c.sectionApplies "28" ∧
    (60 ≤ age ∨ qualifyingDisability ∨ receivingAssemblyPension)

/-- Section 29. Contribution refund when officer dies before pension grant. -/
def deathBeforePensionRefund (c : Context) (officerDied pensionNotGranted : Prop) : Prop :=
  c.sectionApplies "29" ∧
    (officerDied ∧ pensionNotGranted)

/-- Section 30. Sections 82.1 and 82.2 apply to reimbursement. -/
def refundCrossReferences (c : Context) (refundMade applies82_1And82_2 : Prop) : Prop :=
  c.sectionApplies "30" ∧
    (refundMade → applies82_1And82_2)

/-- Section 31. Disability pension stops on first day of following month. -/
def disabilityPensionCessation (c : Context) (pensionUnderSection2Disability groundNoLongerApplies firstOfFollowingMonth : Prop) : Prop :=
  c.sectionApplies "31" ∧
    (pensionUnderSection2Disability ∧ groundNoLongerApplies ∧ firstOfFollowingMonth)

/-- Section 42. Continued pension or deferred payment to under-65 pensioner with specified pensionable employment. -/
def pensionInCoveredEmploymentBefore65 (c : Context) (age : Rat) (holdsTPPOrRREGOPPensionableEmployment pensioner benefitIsSpouseOrChild : Prop) : Prop :=
  c.sectionApplies "42" ∧
    (pensioner ∧ age < 65 ∧ holdsTPPOrRREGOPPensionableEmployment ∧ ¬ benefitIsSpouseOrChild)

/-- Section 43. Covered employment payment restriction at age 65, except survivor benefits. -/
def age65EmploymentPaymentRestriction (c : Context) (age : Rat) (pensioner coveredEmployment benefitIsSpouseOrChild conformsTo43_1Or43_2 : Prop) : Prop :=
  c.sectionApplies "43" ∧
    (65 ≤ age ∧ pensioner ∧ coveredEmployment ∧ ¬ benefitIsSpouseOrChild → conformsTo43_1Or43_2)

/-- Section 43.1. Age-65-and-over deeming of pensioner as employee under RREGOP during employment. -/
def olderRREGOPEmploymentDeeming (c : Context) (age : Rat) (pensioner pensionableEmploymentUnderRREGOP : Prop) : Prop :=
  c.sectionApplies "43.1" ∧
    (65 ≤ age ∧ pensioner ∧ pensionableEmploymentUnderRREGOP)

/-- Section 43.2. Selected trigger for Teachers Pension Plan treatment at age 65. -/
def olderTeachersPlanEmployment (c : Context) (age : Rat) (pensioner continuesTeachersPlanEmployment section61R11Inapplicable : Prop) : Prop :=
  c.sectionApplies "43.2" ∧
    (65 ≤ age ∧ pensioner ∧ continuesTeachersPlanEmployment ∧ section61R11Inapplicable)

/-- Section 43.3. Pension adjustment during suspension when service was not transferred. -/
def adjustPensionDuringSuspension (c : Context) (serviceNotTransferred suspendedUnder43 adjustmentUnderDivisionOne : Prop) : Prop :=
  c.sectionApplies "43.3" ∧
    (serviceNotTransferred ∧ suspendedUnder43 → adjustmentUnderDivisionOne)

/-- Section 49. Division I limited to section 1 officers appointed before April 1, 1942. -/
def divisionOneAppointmentCutoff (c : Context) (appointmentDate : Nat) (section1Officer : Prop) : Prop :=
  c.sectionApplies "49" ∧
    (section1Officer ∧ appointmentDate < 19420401)

/-- Section 50. Officer definition tied to Division II applicability. -/
def divisionTwoOfficerDefinition (c : Context) (coveredByDivisionTwo : Prop) : Prop :=
  c.sectionApplies "50" ∧
    (coveredByDivisionTwo)

/-- Section 51. Imputed salary for qualifying paternity or adoption period. -/
def divisionTwoParentalLeaveImputedSalary (c : Context) (qualifyingPaternityOrAdoptionBenefitPeriod : Prop) (wouldHaveReceived imputedSalary : Rat) : Prop :=
  c.sectionApplies "51" ∧
    (qualifyingPaternityOrAdoptionBenefitPeriod ∧ imputedSalary = wouldHaveReceived)

/-- Section 52. Lump sum assigned payment year or last credited-service year. -/
def divisionTwoLumpSumAllocation (c : Context) (payYearCreditedService qualifyingSalaryAdjustment : Prop) (payYear lastCreditedYear assignedYear : Nat) : Prop :=
  c.sectionApplies "52" ∧
    (qualifyingSalaryAdjustment ∧ ((payYearCreditedService ∧ assignedYear = payYear) ∨ (¬ payYearCreditedService ∧ assignedYear = lastCreditedYear)))

/-- Section 53. Selected statutory exclusions from plan. -/
def selectedDivisionTwoExclusions (c : Context) (regulatoryExclusion judicialPlanMember quebecPoliceMember assemblyMember correctionalPeaceOfficerPlan : Prop) : Prop :=
  c.sectionApplies "53" ∧
    (regulatoryExclusion ∨ judicialPlanMember ∨ quebecPoliceMember ∨ assemblyMember ∨ correctionalPeaceOfficerPlan)

/-- Section 53.1. Division II officer status ends December 31 in year reaching 69. -/
def divisionTwoOfficerEndAt69 (c : Context) (yearTurns69 year month day : Nat) : Prop :=
  c.sectionApplies "53.1" ∧
    (year = yearTurns69 ∧ month = 12 ∧ day = 31)

/-- Section 54. Historical Schedule I entry route with strict dates. -/
def divisionTwoScheduleOneHistoricEntry (c : Context) (appointmentOrHireDate : Nat) (scheduleOneDesignated : Prop) : Prop :=
  c.sectionApplies "54" ∧
    (scheduleOneDesignated ∧ 19420401 < appointmentOrHireDate ∧ appointmentOrHireDate < 19730701)

/-- Section 54.1. Plan election route after Assembly membership with 180-day employment and notice deadlines. -/
def formerMemberPlanElection (c : Context) (ceasedBecauseBecameAssemblyMember notPensioner qualifyingEmploymentAndElection : Prop) (daysAfterLeavingAssembly noticeDaysAfter180DayPeriod : Nat) : Prop :=
  c.sectionApplies "54.1" ∧
    (ceasedBecauseBecameAssemblyMember ∧ notPensioner ∧ qualifyingEmploymentAndElection ∧ daysAfterLeavingAssembly ≤ 180 ∧ noticeDaysAfter180DayPeriod ≤ 60)

/-- Section 55. Officer status for persons covered by sections 54 or 54.1. -/
def divisionTwoOfficerCategories (c : Context) (personUnder54Or54_1 : Prop) : Prop :=
  c.sectionApplies "55" ∧
    (personUnder54Or54_1)

/-- Section 55.0.1. Ordinary definition of unpaid absence. -/
def ordinaryLeaveWithoutPay (c : Context) (providedInEmploymentConditions authorizedByEmployer unpaid wouldOrCouldHaveWorked : Prop) : Prop :=
  c.sectionApplies "55.0.1" ∧
    (providedInEmploymentConditions ∧ authorizedByEmployer ∧ unpaid ∧ wouldOrCouldHaveWorked)

/-- Section 55.1. Participation starts first day of pensionable employment. -/
def participationStart (c : Context) (firstDayPensionableEmployment participationStartDay : Nat) : Prop :=
  c.sectionApplies "55.1" ∧
    (participationStartDay = firstDayPensionableEmployment)

/-- Section 56. First-paragraph eligibility routes including disability and age-plus-service threshold. -/
def divisionTwoOrdinaryPensionEligibility (c : Context) (age serviceYears : Rat) (ceasedParticipation femaleOfficer totallyPermanentlyDisabledUnderTaxAct : Prop) : Prop :=
  c.sectionApplies "56" ∧
    (ceasedParticipation ∧ (35 ≤ serviceYears ∨ (10 ≤ serviceYears ∧ (62 ≤ age ∨ (femaleOfficer ∧ 60 ≤ age))) ∨ totallyPermanentlyDisabledUnderTaxAct ∨ 65 ≤ age ∨ (32 ≤ serviceYears ∧ 55 ≤ age) ∨ 60 ≤ age ∨ 90 ≤ age + serviceYears))

/-- Section 58. Fractional credited service by eligible days divided by applicable annual contributory days. -/
def fractionalCreditedService (c : Context) (eligibleDays contributoryDays serviceYears : Rat) : Prop :=
  c.sectionApplies "58" ∧
    (0 < contributoryDays ∧ 0 ≤ eligibleDays ∧ eligibleDays ≤ contributoryDays ∧ serviceYears = eligibleDays / contributoryDays)

/-- Section 59. Ordinary maximum of one credited year for concurrent pensionable employment. -/
def ordinaryConcurrentServiceLimit (c : Context) (creditedService : Rat) : Prop :=
  c.sectionApplies "59" ∧
    (creditedService ≤ 1)

/-- Section 60. Contribution-free service credit for qualifying salary-insurance or substitute period. -/
def ordinarySalaryInsuranceServiceCredit (c : Context) (qualifyingSalaryInsuranceOrSubstitutionPeriod threeYearLimitAppliedOrException : Prop) : Prop :=
  c.sectionApplies "60" ∧
    (qualifyingSalaryInsuranceOrSubstitutionPeriod ∧ threeYearLimitAppliedOrException)

/-- Section 60.0.1. Additional year of insured disability participation with service credited without contributions. -/
def extraYearAfterTwoYearInsurance (c : Context) (coveredBy60 maximumTwoYearInsurance disabledOnLastDayOfTwoYearPeriod withinFollowingYear : Prop) : Prop :=
  c.sectionApplies "60.0.1" ∧
    (coveredBy60 ∧ maximumTwoYearInsurance ∧ disabledOnLastDayOfTwoYearPeriod ∧ withinFollowingYear)

/-- Section 60.1. Contribution prerequisite for fully accumulated-sick-leave-compensated absence credit. -/
def fullySickLeaveCompensatedCredit (c : Context) (absenceEntirelyOutOfAccumulatedSickLeave credited contributionsPaid : Prop) : Prop :=
  c.sectionApplies "60.1" ∧
    (absenceEntirelyOutOfAccumulatedSickLeave ∧ credited → contributionsPaid)

/-- Section 60.2. Employer and designated body salary on qualifying paid union release. -/
def paidUnionReleaseSalary (c : Context) (qualifyingPaidReleaseAfterDesignation : Prop) (employerSalary designatedBodySalary pensionableSalary : Rat) : Prop :=
  c.sectionApplies "60.2" ∧
    (qualifyingPaidReleaseAfterDesignation ∧ pensionableSalary = employerSalary + designatedBodySalary)

/-- Section 60.3. Designated body salary during qualifying unpaid union release. -/
def unpaidUnionReleaseSalary (c : Context) (qualifyingUnpaidRelease : Prop) (designatedBodySalary pensionableSalary : Rat) : Prop :=
  c.sectionApplies "60.3" ∧
    (qualifyingUnpaidRelease ∧ pensionableSalary = designatedBodySalary)

/-- Section 61. Pensionable salary floor based on qualifying basic salary. -/
def divisionTwoPensionableSalaryFloor (c : Context) (qualifyingBasicSalary pensionableSalary : Rat) : Prop :=
  c.sectionApplies "61" ∧
    (qualifyingBasicSalary ≤ pensionableSalary)

/-- Section 61.1. Counterfactual salary for redeemed absence subject to regulatory exception. -/
def redeemedUnpaidAbsenceSalary (c : Context) (qualifyingRedemption alternativeSalarySetByRegulation : Prop) (wouldHaveEarned pensionableSalary : Rat) : Prop :=
  c.sectionApplies "61.1" ∧
    (qualifyingRedemption ∧ ¬ alternativeSalarySetByRegulation → pensionableSalary = wouldHaveEarned)

/-- Section 62. Aggregate concurrent salaries when total credited service no more than one year. -/
def divisionTwoConcurrentSalaryUnderOneYear (c : Context) (serviceYears aggregatePaid pensionableSalary : Rat) : Prop :=
  c.sectionApplies "62" ∧
    (serviceYears ≤ 1 → pensionableSalary = aggregatePaid)

/-- Section 62.1. Federal defined-benefit ceiling for ordinary one-year salary calculation. -/
def ordinaryDivisionTwoSalaryCap (c : Context) (ordinaryCapApplies : Prop) (salaryAtDefinedBenefitLimit pensionableSalary : Rat) : Prop :=
  c.sectionApplies "62.1" ∧
    (ordinaryCapApplies → pensionableSalary ≤ salaryAtDefinedBenefitLimit)

/-- Section 62.2. Section 62.1 reference excludes years before 1992. -/
def definedBenefitCapReferenceYear (c : Context) (serviceYear : Nat) : Prop :=
  c.sectionApplies "62.2" ∧
    (1992 ≤ serviceYear)

/-- Section 62.3. Pre-2010 cessation-date edition for listed pension provisions. -/
def pre2010PensionVersion (c : Context) (cessationDate applicableVersionDate : Nat) : Prop :=
  c.sectionApplies "62.3" ∧
    (cessationDate < 20100101 ∧ applicableVersionDate = cessationDate)

/-- Section 62.4. Two-percent accrual with separately averaged pre- and post-1991 components and forty-year cap. -/
def post2009AnnualPension (c : Context) (ceasedAfterDecember312009 : Prop) (before1992Years laterYears uncappedAverage cappedAverage annualPension : Rat) : Prop :=
  c.sectionApplies "62.4" ∧
    (ceasedAfterDecember312009 ∧ 0 ≤ before1992Years ∧ 0 ≤ laterYears ∧ before1992Years + laterYears ≤ 40 ∧ annualPension = (before1992Years * uncappedAverage + laterYears * cappedAverage) / 50)

/-- Section 62.5. Contributory-period weighted average for statutory salary selection up to five years. -/
def selectedSalaryWeightedAverage (c : Context) (validTopSalarySelection : Prop) (weightedSalarySum contributoryPeriodTotal average : Rat) : Prop :=
  c.sectionApplies "62.5" ∧
    (validTopSalarySelection ∧ 0 < contributoryPeriodTotal ∧ contributoryPeriodTotal ≤ 5 ∧ average = weightedSalarySum / contributoryPeriodTotal)

/-- Section 62.6. Selected pre-2010 uncapped salary annualization. -/
def annualizePre2010UncappedSalary (c : Context) (pre2010 : Prop) (salary creditedServiceExcluding67_1 annualized : Rat) : Prop :=
  c.sectionApplies "62.6" ∧
    (pre2010 ∧ 0 < creditedServiceExcluding67_1 ∧ annualized = salary / creditedServiceExcluding67_1)

/-- Section 62.7. Qualifying adjustment restored after selected annualization operation. -/
def allocatePre2010Adjustment (c : Context) (qualifyingAdjustment : Prop) (annualizedBase adjustment annualizedResult : Rat) : Prop :=
  c.sectionApplies "62.7" ∧
    (qualifyingAdjustment ∧ annualizedResult = annualizedBase + adjustment)

/-- Section 62.8. Remove add-on before weighting and add it back afterward. -/
def weightSalaryWithSeparateAdjustment (c : Context) (annualizedIncludingApplicableAdjustment adjustment contributoryPeriod weighted : Rat) : Prop :=
  c.sectionApplies "62.8" ∧
    (weighted = (annualizedIncludingApplicableAdjustment - adjustment) * contributoryPeriod + adjustment)

/-- Section 62.9. Eligible contributory days divided by 200 or 260 for pre-2010 years. -/
def pre2010ContributoryPeriod (c : Context) (pre2010 : Prop) (eligibleDays yearBasis contributoryPeriod : Rat) : Prop :=
  c.sectionApplies "62.9" ∧
    (pre2010 ∧ (yearBasis = 200 ∨ yearBasis = 260) ∧ 0 ≤ eligibleDays ∧ eligibleDays ≤ yearBasis ∧ contributoryPeriod = eligibleDays / yearBasis)

end QuebecLaw.CivilServiceSuperannuation.Provisions001To092
