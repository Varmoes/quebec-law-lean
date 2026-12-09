namespace QuebecLaw.CourtsOfJustice.PartVIPensionEligibilityAndSurvivors

/-- Section 224.35. Transfers Montréal equivalent-plan payment and preserves existing entitlement as at March 31, 2024. -/
def montrealTransitionApplies
    (receivingEquivalentMontrealPensionOnMarch31_2024 otherExistingEntitlementOnMarch31_2024 : Prop) : Prop :=
  receivingEquivalentMontrealPensionOnMarch31_2024 ∨ otherExistingEntitlementOnMarch31_2024

/-- Section 225. Court of Québec appointment or election routes and separate municipal order route. -/
def partVIPensionScope
    (courtOfQuebecJudge appointedInOrdinaryWindow pre1978ValidElection electedPartV1 eligibleMunicipalOrder : Prop) : Prop :=
  (courtOfQuebecJudge ∧ (appointedInOrdinaryWindow ∨ pre1978ValidElection) ∧ ¬ electedPartV1) ∨ eligibleMunicipalOrder

/-- Section 227. Ordinary eligibility at 70, subject to authorized continuation. -/
def ordinaryAgeRetirementEligible
    (age : Nat) (authorizedToContinueAfter70 : Prop) : Prop :=
  70 ≤ age ∧ ¬ authorizedToContinueAfter70

/-- Section 228. Four age or service eligibility routes on leaving office. -/
def retirementOnLeavingOfficeEligible
    (age creditedYears : Nat) (ceasedOffice electedCoveredPlanUnderOption inOfficeOnMay30_1978 : Prop) : Prop :=
  ceasedOffice ∧ (65 ≤ age ∨ 25 ≤ creditedYears ∨ (20 ≤ creditedYears ∧ electedCoveredPlanUnderOption ∧ inOfficeOnMay30_1978) ∨ (55 ≤ age ∧ 5 ≤ creditedYears))

/-- Section 229. Qualifying service cannot be double-counted in another plan. -/
def serviceCreditAvailable
    (coveredService countedUnderAnotherPlan : Prop) : Prop :=
  coveredService ∧ ¬ countedUnderAnotherPlan

/-- Section 229.1. Service and pension accrual cease after December 30 of age-71 year. -/
def accrualWithinAgeCutoff
    (date age71Year : Nat) : Prop :=
  date ≤ 10000 * age71Year + 1230

/-- Section 230. Computes pension at 2.8% and 1.5% by service period with federal cap on later accrual and verified whole years up to 35. -/
def annualPensionWholeYearsScaledCorrect
    (averageSalary serviceBefore1992 serviceFrom1992 definedLimit pensionTimes1000 : Nat) : Prop :=
  serviceBefore1992 + serviceFrom1992 ≤ 35 ∧ pensionTimes1000 = 28 * averageSalary * serviceBefore1992 + min (15 * averageSalary * serviceFrom1992) (1000 * definedLimit * serviceFrom1992)

/-- Section 231. Average uses three best remunerated years or all years if service is shorter. -/
def averageSalaryWindowSatisfied
    (creditedYears selectedBestPaidYears : Nat) (verifiedHighestEligibleYears : Prop) : Prop :=
  selectedBestPaidYears = min 3 creditedYears ∧ verifiedHighestEligibleYears

/-- Section 232.1. Section 228(4) reduction is 0.5% for each month before nearest alternative eligibility. -/
def earlyRetirementReductionScaledCorrect
    (annualPension monthsBeforeOtherEligibility reductionTimes200 : Nat) : Prop :=
  reductionTimes200 = annualPension * monthsBeforeOtherEligibility

/-- Section 233. Lifetime pension starts at retirement or no later than December 31 of age-71 year. -/
def lifetimePensionCommencement
    (retirementDay age71Year commencementDay : Nat) : Prop :=
  commencementDay = min retirementDay (10000 * age71Year + 1231)

/-- Section 234. Retiree pension continues to spouse or, absent spouse, heirs. -/
def deceasedRetireeContinuationRecipient
    (diesAfterRetirement spouseExists payingSpouse payingHeirs : Prop) : Prop :=
  diesAfterRetirement ∧ ((spouseExists ∧ payingSpouse) ∨ (¬ spouseExists ∧ payingHeirs))

/-- Section 235. Spouse receives lifetime pension of 50% of judge’s actual or hypothetical pension basis. -/
def ordinarySpousePensionAmount
    (basis spousePensionTimesTwo : Nat) : Prop :=
  spousePensionTimesTwo = basis

/-- Section 236. Marriage or civil union, or qualifying de facto union with three years or one year and qualifying child circumstance. -/
def spouseAtDeathQualifies
    (marriedOrCivilUnion judgeUnmarriedAndNoCivilUnion deFactoUnion qualifyingChildCircumstance : Prop) (yearsCohabiting : Nat) : Prop :=
  marriedOrCivilUnion ∨ (judgeUnmarriedAndNoCivilUnion ∧ deFactoUnion ∧ (3 ≤ yearsCohabiting ∨ (1 ≤ yearsCohabiting ∧ qualifyingChildCircumstance)))

/-- Section 237. Hypothetical pension basis reduced under section 232.1 first paragraph if age and service total less than 80. -/
def spouseBasisReductionApplies
    (judgeAge serviceYears : Nat) : Prop :=
  judgeAge + serviceYears < 80

/-- Section 238. Judge may elect enhanced spouse pension before pension or deferred annuity becomes payable. -/
def enhancedSpouseElectionAvailable
    (beforePensionOrAnnuityPayable : Prop) : Prop :=
  beforePensionOrAnnuityPayable

/-- Section 239. Child aggregate at 10% per child with spouse in pay or 20% otherwise, capped at four shares. -/
def childAggregatePensionScaledCorrect
    (spouseInPay : Bool) (eligibleChildren basis aggregateTimesTen : Nat) : Prop :=
  aggregateTimesTen = (if spouseInPay then 1 else 2) * min 4 eligibleChildren * basis

/-- Section 240. Initial dependent-child routes by age, qualifying student status or qualifying disability. -/
def initialChildPensionEligibility
    (dependantAtDeath fullTimeDesignatedStudent qualifyingDisability : Prop) (age : Nat) : Prop :=
  dependantAtDeath ∧ (age < 18 ∨ (18 ≤ age ∧ age < 25 ∧ fullTimeDesignatedStudent) ∨ qualifyingDisability)

/-- Section 241. Adult student pension continues during full-time study before age 25. -/
def adultStudentPensionContinues
    (age : Nat) (fullTimeStudent : Prop) : Prop :=
  18 ≤ age ∧ age < 25 ∧ fullTimeStudent

/-- Section 242. Payment for a child under 18 goes to the person having care. -/
def minorChildPensionPaidToCarer
    (age : Nat) : Prop :=
  age < 18

/-- Section 243. Pension runs until first day of month after recipient loses entitlement. -/
def survivorPensionEndDate
    (firstDayOfMonthAfterEntitlementCeased : Prop) : Prop :=
  firstDayOfMonthAfterEntitlementCeased

/-- Section 244. Deferred annuity for departing noneligible judge with at least two credited years and no transfer. -/
def deferredAnnuityEntitled
    (ceasedOffice notEligibleForImmediateRetirement serviceTransferred : Prop) (creditedYears : Nat) : Prop :=
  ceasedOffice ∧ notEligibleForImmediateRetirement ∧ 2 ≤ creditedYears ∧ ¬ serviceTransferred

end QuebecLaw.CourtsOfJustice.PartVIPensionEligibilityAndSurvivors
