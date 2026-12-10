import Std

namespace QuebecLaw.GovernmentEmployeesRetirement.Provisions106To210

/-- Applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  verifiedTemporalAndPlanScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.verifiedTemporalAndPlanScope

/-- Section 40. Ordinary eligible pension begins on retirement date. -/
def ordinaryPensionCommencement (a : Applicability) (retirementDay payableDay : Nat)  (eligible : Prop) : Prop :=
  a.verified ∧ (eligible ∧ retirementDay = payableDay)

/-- Section 40.1. Cancellation available before receipt of first payment calculated on confirmed amount. -/
def cancelPensionApplication (a : Applicability) (applicationMade confirmedAmountFirstPaymentReceived : Prop) : Prop :=
  a.verified ∧ (applicationMade ∧ ¬ confirmedAmountFirstPaymentReceived)

/-- Section 41. Ordinary pension ends first day of month following pensioner’s death. -/
def ordinaryPensionEnd (a : Applicability) (endDay firstDayNextMonth : Nat)  (pensionerDied : Prop) : Prop :=
  a.verified ∧ (pensionerDied ∧ endDay = firstDayNextMonth)

/-- Section 43. Spousal pension trigger on death of qualifying employee or cessation of pension by death. -/
def ordinarySpousePensionTrigger (a : Applicability) (eligibleEmployeeDied pensionerPaymentCeasedOnDeath verifiedSpouse : Prop) : Prop :=
  a.verified ∧ ((eligibleEmployeeDied ∨ pensionerPaymentCeasedOnDeath) ∧ verifiedSpouse)

/-- Section 43.1. Elective 2% lifetime reduction and 60% survivor amount on reduced basis. -/
def enhancedSpouseElection (a : Applicability) (base reduced spouseAmount : Nat)  (validElection : Prop) : Prop :=
  a.verified ∧ (validElection ∧ 100 * reduced = 98 * base ∧ 100 * spouseAmount = 60 * reduced)

/-- Section 43.1.1. Spousal route when pensioner dies after application but before election response and before the 31st day after notice. -/
def specialPensionerDeathRoute (a : Applicability) (daysAfterElectionNotice : Nat)  (deathAfterApplicationReceived spouseQualified electionResponseReceived : Prop) : Prop :=
  a.verified ∧ (deathAfterApplicationReceived ∧ spouseQualified ∧ daysAfterElectionNotice < 31 ∧ ¬ electionResponseReceived)

/-- Section 43.2. Minimum actuarial value for qualifying spouse pension based on adjusted contributions with interest. -/
def actuarialSurvivorFloor (a : Applicability) (actuarialValue adjustedContributionBase : Nat) : Prop :=
  a.verified ∧ (adjustedContributionBase ≤ actuarialValue)

/-- Section 44. Marriage and civil union routes to spouse status. -/
def formalSpouse (a : Applicability) (marriage civilUnion : Prop) : Prop :=
  a.verified ∧ (marriage ∨ civilUnion)

/-- Section 45. Lifetime spousal pension payable until first day of month after death. -/
def spousePensionEnd (a : Applicability) (endDay firstDayNextMonth : Nat)  (spouseDied : Prop) : Prop :=
  a.verified ∧ (spouseDied ∧ endDay = firstDayNextMonth)

/-- Section 46. Contribution refund on death before pension eligibility and under two years of service. -/
def shortServiceDeathRefund (a : Applicability) (serviceMonths : Nat)  (diedBeforePensionEligibility section58And59Satisfied : Prop) : Prop :=
  a.verified ∧ (diedBeforePensionEligibility ∧ serviceMonths < 24 ∧ section58And59Satisfied)

/-- Section 46.1. At least two years of service yields higher of verified contributions with interest or deferred actuarial value. -/
def longerServiceDeathAmount (a : Applicability) (serviceMonths contributionWithInterest actuarialDeferredValue entitlement : Nat)  (diedBeforePensionEligibility : Prop) : Prop :=
  a.verified ∧ (diedBeforePensionEligibility ∧ 24 ≤ serviceMonths ∧ entitlement = max contributionWithInterest actuarialDeferredValue)

/-- Section 46.2. Refund to successors on pensioner death without entitled spouse. -/
def noSpouseDeathRefund (a : Applicability) (pensionerDied spouseEntitled section58And59Satisfied : Prop) : Prop :=
  a.verified ∧ (pensionerDied ∧ ¬ spouseEntitled ∧ section58And59Satisfied)

/-- Section 46.3. Scope of refund after recipient spouse’s death. -/
def refundAfterSpouseDeath (a : Applicability) (spouseDied receivingDivisionIIPension successorsOfEmployee : Prop) : Prop :=
  a.verified ∧ (spouseDied ∧ receivingDivisionIIPension ∧ successorsOfEmployee)

/-- Section 47. Ordinary contribution refund gate for under-55 employees with under two years’ service. -/
def shortServiceCessationRefund (a : Applicability) (age serviceMonths : Nat)  (ceased beforePensionEligibility : Prop) : Prop :=
  a.verified ∧ (age < 55 ∧ serviceMonths < 24 ∧ ceased ∧ beforePensionEligibility)

/-- Section 49. Prior credited service retained upon new participation without refund. -/
def returnWithoutRefund (a : Applicability) (coveredUnder47 participatedAgain refundAlreadyReceived : Prop) : Prop :=
  a.verified ∧ (coveredUnder47 ∧ participatedAgain ∧ ¬ refundAlreadyReceived)

/-- Section 49.1. 211-day payment rule with medical certificate exception. -/
def refundPaymentDelay (a : Applicability) (daysSinceFinalCessation : Nat)  (entitled certifiedTwoYearIllness : Prop) : Prop :=
  a.verified ∧ (entitled ∧ (211 ≤ daysSinceFinalCessation ∨ certifiedTwoYearIllness))

/-- Section 50. Paid and exempt amounts in ordinary refund contribution base, excluding sections 46.1 and 54. -/
def contributionRefundBase (a : Applicability) (paid exempt contributions : Nat)  (ordinaryDivisionCalculation : Prop) : Prop :=
  a.verified ∧ (ordinaryDivisionCalculation ∧ contributions = paid + exempt)

/-- Section 51. Deferred pension gate at two years of service. -/
def deferredPensionEligibility (a : Applicability) (serviceMonths : Nat)  (ceased ordinaryPensionEligible section21Applies : Prop) : Prop :=
  a.verified ∧ (ceased ∧ ¬ ordinaryPensionEligible ∧ ¬ section21Applies ∧ 24 ≤ serviceMonths)

/-- Section 53. Cancel deferred annuity when new pensionable employment and service is added. -/
def deferredAnnuityCancellation (a : Applicability) (holdsPensionableEmploymentAgain newServiceAddedToPrevious : Prop) : Prop :=
  a.verified ∧ (holdsPensionableEmploymentAgain ∧ newServiceAddedToPrevious)

/-- Section 54. Deferred annuity calculated on ordinary pension basis subject to adjustments. -/
def deferredAnnuityBasicMethod (a : Applicability) (usesOrdinaryPensionMethod statutoryAdjustmentsApplied : Prop) : Prop :=
  a.verified ∧ (usesOrdinaryPensionMethod ∧ statutoryAdjustmentsApplied)

/-- Section 55. Refund interest under schedule rates for corresponding periods. -/
def refundInterestSchedules (a : Applicability) (contributionRefund usesScheduleVIOrVII applicablePeriod : Prop) : Prop :=
  a.verified ∧ (contributionRefund ∧ usesScheduleVIOrVII ∧ applicablePeriod)

/-- Section 57. Pension route for accrued service upon becoming Assembly Member before pension grant. -/
def assemblyMemberPensionRoute (a : Applicability) (becameAssemblyMember beforeGrant creditedService : Prop) : Prop :=
  a.verified ∧ (becameAssemblyMember ∧ beforeGrant ∧ creditedService)

/-- Section 58. Deduct verified paid pension benefits against contribution reimbursement. -/
def refundDeductsBenefits (a : Applicability) (contributions paidBenefits refund : Nat) : Prop :=
  a.verified ∧ (paidBenefits ≤ contributions ∧ refund = contributions - paidBenefits)

/-- Section 59. Return amount paid to acquire pension credit when employee dies before credit payable. -/
def unpaidPensionCreditRefund (a : Applicability) (employeeDied pensionCreditAcquired creditBecamePayable : Prop) : Prop :=
  a.verified ∧ (employeeDied ∧ pensionCreditAcquired ∧ ¬ creditBecamePayable)

/-- Section 59.0.1. Required all-benefits scope, timely receipt and required notice information. -/
def spousalWaiverOrRevocation (a : Applicability) (allSpousalBenefits noticeReceivedBeforeDeath containsRegulatoryInformation : Prop) : Prop :=
  a.verified ∧ (allSpousalBenefits ∧ noticeReceivedBeforeDeath ∧ containsRegulatoryInformation)

/-- Section 59.1. Higher of verified contributions with interest and pension actuarial value under cessation route. -/
def illnessWithdrawalAmount (a : Applicability) (contributionWithInterest actuarialValue withdrawal : Nat)  (pensioner certifiedTwoYearIllness ceased planEntitlementQualifies : Prop) : Prop :=
  a.verified ∧ (¬ pensioner ∧ certifiedTwoYearIllness ∧ ceased ∧ planEntitlementQualifies ∧ withdrawal = max contributionWithInterest actuarialValue)

/-- Section 59.2. Associated applicable pension-credit amount for specified illness withdrawal routes. -/
def associatedCreditWithdrawal (a : Applicability) (qualifiesUnderListedRoute verifiedAssociatedCredit : Prop) : Prop :=
  a.verified ∧ (qualifiesUnderListedRoute ∧ verifiedAssociatedCredit)

/-- Section 59.3. Qualifying refund cancels entitlement to other plan benefits. -/
def withdrawalCancelsOtherEntitlements (a : Applicability) (refund59_1AndApplicable59_2 paid : Prop) : Prop :=
  a.verified ∧ (refund59_1AndApplicable59_2 ∧ paid)

/-- Section 59.3.1. Spouse may seek reversal of qualifying reimbursement subject to statutory conditions. -/
def spouseCancellationRequest (a : Applicability) (qualifyingEmployeeDied verifiedSpouse applicableRefundEligibility : Prop) : Prop :=
  a.verified ∧ (qualifyingEmployeeDied ∧ verifiedSpouse ∧ applicableRefundEligibility)

/-- Section 59.4. Persons reached by employment-status return rules following illness withdrawal. -/
def continuedEmploymentStatusScope (a : Applicability) (ceasedUnderSecondParagraph59_1 ceasedUnderImportedRule : Prop) : Prop :=
  a.verified ∧ ((ceasedUnderSecondParagraph59_1 ∨ ceasedUnderImportedRule))

/-- Section 59.5. Recredit route for previously credited service after section 59.1 reimbursement. -/
def recreditPreviouslyCreditedService (a : Applicability) (usedSection59_1 previouslyCredited meetsRecreditConditions : Prop) : Prop :=
  a.verified ∧ (usedSection59_1 ∧ previouslyCredited ∧ meetsRecreditConditions)

/-- Section 59.6. Recredit route for service that would have accrued after application. -/
def recreditWouldHaveEarnedService (a : Applicability) (usedSecondParagraph59_1 wouldHaveAccruedService meetsRecreditConditions : Prop) : Prop :=
  a.verified ∧ (usedSecondParagraph59_1 ∧ wouldHaveAccruedService ∧ meetsRecreditConditions)

/-- Section 59.6.0.1. Previously credited service route after Management Personnel Plan section 80 election. -/
def managementPreviouslyCreditedService (a : Applicability) (usedSection80ManagementPlan previouslyCredited meetsRecreditConditions : Prop) : Prop :=
  a.verified ∧ (usedSection80ManagementPlan ∧ previouslyCredited ∧ meetsRecreditConditions)

/-- Section 59.6.0.2. Would-have-accrued service route after specified Management Personnel Plan withdrawal. -/
def managementWouldHaveAccruedService (a : Applicability) (usedSecondParagraph80ManagementPlan wouldHaveAccrued meetsRecreditConditions : Prop) : Prop :=
  a.verified ∧ (usedSecondParagraph80ManagementPlan ∧ wouldHaveAccrued ∧ meetsRecreditConditions)

/-- Section 59.6.1. Qualifying total permanent disability transfer to locked-in retirement account. -/
def disabledDeferredTransfer (a : Applicability) (pensioner taxLawDisability ceased onlyDeferredPension : Prop) : Prop :=
  a.verified ∧ (¬ pensioner ∧ taxLawDisability ∧ ceased ∧ onlyDeferredPension)

/-- Section 60. Ordinary age gate for continued pensionable employment under this plan. -/
def age65ConcurrentEmployment (a : Applicability) (age : Nat)  (worksUnderThisPlan : Prop) : Prop :=
  a.verified ∧ (65 ≤ age ∧ worksUnderThisPlan)

/-- Section 61. Deemed retirement and nonemployee status within scope of statutory plan. -/
def receivingBenefitsDeemedRetired (a : Applicability) (holdsCoveredEmployment receivesBenefits : Prop) : Prop :=
  a.verified ∧ (holdsCoveredEmployment ∧ receivesBenefits)

/-- Section 61.1. Section 18.1 limit does not apply for this division. -/
def ordinaryLimitInapplicable (a : Applicability) (computationUnderThisDivision : Prop) : Prop :=
  a.verified ∧ (computationUnderThisDivision)

/-- Section 62. Benefit limited to positive salary difference, using verified section 69 salary and zero floor. -/
def workingPensionerBenefitCeiling (a : Applicability) (benefit annualSalary workSalary : Nat) : Prop :=
  a.verified ∧ (benefit ≤ annualSalary - workSalary)

/-- Section 63. Adjust benefits under applicable plan. -/
def relevantPlanAdjustment (a : Applicability) (determinesPensionerBenefits adjustedUnderRelevantPlan : Prop) : Prop :=
  a.verified ∧ (determinesPensionerBenefits → adjustedUnderRelevantPlan)

/-- Section 64. Annualize applicable section 14 salary at cessation or verified counterfactual. -/
def annualSalaryReferenceScope (a : Applicability) (section14SalaryReference annualized atCessationOrVerifiedCounterfactual : Prop) : Prop :=
  a.verified ∧ (section14SalaryReference ∧ annualized ∧ atCessationOrVerifiedCounterfactual)

/-- Section 65. Special computation for previously concurrent pensionable employments. -/
def concurrentEmploymentAnnualSalary (a : Applicability) (previousConcurrentPensionableEmployment verifiedMethodApplied : Prop) : Prop :=
  a.verified ∧ (previousConcurrentPensionableEmployment → verifiedMethodApplied)

/-- Section 66. Adjustment of salary in years after cessation. -/
def adjustAnnualSalaryAfterCessation (a : Applicability) (laterYear indexedAtApplicableIntervals verifiedIndex : Prop) : Prop :=
  a.verified ∧ (laterYear ∧ indexedAtApplicableIntervals ∧ verifiedIndex)

/-- Section 67. First priority for pension under this plan. -/
def priorityOfOrdinaryPlanBenefit (a : Applicability) (multipleCoveredBenefits paidPlanPensionFirst : Prop) : Prop :=
  a.verified ∧ (multipleCoveredBenefits → paidPlanPensionFirst)

/-- Section 68. Submit application and employer certificate for holding employment and receiving benefits. -/
def applyForConcurrentEmploymentBenefits (a : Applicability) (wishesCoveredEmploymentAndBenefits applied employerCertificateAttached : Prop) : Prop :=
  a.verified ∧ (wishesCoveredEmploymentAndBenefits → applied ∧ employerCertificateAttached)

/-- Section 69. Request employer report in 30 days before anniversary. -/
def anniversaryReportRequest (a : Applicability) (daysBeforeAnniversary : Nat)  (employerReportRequested : Prop) : Prop :=
  a.verified ∧ (0 < daysBeforeAnniversary ∧ daysBeforeAnniversary ≤ 30 ∧ employerReportRequested)

/-- Section 70. Salary estimate change of at least 10% triggers notice within thirty days. -/
def reportSalaryChange (a : Applicability) (variationPercent daysAfterChange : Nat)  (employerInformedRetraiteQuebec : Prop) : Prop :=
  a.verified ∧ (10 ≤ variationPercent → daysAfterChange ≤ 30 ∧ employerInformedRetraiteQuebec)

/-- Section 71. Zero benefit invokes sections 117–122 as at December 31, 2006. -/
def zeroBenefitPriorRules (a : Applicability) (benefit : Nat)  (usedDecember2006Text : Prop) : Prop :=
  a.verified ∧ (benefit = 0 ∧ usedDecember2006Text)

/-- Section 72. Retraite Québec pays benefit shortfall within two months of report receipt. -/
def payBenefitShortfall (a : Applicability) (monthsAfterReport : Nat)  (benefitsUnderpaid deficiencyPaid : Prop) : Prop :=
  a.verified ∧ (benefitsUnderpaid → deficiencyPaid ∧ monthsAfterReport ≤ 2)

/-- Section 73. Benefits paid at latest from December 31 of year pensioner attains 71. -/
def workingPensionerAge71 (a : Applicability) (holdingPensionableEmployment atEndOfYearAttained71 benefitsPaid : Prop) : Prop :=
  a.verified ∧ (holdingPensionableEmployment ∧ atEndOfYearAttained71 → benefitsPaid)

/-- Section 73.1. Increase of 1.1% of pensionable salary per verified eligible whole year, before rounding. -/
def serviceRelatedIncrease (a : Applicability) (eligibleYears averagePensionableSalary increase : Nat) : Prop :=
  a.verified ∧ (1000 * increase = 11 * averagePensionableSalary * eligibleYears)

/-- Section 73.2. Temporary $230 annual amount per qualifying year for employee under 65. -/
def temporaryPerYearAddition (a : Applicability) (age eligibleYears annualAdditionCents : Nat) : Prop :=
  a.verified ∧ (age < 65 ∧ annualAdditionCents = 23000 * eligibleYears)

/-- Section 73.3. Section 38 applies to additions under 73.1 and 73.2. -/
def reductionAppliedToAdditions (a : Applicability) (pensionAdditionUnder731Or732 section38Applied : Prop) : Prop :=
  a.verified ∧ (pensionAdditionUnder731Or732 → section38Applied)

/-- Section 73.4. Adjust pension additions to verified regulatory cap. -/
def regulatoryAdditionCeiling (a : Applicability) (adjustedAddition regulatoryLimit : Nat) : Prop :=
  a.verified ∧ (adjustedAddition ≤ regulatoryLimit)

/-- Section 73.5. Index pension additions annually at Québec Pension Plan section 119 time. -/
def indexPensionAdditions (a : Applicability) (additionUnder731Or732 annualIndexation atSection119Time : Prop) : Prop :=
  a.verified ∧ (additionUnder731Or732 → annualIndexation ∧ atSection119Time)

/-- Section 73.6. Section 43.1 two percent election reduction excludes section 73.2 addition. -/
def temporaryAdditionExclusion (a : Applicability) (temporarySection732Addition : Prop) : Prop :=
  a.verified ∧ (temporarySection732Addition)

/-- Section 73.7. Section 73.1 extends to deferred pension subject to statutory cessation cutoff. -/
def deferredAdditionScope (a : Applicability) (deferredPension eligibleUnderApplicableCessationRule : Prop) : Prop :=
  a.verified ∧ (deferredPension ∧ eligibleUnderApplicableCessationRule)

/-- Section 74. Up to 90 contributory makeup days unless employee opts out. -/
def gapCreditCeiling (a : Applicability) (creditedDays : Nat)  (eligibleGap contraryNotice : Prop) : Prop :=
  a.verified ∧ (eligibleGap ∧ ¬ contraryNotice ∧ creditedDays ≤ 90)

/-- Section 74.1. Scope of calendar-year treatment of eligible uncredited service beginning in 1987. -/
def calendarYearCreditScope (a : Applicability) (year : Nat)  (atLeastOneDayPensionableEmployment someUncreditedTime : Prop) : Prop :=
  a.verified ∧ (1987 ≤ year ∧ atLeastOneDayPensionableEmployment ∧ someUncreditedTime)

/-- Section 74.2. Government regulation may establish factor and application criteria for section 74.1. -/
def reductionFactorRegulation (a : Applicability) (forSection741 establishedByGovernmentRegulation : Prop) : Prop :=
  a.verified ∧ (forSection741 ∧ establishedByGovernmentRegulation)

/-- Section 75. Earlier supplemental service credited solely for pension eligibility. -/
def earlierServiceRecognition (a : Applicability) (eligiblePensionCredit pensionOrDeferredOrPaidUpFromCoveredService : Prop) : Prop :=
  a.verified ∧ (eligiblePensionCredit ∨ pensionOrDeferredOrPaidUpFromCoveredService)

/-- Section 76. Definition of paid-up annuity under qualifying supplemental plan. -/
def paidUpAnnuity (a : Applicability) (supplementalEmployerPlan coveredEmployer insuredOrGuaranteedAsRequired : Prop) : Prop :=
  a.verified ∧ (supplementalEmployerPlan ∧ coveredEmployer ∧ insuredOrGuaranteedAsRequired)

/-- Section 77. Ordinary annual indexing at section 119 time excluding section 80 pensions. -/
def annualIndexTiming (a : Applicability) (section80Pension annualIndexing section119Time : Prop) : Prop :=
  a.verified ∧ (¬ section80Pension ∧ annualIndexing ∧ section119Time)

/-- Section 77.0.1. Enhanced indexing requires surplus above 20% of benefits and sufficient excess to finance additional cost. -/
def surplusIndexationGate (a : Applicability) (actuarialSurplus actuarialBenefits additionalCost : Nat)  (coveredService advantageous confirmedReport : Prop) : Prop :=
  a.verified ∧ (coveredService ∧ advantageous ∧ confirmedReport ∧ actuarialBenefits < 5 * actuarialSurplus ∧ actuarialBenefits + 5 * additionalCost ≤ 5 * actuarialSurplus)

/-- Section 77.0.2. Government decision under linked indexing route by July 1. -/
def governmentIndexationDecision (a : Applicability) (firstParagraph7701Applies decisionByJuly1 : Prop) : Prop :=
  a.verified ∧ (firstParagraph7701Applies ∧ decisionByJuly1)

/-- Section 78. First indexing prorated by payable days of verified reference year. -/
def firstIndexingProration (a : Applicability) (payableDays totalDays rateNumerator proratedNumerator : Nat) : Prop :=
  a.verified ∧ (0 < totalDays ∧ payableDays ≤ totalDays ∧ totalDays * proratedNumerator = payableDays * rateNumerator)

/-- Section 79. Retraite Québec may commute benefit amounts up to verified indexed $811 threshold. -/
def cashCommutationEligibility (a : Applicability) (annualAggregate verifiedIndexedLimit : Nat)  (beneficiaryApplied payable section60Beneficiary : Prop) : Prop :=
  a.verified ∧ (beneficiaryApplied ∧ payable ∧ ¬ section60Beneficiary ∧ annualAggregate ≤ verifiedIndexedLimit)

/-- Section 80. Retraite Québec payment of affected supplemental pensions or deferred annuities. -/
def retirementPaymentAfterTransfer (a : Applicability) (ceasedSupplementalMembershipAtTransfer pollUnderSection6 relevantPensionOrDeferredAnnuity : Prop) : Prop :=
  a.verified ∧ (ceasedSupplementalMembershipAtTransfer ∧ pollUnderSection6 ∧ relevantPensionOrDeferredAnnuity)

/-- Section 81. Refund with interest under qualifying transferred supplemental plan before age 65. -/
def supplementalPlanRefundRoute (a : Applicability) (age : Nat)  (ceasedSupplementalMembershipAtTransfer supplementalRefundEntitled fundsTransferred : Prop) : Prop :=
  a.verified ∧ (age < 65 ∧ ceasedSupplementalMembershipAtTransfer ∧ supplementalRefundEntitled ∧ fundsTransferred)

/-- Section 82. Retraite Québec pays using supplemental conditions and statutory payment manner. -/
def supplementalRetirementPayment (a : Applicability) (paidByRetraiteQuebec followsSupplementalTerms mannerUnder148 : Prop) : Prop :=
  a.verified ∧ (paidByRetraiteQuebec ∧ followsSupplementalTerms ∧ mannerUnder148)

/-- Section 84. Pension under historical section 106 paid for life. -/
def legacyPensionLifetime (a : Applicability) (grantedUnderPrior106 : Prop) : Prop :=
  a.verified ∧ (grantedUnderPrior106)

/-- Section 85. Sections 91–93 do not apply to section 84 case. -/
def excludePriorSectionsForLegacyPension (a : Applicability) (section84Case : Prop) : Prop :=
  a.verified ∧ (section84Case)

/-- Section 85.1. Historical maternity or pregnancy-related leave credit ceilings in two periods, with verified contribution history. -/
def historicPregnancyLeaveCredit (a : Applicability) (creditedDays : Nat)  (firstPeriod qualifyingEarlierPlan completed95Percent secondPeriod contributionHistoryVerified : Prop) : Prop :=
  a.verified ∧ (contributionHistoryVerified ∧ ((firstPeriod ∧ qualifyingEarlierPlan ∧ completed95Percent ∧ creditedDays ≤ 90) ∨ (secondPeriod ∧ creditedDays ≤ 120)))

end QuebecLaw.GovernmentEmployeesRetirement.Provisions106To210
