import Std

namespace QuebecLaw.ManagementPersonnelPension.Provisions093To184

/-- Applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  verifiedTemporalAndPlanScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.verifiedTemporalAndPlanScope

/-- Section 53.15. Deem one employment in same-employer case with common pay basis and calendar. -/
def oneEmploymentForHarmonizedService (a : Applicability) (concurrent sameEmployer samePayBasis identicalReferencePeriodsOrCalendars : Prop) : Prop :=
  a.verified ∧ (concurrent ∧ sameEmployer ∧ samePayBasis ∧ identicalReferencePeriodsOrCalendars)

/-- Section 53.16. Rescale harmonized service by ratio of credited to ordinary service in section 33.1 case. -/
def harmonizedServiceReconciliation (a : Applicability) (harmonizedUnadjusted creditedService ordinaryService adjustedService : Nat)  (firstParagraph331Case : Prop) : Prop :=
  a.verified ∧ (firstParagraph331Case ∧ 0 < ordinaryService ∧ adjustedService * ordinaryService = harmonizedUnadjusted * creditedService)

/-- Section 53.17. 260-day contributory period using verified eligible whole days. -/
def contributoryPeriod260Day (a : Applicability) (eligibleWholeDays numerator denominator : Nat) : Prop :=
  a.verified ∧ (0 < denominator ∧ 260 * numerator = denominator * eligibleWholeDays)

/-- Section 53.18. Regulatory authority over contribution-period computation for simultaneous employments. -/
def regulateConcurrentContributoryPeriod (a : Applicability) (concurrentPensionableEmployments governmentRegulation : Prop) : Prop :=
  a.verified ∧ (concurrentPensionableEmployments ∧ governmentRegulation)

/-- Section 53.19. Use previous plan salary, service and participation data upon qualifying credit. -/
def transferredSalaryDataScope (a : Applicability) (creditedUnderListedPlan transferredIntoThisPlan dataReportedByEmployer : Prop) : Prop :=
  a.verified ∧ (creditedUnderListedPlan ∧ transferredIntoThisPlan ∧ dataReportedByEmployer)

/-- Section 53.20. Allocate retroactive salary lump sum to applicable prior years. -/
def allocateRetroactiveLumpSum (a : Applicability) (priorYearAdjustment includedInPaymentYearSalary paidAfter2006 allocationToApplicableYears : Prop) : Prop :=
  a.verified ∧ (priorYearAdjustment ∧ includedInPaymentYearSalary ∧ paidAfter2006 ∧ allocationToApplicableYears)

/-- Section 55. $7,000 floor for average salary under section 50.2 first subparagraph. -/
def minimumAveragePensionableSalary (a : Applicability) (salaryCents : Nat) : Prop :=
  a.verified ∧ (700000 ≤ salaryCents)

/-- Section 56. Ordinary annual pension reduction of 0.5% per month early, before rounding. -/
def ordinaryActuarialReduction (a : Applicability) (monthsEarly pensionBeforeReduction reduction : Nat)  (entitledUnderSpecified49 section112Applies : Prop) : Prop :=
  a.verified ∧ (entitledUnderSpecified49 ∧ ¬ section112Applies ∧ 200 * reduction = monthsEarly * pensionBeforeReduction)

/-- Section 57. Age-65 reduction begins month after later retirement or age 65, using serial months. -/
def age65ReductionStart (a : Applicability) (monthAfterAge65 monthAfterRetirement startMonth : Nat) : Prop :=
  a.verified ∧ (startMonth = max monthAfterAge65 monthAfterRetirement)

/-- Section 58. Benefits under subdivisions 2 and 2.1 limited by verified federal Income Tax Act limit. -/
def incomeTaxLimits (a : Applicability) (payable statutoryLimit : Nat) : Prop :=
  a.verified ∧ (payable ≤ statutoryLimit)

/-- Section 59. Ordinary eligible pension begins on retirement date. -/
def ordinaryPensionCommencement (a : Applicability) (retirementDay payableDay : Nat)  (eligible : Prop) : Prop :=
  a.verified ∧ (eligible ∧ retirementDay = payableDay)

/-- Section 59.1. Cancellation available before receipt of first payment calculated on confirmed amount. -/
def cancelPensionApplication (a : Applicability) (applicationMade confirmedAmountFirstPaymentReceived : Prop) : Prop :=
  a.verified ∧ (applicationMade ∧ ¬ confirmedAmountFirstPaymentReceived)

/-- Section 60. Ordinary pension ends first day of month following pensioner’s death. -/
def ordinaryPensionEnd (a : Applicability) (endDay firstDayNextMonth : Nat)  (pensionerDied : Prop) : Prop :=
  a.verified ∧ (pensionerDied ∧ endDay = firstDayNextMonth)

/-- Section 62. Spousal pension trigger on death of qualifying employee or cessation of pension by death. -/
def ordinarySpousePensionTrigger (a : Applicability) (eligibleEmployeeDied pensionerPaymentCeasedOnDeath verifiedSpouse : Prop) : Prop :=
  a.verified ∧ ((eligibleEmployeeDied ∨ pensionerPaymentCeasedOnDeath) ∧ verifiedSpouse)

/-- Section 63. Elective 2% lifetime reduction and 60% survivor amount on reduced basis. -/
def enhancedSpouseElection (a : Applicability) (base reduced spouseAmount : Nat)  (validElection : Prop) : Prop :=
  a.verified ∧ (validElection ∧ 100 * reduced = 98 * base ∧ 100 * spouseAmount = 60 * reduced)

/-- Section 63.1. Spousal route when pensioner dies after application but before election response and before the 31st day after notice. -/
def specialPensionerDeathRoute (a : Applicability) (daysAfterElectionNotice : Nat)  (deathAfterApplicationReceived spouseQualified electionResponseReceived : Prop) : Prop :=
  a.verified ∧ (deathAfterApplicationReceived ∧ spouseQualified ∧ daysAfterElectionNotice < 31 ∧ ¬ electionResponseReceived)

/-- Section 64. Minimum actuarial value for qualifying spouse pension based on adjusted contributions with interest. -/
def actuarialSurvivorFloor (a : Applicability) (actuarialValue adjustedContributionBase : Nat) : Prop :=
  a.verified ∧ (adjustedContributionBase ≤ actuarialValue)

/-- Section 65. Marriage and civil union routes to spouse status. -/
def formalSpouse (a : Applicability) (marriage civilUnion : Prop) : Prop :=
  a.verified ∧ (marriage ∨ civilUnion)

/-- Section 66. Lifetime spousal pension payable until first day of month after death. -/
def spousePensionEnd (a : Applicability) (endDay firstDayNextMonth : Nat)  (spouseDied : Prop) : Prop :=
  a.verified ∧ (spouseDied ∧ endDay = firstDayNextMonth)

/-- Section 67. Contribution refund on death before pension eligibility and under two years of service. -/
def shortServiceDeathRefund (a : Applicability) (serviceMonths : Nat)  (diedBeforePensionEligibility section79Satisfied : Prop) : Prop :=
  a.verified ∧ (diedBeforePensionEligibility ∧ serviceMonths < 24 ∧ section79Satisfied)

/-- Section 68. At least two years of service yields higher of verified contributions with interest or deferred actuarial value. -/
def longerServiceDeathAmount (a : Applicability) (serviceMonths contributionWithInterest actuarialDeferredValue entitlement : Nat)  (diedBeforePensionEligibility : Prop) : Prop :=
  a.verified ∧ (diedBeforePensionEligibility ∧ 24 ≤ serviceMonths ∧ entitlement = max contributionWithInterest actuarialDeferredValue)

/-- Section 69. Refund to successors on pensioner death without entitled spouse. -/
def noSpouseDeathRefund (a : Applicability) (pensionerDied spouseEntitled section79Satisfied : Prop) : Prop :=
  a.verified ∧ (pensionerDied ∧ ¬ spouseEntitled ∧ section79Satisfied)

/-- Section 69.1. Scope of refund after recipient spouse’s death. -/
def refundAfterSpouseDeath (a : Applicability) (spouseDied receivingDivisionIIPension successorsOfEmployee : Prop) : Prop :=
  a.verified ∧ (spouseDied ∧ receivingDivisionIIPension ∧ successorsOfEmployee)

/-- Section 70. Ordinary contribution refund gate for under-55 employees with under two years’ service. -/
def shortServiceCessationRefund (a : Applicability) (age serviceMonths : Nat)  (ceased beforePensionEligibility : Prop) : Prop :=
  a.verified ∧ (age < 55 ∧ serviceMonths < 24 ∧ ceased ∧ beforePensionEligibility)

/-- Section 71. Prior credited service retained upon new participation without refund. -/
def returnWithoutRefund (a : Applicability) (coveredUnder47 participatedAgain refundAlreadyReceived : Prop) : Prop :=
  a.verified ∧ (coveredUnder47 ∧ participatedAgain ∧ ¬ refundAlreadyReceived)

/-- Section 72. 211-day payment rule with medical certificate exception. -/
def refundPaymentDelay (a : Applicability) (daysSinceFinalCessation : Nat)  (entitled certifiedTwoYearIllness : Prop) : Prop :=
  a.verified ∧ (entitled ∧ (211 ≤ daysSinceFinalCessation ∨ certifiedTwoYearIllness))

/-- Section 73. Paid and exempt amounts in ordinary refund contribution base, excluding sections 68 and 76. -/
def contributionRefundBase (a : Applicability) (paid exempt contributions : Nat)  (ordinaryDivisionCalculation : Prop) : Prop :=
  a.verified ∧ (ordinaryDivisionCalculation ∧ contributions = paid + exempt)

/-- Section 74. Deferred pension gate at two years of service. -/
def deferredPensionEligibility (a : Applicability) (serviceMonths : Nat)  (ceased ordinaryPensionEligible section34Applies : Prop) : Prop :=
  a.verified ∧ (ceased ∧ ¬ ordinaryPensionEligible ∧ ¬ section34Applies ∧ 24 ≤ serviceMonths)

/-- Section 75. Cancel deferred annuity when new pensionable employment and service is added. -/
def deferredAnnuityCancellation (a : Applicability) (holdsPensionableEmploymentAgain newServiceAddedToPrevious : Prop) : Prop :=
  a.verified ∧ (holdsPensionableEmploymentAgain ∧ newServiceAddedToPrevious)

/-- Section 76. Deferred annuity calculated on ordinary pension basis subject to adjustments. -/
def deferredAnnuityBasicMethod (a : Applicability) (usesOrdinaryPensionMethod statutoryAdjustmentsApplied : Prop) : Prop :=
  a.verified ∧ (usesOrdinaryPensionMethod ∧ statutoryAdjustmentsApplied)

/-- Section 77. Refund interest under Schedules VII and VIII rates for corresponding periods. -/
def refundInterestSchedules (a : Applicability) (contributionRefund usesScheduleVIIOrVIII applicablePeriod : Prop) : Prop :=
  a.verified ∧ (contributionRefund ∧ usesScheduleVIIOrVIII ∧ applicablePeriod)

/-- Section 78. Pension route for accrued service upon becoming Assembly Member before pension grant. -/
def assemblyMemberPensionRoute (a : Applicability) (becameAssemblyMember beforeGrant creditedService : Prop) : Prop :=
  a.verified ∧ (becameAssemblyMember ∧ beforeGrant ∧ creditedService)

/-- Section 79. Deduct verified paid pension benefits against contribution reimbursement. -/
def refundDeductsBenefits (a : Applicability) (contributions paidBenefits refund : Nat) : Prop :=
  a.verified ∧ (paidBenefits ≤ contributions ∧ refund = contributions - paidBenefits)

/-- Section 79.1. Required all-benefits scope, timely receipt and required notice information. -/
def spousalWaiverOrRevocation (a : Applicability) (allSpousalBenefits noticeReceivedBeforeDeath containsRegulatoryInformation : Prop) : Prop :=
  a.verified ∧ (allSpousalBenefits ∧ noticeReceivedBeforeDeath ∧ containsRegulatoryInformation)

/-- Section 80. Higher of verified contributions with interest and pension actuarial value under cessation route. -/
def illnessWithdrawalAmount (a : Applicability) (contributionWithInterest actuarialValue withdrawal : Nat)  (pensioner certifiedTwoYearIllness ceased planEntitlementQualifies : Prop) : Prop :=
  a.verified ∧ (¬ pensioner ∧ certifiedTwoYearIllness ∧ ceased ∧ planEntitlementQualifies ∧ withdrawal = max contributionWithInterest actuarialValue)

/-- Section 81. Qualifying refund cancels entitlement to other plan benefits. -/
def withdrawalCancelsOtherEntitlements (a : Applicability) (section80Refund paid : Prop) : Prop :=
  a.verified ∧ (section80Refund ∧ paid)

/-- Section 82. Spouse may seek reversal of qualifying reimbursement subject to statutory conditions. -/
def spouseCancellationRequest (a : Applicability) (qualifyingEmployeeDied verifiedSpouse applicableRefundEligibility : Prop) : Prop :=
  a.verified ∧ (qualifyingEmployeeDied ∧ verifiedSpouse ∧ applicableRefundEligibility)

/-- Section 83. Resumption by notice after qualifying employment at two-year point. -/
def resumeAfterHealthRefund (a : Applicability) (ceasedUnderListedRoute heldCoveredJobTwoYearsAfterReceipt noticeReceived : Prop) : Prop :=
  a.verified ∧ (ceasedUnderListedRoute ∧ heldCoveredJobTwoYearsAfterReceipt ∧ noticeReceived)

/-- Section 84. Recredit route for previously credited service after section 80 reimbursement. -/
def recreditPreviouslyCreditedService (a : Applicability) (usedSection80 previouslyCredited meetsRecreditConditions : Prop) : Prop :=
  a.verified ∧ (usedSection80 ∧ previouslyCredited ∧ meetsRecreditConditions)

/-- Section 85. Recredit route for service that would have accrued after application. -/
def recreditWouldHaveEarnedService (a : Applicability) (usedSecondParagraph80 wouldHaveAccruedService meetsRecreditConditions : Prop) : Prop :=
  a.verified ∧ (usedSecondParagraph80 ∧ wouldHaveAccruedService ∧ meetsRecreditConditions)

/-- Section 86. Previously credited service route after Government and Public Employees Retirement Plan section 59.1 election. -/
def managementPreviouslyCreditedService (a : Applicability) (usedSection59_1RegularPlan previouslyCredited meetsRecreditConditions : Prop) : Prop :=
  a.verified ∧ (usedSection59_1RegularPlan ∧ previouslyCredited ∧ meetsRecreditConditions)

/-- Section 87. Would-have-accrued service route after specified regular public plan withdrawal. -/
def managementWouldHaveAccruedService (a : Applicability) (usedSecondParagraph59_1RegularPlan wouldHaveAccrued meetsRecreditConditions : Prop) : Prop :=
  a.verified ∧ (usedSecondParagraph59_1RegularPlan ∧ wouldHaveAccrued ∧ meetsRecreditConditions)

/-- Section 88. Qualifying total permanent disability transfer to locked-in retirement account. -/
def disabledDeferredTransfer (a : Applicability) (pensioner taxLawDisability ceased onlyDeferredPension : Prop) : Prop :=
  a.verified ∧ (¬ pensioner ∧ taxLawDisability ∧ ceased ∧ onlyDeferredPension)

/-- Section 89. Ordinary age gate for continued pensionable employment under this plan. -/
def age65ConcurrentEmployment (a : Applicability) (age : Nat)  (worksUnderThisPlan : Prop) : Prop :=
  a.verified ∧ (65 ≤ age ∧ worksUnderThisPlan)

/-- Section 90. Deemed retirement and nonemployee status within scope of statutory plan. -/
def receivingBenefitsDeemedRetired (a : Applicability) (holdsCoveredEmployment receivesBenefits : Prop) : Prop :=
  a.verified ∧ (holdsCoveredEmployment ∧ receivesBenefits)

/-- Section 91. Section 30 limit does not apply for this division. -/
def ordinaryLimitInapplicable (a : Applicability) (computationUnderThisDivision : Prop) : Prop :=
  a.verified ∧ (computationUnderThisDivision)

/-- Section 92. Benefit limited to positive salary difference, using verified section 99 salary and zero floor. -/
def workingPensionerBenefitCeiling (a : Applicability) (benefit annualSalary workSalary : Nat) : Prop :=
  a.verified ∧ (benefit ≤ annualSalary - workSalary)

/-- Section 93. Adjust benefits under applicable plan. -/
def relevantPlanAdjustment (a : Applicability) (determinesPensionerBenefits adjustedUnderRelevantPlan : Prop) : Prop :=
  a.verified ∧ (determinesPensionerBenefits → adjustedUnderRelevantPlan)

/-- Section 94. Annualize applicable section 14 salary at cessation or verified counterfactual. -/
def annualSalaryReferenceScope (a : Applicability) (section14SalaryReference annualized atCessationOrVerifiedCounterfactual : Prop) : Prop :=
  a.verified ∧ (section14SalaryReference ∧ annualized ∧ atCessationOrVerifiedCounterfactual)

/-- Section 95. Special computation for previously concurrent pensionable employments. -/
def concurrentEmploymentAnnualSalary (a : Applicability) (previousConcurrentPensionableEmployment verifiedMethodApplied : Prop) : Prop :=
  a.verified ∧ (previousConcurrentPensionableEmployment → verifiedMethodApplied)

/-- Section 96. Adjustment of salary in years after cessation. -/
def adjustAnnualSalaryAfterCessation (a : Applicability) (laterYear indexedAtApplicableIntervals verifiedIndex : Prop) : Prop :=
  a.verified ∧ (laterYear ∧ indexedAtApplicableIntervals ∧ verifiedIndex)

/-- Section 97. First priority for pension under this plan. -/
def priorityOfOrdinaryPlanBenefit (a : Applicability) (multipleCoveredBenefits paidPlanPensionFirst : Prop) : Prop :=
  a.verified ∧ (multipleCoveredBenefits → paidPlanPensionFirst)

/-- Section 98. Submit application and employer certificate for holding employment and receiving benefits. -/
def applyForConcurrentEmploymentBenefits (a : Applicability) (wishesCoveredEmploymentAndBenefits applied employerCertificateAttached : Prop) : Prop :=
  a.verified ∧ (wishesCoveredEmploymentAndBenefits → applied ∧ employerCertificateAttached)

/-- Section 99. Request employer report in 30 days before anniversary. -/
def anniversaryReportRequest (a : Applicability) (daysBeforeAnniversary : Nat)  (employerReportRequested : Prop) : Prop :=
  a.verified ∧ (0 < daysBeforeAnniversary ∧ daysBeforeAnniversary ≤ 30 ∧ employerReportRequested)

/-- Section 100. Salary estimate change of at least 10% triggers notice within thirty days. -/
def reportSalaryChange (a : Applicability) (variationPercent daysAfterChange : Nat)  (employerInformedRetraiteQuebec : Prop) : Prop :=
  a.verified ∧ (10 ≤ variationPercent → daysAfterChange ≤ 30 ∧ employerInformedRetraiteQuebec)

/-- Section 101. Zero benefit invokes sections 153–162. -/
def zeroBenefitPriorRules (a : Applicability) (benefit : Nat)  (invokedSections153To162 : Prop) : Prop :=
  a.verified ∧ (benefit = 0 ∧ invokedSections153To162)

/-- Section 102. Retraite Québec pays benefit shortfall within two months of report receipt. -/
def payBenefitShortfall (a : Applicability) (monthsAfterReport : Nat)  (benefitsUnderpaid deficiencyPaid : Prop) : Prop :=
  a.verified ∧ (benefitsUnderpaid → deficiencyPaid ∧ monthsAfterReport ≤ 2)

/-- Section 103. Benefits paid at latest from December 31 of year pensioner attains 71. -/
def workingPensionerAge71 (a : Applicability) (holdingPensionableEmployment atEndOfYearAttained71 benefitsPaid : Prop) : Prop :=
  a.verified ∧ (holdingPensionableEmployment ∧ atEndOfYearAttained71 → benefitsPaid)

/-- Section 104. Increase of 1.1% of pensionable salary per verified eligible whole year, before rounding. -/
def serviceRelatedIncrease (a : Applicability) (eligibleYears averagePensionableSalary increase : Nat) : Prop :=
  a.verified ∧ (1000 * increase = 11 * averagePensionableSalary * eligibleYears)

/-- Section 105. Temporary $230 annual amount per qualifying year for employee under 65. -/
def temporaryPerYearAddition (a : Applicability) (age eligibleYears annualAdditionCents : Nat) : Prop :=
  a.verified ∧ (age < 65 ∧ annualAdditionCents = 23000 * eligibleYears)

/-- Section 106. Section 56 applies to additions under 104 and 105. -/
def reductionAppliedToAdditions (a : Applicability) (pensionAdditionUnder104Or105 section56Applied : Prop) : Prop :=
  a.verified ∧ (pensionAdditionUnder104Or105 → section56Applied)

/-- Section 107. Adjust pension additions to verified regulatory cap. -/
def regulatoryAdditionCeiling (a : Applicability) (adjustedAddition regulatoryLimit : Nat) : Prop :=
  a.verified ∧ (adjustedAddition ≤ regulatoryLimit)

/-- Section 108. Index pension additions annually at Québec Pension Plan section 119 time. -/
def indexPensionAdditions (a : Applicability) (additionUnder104Or105 annualIndexation atSection119Time : Prop) : Prop :=
  a.verified ∧ (additionUnder104Or105 → annualIndexation ∧ atSection119Time)

/-- Section 108.1. Freeze specified pension additions during 2018–2023 for pre-2017 eligible cohort. -/
def earlyCohortAdditionFreeze (a : Applicability) (year eventDateKey : Nat)  (coveredAddition paidUnder181FirstParagraph : Prop) : Prop :=
  a.verified ∧ (2018 ≤ year ∧ year ≤ 2023 ∧ eventDateKey < 20170101 ∧ coveredAddition ∧ paidUnder181FirstParagraph)

/-- Section 108.2. Freeze specified pension additions during 2021–2026 for eligible 2017–mid-2019 cohort. -/
def laterCohortAdditionFreeze (a : Applicability) (year eventDateKey : Nat)  (coveredAddition paidUnder181FirstParagraph : Prop) : Prop :=
  a.verified ∧ (2021 ≤ year ∧ year ≤ 2026 ∧ 20161231 < eventDateKey ∧ eventDateKey < 20190701 ∧ coveredAddition ∧ paidUnder181FirstParagraph)

/-- Section 109. Section 63 two percent election reduction excludes section 105 addition. -/
def temporaryAdditionExclusion (a : Applicability) (temporarySection105Addition : Prop) : Prop :=
  a.verified ∧ (temporarySection105Addition)

/-- Section 110. Section 104 extends to deferred pension subject to statutory cessation cutoff. -/
def deferredAdditionScope (a : Applicability) (deferredPension eligibleUnderApplicableCessationRule : Prop) : Prop :=
  a.verified ∧ (deferredPension ∧ eligibleUnderApplicableCessationRule)

/-- Section 111. Up to 90 contributory makeup days unless employee opts out. -/
def gapCreditCeiling (a : Applicability) (creditedDays : Nat)  (eligibleGap contraryNotice : Prop) : Prop :=
  a.verified ∧ (eligibleGap ∧ ¬ contraryNotice ∧ creditedDays ≤ 90)

/-- Section 112. Scope of calendar-year treatment of eligible uncredited service for pension eligibility only. -/
def calendarYearCreditScope (a : Applicability) (atLeastOneDayPensionableEmployment someUncreditedTime : Prop) : Prop :=
  a.verified ∧ (atLeastOneDayPensionableEmployment ∧ someUncreditedTime)

/-- Section 113. Government regulation may establish factor and application criteria for section 112. -/
def reductionFactorRegulation (a : Applicability) (forSection112 establishedByGovernmentRegulation : Prop) : Prop :=
  a.verified ∧ (forSection112 ∧ establishedByGovernmentRegulation)

/-- Section 114. Qualifying other-plan service recognized for eligibility purposes. -/
def qualificationOnlyService (a : Applicability) (earlierPlanCovered serviceVerifiedEligible : Prop) : Prop :=
  a.verified ∧ (earlierPlanCovered ∧ serviceVerifiedEligible)

/-- Section 115. Ordinary annual indexing at section 119 time excluding section 80 pensions. -/
def annualIndexTiming (a : Applicability) (section80R10Pension annualIndexing section119Time : Prop) : Prop :=
  a.verified ∧ (¬ section80R10Pension ∧ annualIndexing ∧ section119Time)

/-- Section 116. First indexing prorated by payable days of verified reference year. -/
def firstIndexingProration (a : Applicability) (payableDays totalDays rateNumerator proratedNumerator : Nat) : Prop :=
  a.verified ∧ (0 < totalDays ∧ payableDays ≤ totalDays ∧ totalDays * proratedNumerator = payableDays * rateNumerator)

/-- Section 116.1. Freeze ordinary pension indexing in 2018–2023 for eligible pre-2017 cohort. -/
def earlyCohortOrdinaryFreeze (a : Applicability) (year eventDateKey : Nat)  (eligibleCohortBasis : Prop) : Prop :=
  a.verified ∧ (2018 ≤ year ∧ year ≤ 2023 ∧ eventDateKey < 20170101 ∧ eligibleCohortBasis)

/-- Section 116.2. Freeze ordinary pension indexing in 2021–2026 for eligible 2017–mid-2019 cohort. -/
def laterCohortOrdinaryFreeze (a : Applicability) (year eventDateKey : Nat)  (eligibleCohortBasis : Prop) : Prop :=
  a.verified ∧ (2021 ≤ year ∧ year ≤ 2026 ∧ 20161231 < eventDateKey ∧ eventDateKey < 20190701 ∧ eligibleCohortBasis)

/-- Section 117. Retraite Québec may commute benefit amounts up to verified indexed $1,229 threshold. -/
def cashCommutationEligibility (a : Applicability) (annualAggregate verifiedIndexedLimit : Nat)  (beneficiaryApplied payable section89Beneficiary : Prop) : Prop :=
  a.verified ∧ (beneficiaryApplied ∧ payable ∧ ¬ section89Beneficiary ∧ annualAggregate ≤ verifiedIndexedLimit)

/-- Section 118. Redemption application for covered unpaid absence in regular public employees plan. -/
def formerRegularPlanAbsenceRedemption (a : Applicability) (unpaidAbsence heldPensionableRegularPlanEmployment applied verifiedQualifyingPeriod : Prop) : Prop :=
  a.verified ∧ (unpaidAbsence ∧ heldPensionableRegularPlanEmployment ∧ applied ∧ verifiedQualifyingPeriod)

/-- Section 121. Prior eligible teacher or officer service credit upon membership change. -/
def teacherOrOfficerServiceTransfer (a : Applicability) (ceasedTeachersOrSuperannuationPlan joinedManagementPlan applicableTransferConditions : Prop) : Prop :=
  a.verified ∧ (ceasedTeachersOrSuperannuationPlan ∧ joinedManagementPlan ∧ applicableTransferConditions)

/-- Section 122. Government and Public Employees Retirement Plan rules apply to covered redemption applications. -/
def applyEarlierRedemptionRules (a : Applicability) (redemptionApplication fallsInListedPredecessorRoute : Prop) : Prop :=
  a.verified ∧ (redemptionApplication ∧ fallsInListedPredecessorRoute)

/-- Section 123. Credit up to 130 contributory days without contributions for qualifying post-1988 leave. -/
def laterMaternityLeaveCredits (a : Applicability) (creditDays : Nat)  (beganAfter1988 regularPlanPensionableEmployment noOfficerContributions : Prop) : Prop :=
  a.verified ∧ (beganAfter1988 ∧ regularPlanPensionableEmployment ∧ noOfficerContributions ∧ creditDays ≤ 130)

/-- Section 124. Section 123 also applies to eligible transitional regular-plan employment case. -/
def extendMaternityLeaveCredit (a : Applicability) (qualifyingLeaveBeganDuringRegularPlan verifiesSection124Transition : Prop) : Prop :=
  a.verified ∧ (qualifyingLeaveBeganDuringRegularPlan ∧ verifiesSection124Transition)

/-- Section 125. Historical 90- or 130-day credit caps for applicable maternity leave periods. -/
def olderMaternityCredit (a : Applicability) (creditDays : Nat)  (verifiedEarlierLeave verifiedLaterLeave satisfiesContributionConditions : Prop) : Prop :=
  a.verified ∧ (satisfiesContributionConditions ∧ ((verifiedEarlierLeave ∧ creditDays ≤ 90) ∨ (verifiedLaterLeave ∧ creditDays ≤ 130)))

/-- Section 126. Former education pensions’ 90- and 120-day credit routes. -/
def legacyEducationLeaveCredit (a : Applicability) (creditDays : Nat)  (verifiedEarlierPeriod qualifyingEarlierPlan completed95Percent verifiedLaterPeriod contributionHistory : Prop) : Prop :=
  a.verified ∧ (contributionHistory ∧ ((verifiedEarlierPeriod ∧ qualifyingEarlierPlan ∧ completed95Percent ∧ creditDays ≤ 90) ∨ (verifiedLaterPeriod ∧ creditDays ≤ 120)))

/-- Section 127. Index eligible legacy leave service by statutory excess over three percentage points, in basis points. -/
def legacyLeaveIndexing (a : Applicability) (indexIncreaseBps rateBps : Nat)  (serviceUnder126 yearUnder130 : Prop) : Prop :=
  a.verified ∧ (serviceUnder126 ∧ yearUnder130 ∧ rateBps = indexIncreaseBps - 300)

/-- Section 128. Prior teaching service credit linked to historic collective agreement, covered grounds and payment. -/
def historicTeachingServiceCredit (a : Applicability) (seniorityRecognizedUnderCoveredAgreement dismissalOrForcedResignationForListedGround coveredSchoolStaff repaymentSatisfied : Prop) : Prop :=
  a.verified ∧ (seniorityRecognizedUnderCoveredAgreement ∧ dismissalOrForcedResignationForListedGround ∧ coveredSchoolStaff ∧ repaymentSatisfied)

/-- Section 129. Extends eligible teaching-service rule to specified management employees. -/
def managementEmployeeTeachingCredits (a : Applicability) (schoolServiceCentreOrBoard managementStaff coveredHistoricalDismissalOrResignation : Prop) : Prop :=
  a.verified ∧ (schoolServiceCentreOrBoard ∧ managementStaff ∧ coveredHistoricalDismissalOrResignation)

/-- Section 130. Credit pre-1968 teaching where former member lost membership for listed reason at applicable time. -/
def pre1968TeachingCredit (a : Applicability) (qualifiedFormerPlan priorTeachingBefore1968 contributionsRefunded qualifyingLifeEvent withinStatutoryWindow : Prop) : Prop :=
  a.verified ∧ (qualifiedFormerPlan ∧ priorTeachingBefore1968 ∧ contributionsRefunded ∧ qualifyingLifeEvent ∧ withinStatutoryWindow)

/-- Section 131. December 31 indexation of the statutory $4,159 amount using verified Schedule VII rate. -/
def indexLegacyAmount (a : Applicability) (priorCents annualRateBps adjustedCents : Nat)  (december31 scheduleVIIRate : Prop) : Prop :=
  a.verified ∧ (december31 ∧ scheduleVIIRate ∧ 10000 * adjustedCents = priorCents * (10000 + annualRateBps))

end QuebecLaw.ManagementPersonnelPension.Provisions093To184
