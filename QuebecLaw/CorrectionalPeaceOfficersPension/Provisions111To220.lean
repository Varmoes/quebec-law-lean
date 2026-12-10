import Std

namespace QuebecLaw.CorrectionalPeaceOfficersPension.Provisions111To220

/-- R-9.2, s. 47.14. Models the ordinary conditions for treating concurrent jobs as one for harmonized service. -/
def sameEmployerHarmonizedService (verifiedApplicableVersion : Prop)
    (simultaneous sameEmployer samePayBasis sameReferencePeriods : Prop) : Prop :=
  verifiedApplicableVersion ∧ (simultaneous ∧ sameEmployer ∧ samePayBasis ∧ sameReferencePeriods)

/-- R-9.2, s. 47.15. Models the contribution period fraction for the 260-day basis. -/
def contributoryFraction260 (verifiedApplicableVersion : Prop)
    (contributoryDays numerator denominator : Nat) : Prop :=
  verifiedApplicableVersion ∧ (numerator = contributoryDays ∧ denominator = 260)

/-- R-9.2, s. 47.16. Models the subject of the delegated method-setting authority. -/
def concurrentEmploymentRegulation (verifiedApplicableVersion : Prop)
    (setsMethodForConcurrentJobsDuringYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (setsMethodForConcurrentJobsDuringYear)

/-- R-9.2, s. 47.17. Models reuse of original plan data for average pensionable salary. -/
def transferSalaryInputs (verifiedApplicableVersion : Prop)
    (coveredServiceCredited previousPlanInputsUsed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredServiceCredited → previousPlanInputsUsed)

/-- R-9.2, s. 47.18. Models year allocation of a qualifying lump-sum adjustment paid after 2006. -/
def allocatePriorYearLumpSum (verifiedApplicableVersion : Prop)
    (paidAfter2006 qualifyingAdjustment allocatedAmongRelevantYears : Prop) : Prop :=
  verifiedApplicableVersion ∧ (paidAfter2006 ∧ qualifyingAdjustment → allocatedAmongRelevantYears)

/-- R-9.2, s. 49. Models the salary floor for paragraph 44.2(1). -/
def pensionableSalaryFloor (verifiedApplicableVersion : Prop)
    (salaryDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (7000 ≤ salaryDollars)

/-- R-9.2, s. 50. Models the monthly reduction rate as a fraction of the pension. -/
def earlyPensionReduction (verifiedApplicableVersion : Prop)
    (months reductionNumerator reductionDenominator : Nat) : Prop :=
  verifiedApplicableVersion ∧ (reductionNumerator = months ∧ reductionDenominator = 300)

/-- R-9.2, s. 51. Models the trigger month using continuous month numbers for the sixty-fifth birthday and retirement. -/
def coordinationStartsNextMonth (verifiedApplicableVersion : Prop)
    (birthMonth retirementMonth startMonth : Nat) : Prop :=
  verifiedApplicableVersion ∧ (startMonth = max birthMonth retirementMonth + 1)

/-- R-9.2, s. 52. Models the cap by a separately established basic public pension. -/
def coordinationReductionCap (verifiedApplicableVersion : Prop)
    (reduction basicPublicPension : Nat) : Prop :=
  verifiedApplicableVersion ∧ (reduction ≤ basicPublicPension)

/-- R-9.2, s. 52.1. Models the cap using the combined statutory pension amounts and prescribed ceiling as inputs. -/
def prescribedPensionMaximum (verifiedApplicableVersion : Prop)
    (pension prescribedMaximum : Nat) : Prop :=
  verifiedApplicableVersion ∧ (pension ≤ prescribedMaximum)

/-- R-9.2, s. 53. Models ordinary start under the presumption of retirement the next day. -/
def ordinaryRetirementPaymentStart (verifiedApplicableVersion : Prop)
    (lastEmploymentDay paymentStart : Nat) : Prop :=
  verifiedApplicableVersion ∧ (paymentStart = lastEmploymentDay + 1)

/-- R-9.2, s. 54. Models the month whose first day marks the payment endpoint. -/
def pensionPaymentAfterDeathBoundary (verifiedApplicableVersion : Prop)
    (deathMonth endMonth : Nat) : Prop :=
  verifiedApplicableVersion ∧ (endMonth = deathMonth + 1)

/-- R-9.2, s. 56. Models the half-rate surviving spouse pension on the legally adjusted base. -/
def ordinarySpousePension (verifiedApplicableVersion : Prop)
    (adjustedPension spouseAmount : Nat) : Prop :=
  verifiedApplicableVersion ∧ (2 * spouseAmount = adjustedPension)

/-- R-9.2, s. 56.1. Models the employee or pensioner’s 2% reduction for the election. -/
def enhancedSpouseElectionReduction (verifiedApplicableVersion : Prop)
    (baseAmount electedAmount : Nat) : Prop :=
  verifiedApplicableVersion ∧ (100 * electedAmount = 98 * baseAmount)

/-- R-9.2, s. 56.1.1. Models use of the special statutory pension calculation when the stated conditions hold. -/
def specialSpousePensionBasis (verifiedApplicableVersion : Prop)
    (specialConditionsMet alternativeStatutoryBasisUsed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (specialConditionsMet → alternativeStatutoryBasisUsed)

/-- R-9.2, s. 57. Models the surviving spouse half rate for the verified transition group. -/
def legacyPeaceOfficerSpouseRate (verifiedApplicableVersion : Prop)
    (legacyConditionsMet : Prop) (adjustedPension spouseAmount : Nat) : Prop :=
  verifiedApplicableVersion ∧ (legacyConditionsMet ∧ 2 * spouseAmount = adjustedPension)

/-- R-9.2, s. 58. Models the marriage and civil union routes. -/
def formalSpouseStatus (verifiedApplicableVersion : Prop)
    (married civilUnion : Prop) : Prop :=
  verifiedApplicableVersion ∧ (married ∨ civilUnion)

/-- R-9.2, s. 59. Models the unmarried dependent child age and study test. -/
def dependentChildAge (verifiedApplicableVersion : Prop)
    (unmarried dependent fullTimeDesignatedStudent : Prop) (age : Nat) : Prop :=
  verifiedApplicableVersion ∧ (unmarried ∧ dependent ∧ (age < 18 ∨ (age < 21 ∧ fullTimeDesignatedStudent)))

/-- R-9.2, s. 60. Models commencement at actual or hypothetical spouse pension payment date. -/
def childPensionCommencement (verifiedApplicableVersion : Prop)
    (childStart ordinarySpouseStart : Nat) : Prop :=
  verifiedApplicableVersion ∧ (childStart = ordinarySpouseStart)

/-- R-9.2, s. 61. Models first day of next month as beneficiary loss-of-entitlement endpoint. -/
def survivorPaymentEndpoint (verifiedApplicableVersion : Prop)
    (lossMonth endpointMonth : Nat) : Prop :=
  verifiedApplicableVersion ∧ (endpointMonth = lossMonth + 1)

/-- R-9.2, s. 62. Models ordinary deferred pension eligibility. -/
def deferredPensionBasicEligibility (verifiedApplicableVersion : Prop)
    (atLeastTwoCreditedYears leftPlan priorPensionEntitlement serviceTransferred : Prop) : Prop :=
  verifiedApplicableVersion ∧ (atLeastTwoCreditedYears ∧ leftPlan ∧ ¬ priorPensionEntitlement ∧ ¬ serviceTransferred)

/-- R-9.2, s. 63. Models the ordinary age-based deferred payment trigger. -/
def deferredPaymentAtAge65 (verifiedApplicableVersion : Prop)
    (attained65 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (attained65)

/-- R-9.2, s. 64. Models the pension entitlement principle for prior credited service. -/
def assemblyMemberPriorService (verifiedApplicableVersion : Prop)
    (becameAssemblyMemberBeforeGrant paymentForCreditedService : Prop) : Prop :=
  verifiedApplicableVersion ∧ (becameAssemblyMemberBeforeGrant → paymentForCreditedService)

/-- R-9.2, s. 65. Models deferred pension cancellation and new service accumulation on return. -/
def cancelDeferredOnReentry (verifiedApplicableVersion : Prop)
    (rejoinsPlan pensionCancelled newServiceAdded : Prop) : Prop :=
  verifiedApplicableVersion ∧ (rejoinsPlan → pensionCancelled ∧ newServiceAdded)

/-- R-9.2, s. 66. Models the ordinary pension calculation method and lifetime payment. -/
def deferredAnnualPensionTreatment (verifiedApplicableVersion : Prop)
    (ordinaryComputation paidForLife : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ordinaryComputation ∧ paidForLife)

/-- R-9.2, s. 66.1. Models the prescribed grouping and qualification. -/
def additionalBenefitCategory (verifiedApplicableVersion : Prop)
    (designatedCategory compliesWithPrescribedTerms : Prop) : Prop :=
  verifiedApplicableVersion ∧ (designatedCategory ∧ compliesWithPrescribedTerms)

/-- R-9.2, s. 66.3. Models the greatest permitted regulatory retroactivity by statutory month count. -/
def additionalBenefitRetroactivity (verifiedApplicableVersion : Prop)
    (monthsBeforeAdoption : Nat) : Prop :=
  verifiedApplicableVersion ∧ (monthsBeforeAdoption ≤ 12)

/-- R-9.2, s. 66.4. Models the subject of the regulatory grant. -/
def supplementaryBenefitsAuthority (verifiedApplicableVersion : Prop)
    (paymentAddedToPensionProvidedByRegulation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (paymentAddedToPensionProvidedByRegulation)

/-- R-9.2, s. 66.5. Models employee financing and contribution allocation. -/
def supplementaryBenefitsFunding (verifiedApplicableVersion : Prop)
    (employeeFinancing verifiedSection42ContributionsAllocated : Prop) : Prop :=
  verifiedApplicableVersion ∧ (employeeFinancing ∧ verifiedSection42ContributionsAllocated)

/-- R-9.2, s. 66.7. Models simultaneous preparation of a separate valuation. -/
def supplementaryValuationTiming (verifiedApplicableVersion : Prop)
    (separateActuarialValuation coincidesWithSection126Valuation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (separateActuarialValuation ∧ coincidesWithSection126Valuation)

/-- R-9.2, s. 66.8. Models allocation exclusively to the employee portion. -/
def supplementaryValuationExcess (verifiedApplicableVersion : Prop)
    (surplusIdentified usedOnlyForEmployeeShare : Prop) : Prop :=
  verifiedApplicableVersion ∧ (surplusIdentified → usedOnlyForEmployeeShare)

/-- R-9.2, s. 66.9. Models the twelve-month regulation retroactivity ceiling. -/
def supplementaryBenefitRetroactivity (verifiedApplicableVersion : Prop)
    (monthsBeforeAdoption : Nat) : Prop :=
  verifiedApplicableVersion ∧ (monthsBeforeAdoption ≤ 12)

/-- R-9.2, s. 67. Models the main first-paragraph contribution refund gates. -/
def ordinaryRefundBasicEligibility (verifiedApplicableVersion : Prop)
    (ceasedMembership priorPensionEntitlement priorDeferredEntitlement rejoined otherSpecifiedPlanMembership : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ceasedMembership ∧ ¬ priorPensionEntitlement ∧ ¬ priorDeferredEntitlement ∧ ¬ rejoined ∧ ¬ otherSpecifiedPlanMembership)

/-- R-9.2, s. 68. Models the ordinary minimum period after last cessation of participation. -/
def ordinaryRefundWaitingPeriod (verifiedApplicableVersion : Prop)
    (daysSinceLastCoveredParticipation : Nat) : Prop :=
  verifiedApplicableVersion ∧ (211 ≤ daysSinceLastCoveredParticipation)

/-- R-9.2, s. 68.1. Models filing in the prescribed form with the agency. -/
def fileRefundApplication (verifiedApplicableVersion : Prop)
    (filedWithRetraiteQuebec prescribedForm : Prop) : Prop :=
  verifiedApplicableVersion ∧ (filedWithRetraiteQuebec ∧ prescribedForm)

/-- R-9.2, s. 69. Models service added upon return without obtaining a refund. -/
def restoreServiceOnPreRefundReturn (verifiedApplicableVersion : Prop)
    (returnsUnderSection67 noRefund newServiceAdded : Prop) : Prop :=
  verifiedApplicableVersion ∧ (returnsUnderSection67 ∧ noRefund → newServiceAdded)

/-- R-9.2, s. 70. Models spouse and successor ranking for pre-entitlement death. -/
def refundPriorityBeforeEntitlement (verifiedApplicableVersion : Prop)
    (deathBeforeEntitlement hasSpouse paidToSpouse paidToSuccessors : Prop) : Prop :=
  verifiedApplicableVersion ∧ (deathBeforeEntitlement → ((hasSpouse → paidToSpouse) ∧ (¬ hasSpouse → paidToSuccessors)))

/-- R-9.2, s. 70.1. Models payee for death of a retiree without eligible survivors. -/
def refundToSuccessorsWithoutSurvivors (verifiedApplicableVersion : Prop)
    (deceasedRetiree noEligibleSpouseOrChild refundedToSuccessors : Prop) : Prop :=
  verifiedApplicableVersion ∧ (deceasedRetiree ∧ noEligibleSpouseOrChild → refundedToSuccessors)

/-- R-9.2, s. 70.2. Models the residual refund calculation at the last pension’s end. -/
def residualRefundAtLastPayment (verifiedApplicableVersion : Prop)
    (lastPensionEnded : Prop) (contributionsWithInterest amountPaid difference : Nat) : Prop :=
  verifiedApplicableVersion ∧ (lastPensionEnded ∧ amountPaid < contributionsWithInterest ∧ difference + amountPaid = contributionsWithInterest)

/-- R-9.2, s. 71. Models exclusion of excess post-1986 deductions. -/
def excludeExcessDeductionsAfter1986 (verifiedApplicableVersion : Prop)
    (deductedInExcess included : Prop) (year : Nat) : Prop :=
  verifiedApplicableVersion ∧ (deductedInExcess ∧ 1986 < year → ¬ included)

/-- R-9.2, s. 72. Models default schedule transition for refund interest. -/
def ordinaryRefundInterestScheduleTransition (verifiedApplicableVersion : Prop)
    (throughSpecifiedDateScheduleII followingDayScheduleIII : Prop) : Prop :=
  verifiedApplicableVersion ∧ (throughSpecifiedDateScheduleII ∧ followingDayScheduleIII)

/-- R-9.2, s. 73. Models interest exclusion for specified legacy service. -/
def legacyNonEquivalentServiceRefund (verifiedApplicableVersion : Prop)
    (specifiedLegacyService creditedActuariallyEquivalent : Prop) (interest : Nat) : Prop :=
  verifiedApplicableVersion ∧ (specifiedLegacyService ∧ ¬ creditedActuariallyEquivalent → interest = 0)

/-- R-9.2, s. 74. Models deduction of specified previous benefit payments. -/
def previousBenefitsReduceRefund (verifiedApplicableVersion : Prop)
    (coveredPaymentsDeducted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredPaymentsDeducted)

/-- R-9.2, s. 74.0.1. Models the default statutory definition of unqualified interest. -/
def defaultStatutoryInterest (verifiedApplicableVersion : Prop)
    (annuallyCompounded applicableScheduleIIRates : Prop) : Prop :=
  verifiedApplicableVersion ∧ (annuallyCompounded ∧ applicableScheduleIIRates)

/-- R-9.2, s. 74.0.2. Models common requirements for waiver or revocation. -/
def timelySpouseWaiverNotice (verifiedApplicableVersion : Prop)
    (allSpousalBenefits noticeReceivedByRetraiteQuebec : Prop) (receiptDay deathDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (allSpousalBenefits ∧ noticeReceivedByRetraiteQuebec ∧ receiptDay < deathDay)

/-- R-9.2, s. 74.1. Models the greater-of calculation under established eligibility. -/
def seriousIllnessRefundComparison (verifiedApplicableVersion : Prop)
    (verifiedRefundEligibility : Prop) (contributionsWithInterest actuarialValue payable : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedRefundEligibility ∧ payable = max contributionsWithInterest actuarialValue)

/-- R-9.2, s. 74.2. Models exclusion of pension credit acquisition payments. -/
def pensionCreditPurchaseExclusion (verifiedApplicableVersion : Prop)
    (paymentForPensionCredit includedInSeriousIllnessContributions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (paymentForPensionCredit → ¬ includedInSeriousIllnessContributions)

/-- R-9.2, s. 74.3. Models the preclusive effect of the serious-illness refund. -/
def seriousIllnessRefundDisplacesOtherBenefits (verifiedApplicableVersion : Prop)
    (amountRefunded anotherBenefitEntitlement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (amountRefunded → ¬ anotherBenefitEntitlement)

/-- R-9.2, s. 74.4. Models the effect of a timely spousal cancellation. -/
def cancelPendingRefundAfterDeath (verifiedApplicableVersion : Prop)
    (eligibleSpouse applicationBeforeAmountReceived deemedNeverApplied : Prop) : Prop :=
  verifiedApplicableVersion ∧ (eligibleSpouse ∧ applicationBeforeAmountReceived → deemedNeverApplied)

/-- R-9.2, s. 74.5. Models the core election conditions. -/
def resumeAfterSeriousIllness (verifiedApplicableVersion : Prop)
    (ceasedUnderSecondParagraph holdsCoveredEmploymentAtTwoYears noticeToRetraiteQuebec : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ceasedUnderSecondParagraph ∧ holdsCoveredEmploymentAtTwoYears ∧ noticeToRetraiteQuebec)

/-- R-9.2, s. 74.6. Models application and repayment for prior credit. -/
def recoverPreviouslyCreditedService (verifiedApplicableVersion : Prop)
    (priorCreditedService applied repaidWithRequiredInterest : Prop) : Prop :=
  verifiedApplicableVersion ∧ (priorCreditedService ∧ applied ∧ repaidWithRequiredInterest)

/-- R-9.2, s. 74.7. Models the principal buyback gates for the interrupted period. -/
def acquireInterruptionService (verifiedApplicableVersion : Prop)
    (ceasedUnderSecondParagraph otherwiseCoveredPeriod applied requiredContributionPaid : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ceasedUnderSecondParagraph ∧ otherwiseCoveredPeriod ∧ applied ∧ requiredContributionPaid)

/-- R-9.2, s. 74.8. Models imported sections 59.2–59.5 for the qualifying employee. -/
def pensionCreditCrossReference (verifiedApplicableVersion : Prop)
    (qualifiedEmployee acquiredCoveredServiceAndCredit useAdaptedR10Sections : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifiedEmployee ∧ acquiredCoveredServiceAndCredit → useAdaptedR10Sections)

/-- R-9.2, s. 75. Models age and employment categories for the payment regime. -/
def holdEmploymentAfter65 (verifiedApplicableVersion : Prop)
    (planEmploymentOrEligibleCrossPlanEmployment : Prop) (age : Nat) : Prop :=
  verifiedApplicableVersion ∧ (65 ≤ age ∧ planEmploymentOrEligibleCrossPlanEmployment)

/-- R-9.2, s. 76. Models deeming rule and plan employee exclusion. -/
def workingPensionerDeemedRetired (verifiedApplicableVersion : Prop)
    (coveredEmployment benefitsReceived retiredForPlan employeeForPlan : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredEmployment ∧ benefitsReceived → retiredForPlan ∧ ¬ employeeForPlan)

/-- R-9.2, s. 76.1. Models disapplication of the salary limit in the subdivision. -/
def employedPensionerSalaryLimitDisapplication (verifiedApplicableVersion : Prop)
    (inSubdivision appliesSection14point1 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (inSubdivision → ¬ appliesSection14point1)

/-- R-9.2, s. 77. Models annual benefit cap from the verified salary difference. -/
def workingPensionerBenefitCap (verifiedApplicableVersion : Prop)
    (annualSalary section84Salary benefits : Nat) : Prop :=
  verifiedApplicableVersion ∧ (benefits ≤ annualSalary - section84Salary)

/-- R-9.2, s. 78. Models plan-specific adjustment requirement. -/
def adjustWorkingPensionerBenefits (verifiedApplicableVersion : Prop)
    (adjustedAccordingToRelevantPlan : Prop) : Prop :=
  verifiedApplicableVersion ∧ (adjustedAccordingToRelevantPlan)

/-- R-9.2, s. 79. Models the ordinary prior-day salary branch. -/
def annualizePreviousSalary (verifiedApplicableVersion : Prop)
    (receivedBeforeRetirement annualizedUsingSection9 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receivedBeforeRetirement → annualizedUsingSection9)

/-- R-9.2, s. 80. Models matching pensionable salary methodology for simultaneous employment. -/
def concurrentSalaryMethod (verifiedApplicableVersion : Prop)
    (heldConcurrentPensionableJobs usePensionableSalaryCalculation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (heldConcurrentPensionableJobs → usePensionableSalaryCalculation)

/-- R-9.2, s. 81. Models annual adjustment of subsequent-year salary. -/
def salaryAdjustmentAfterRetirementYear (verifiedApplicableVersion : Prop)
    (afterRetirementYear annualAdjustmentAtStatutoryIntervals : Prop) : Prop :=
  verifiedApplicableVersion ∧ (afterRetirementYear → annualAdjustmentAtStatutoryIntervals)

/-- R-9.2, s. 82. Models the first payment tier. -/
def priorityOfOwnPlanBenefits (verifiedApplicableVersion : Prop)
    (ownPlanBenefitsPaidFirst : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ownPlanBenefitsPaidFirst)

/-- R-9.2, s. 83. Models application and accompanying employment certificate. -/
def workingPensionerApplication (verifiedApplicableVersion : Prop)
    (applicationSubmitted certificateAccompanies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (applicationSubmitted ∧ certificateAccompanies)

/-- R-9.2, s. 84. Models the timing of the request within the preceding thirty days. -/
def requireEmployerAnnualReport (verifiedApplicableVersion : Prop)
    (requestToEmployer : Prop) (daysBeforeAnniversary : Nat) : Prop :=
  verifiedApplicableVersion ∧ (requestToEmployer ∧ 0 < daysBeforeAnniversary ∧ daysBeforeAnniversary ≤ 30)

/-- R-9.2, s. 85. Models the notice threshold and deadline. -/
def materialSalaryChangeNotice (verifiedApplicableVersion : Prop)
    (oldEstimate absoluteDifference daysAfterChange : Nat) (notified : Prop) : Prop :=
  verifiedApplicableVersion ∧ (100 * absoluteDifference ≥ 10 * oldEstimate → notified ∧ daysAfterChange ≤ 30)

/-- R-9.2, s. 86. Models cross-reference on nil section 77 benefits. -/
def nilSection77Benefits (verifiedApplicableVersion : Prop)
    (computedBenefit : Nat) (apply106To109 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (computedBenefit = 0 → apply106To109)

/-- R-9.2, s. 87. Models underpayment timing after receipt of the section 84 report. -/
def workingPensionerUnderpaymentDeadline (verifiedApplicableVersion : Prop)
    (receivedReport underpaid paidBalance : Prop) (monthsSinceReport : Nat) : Prop :=
  verifiedApplicableVersion ∧ (receivedReport ∧ underpaid → paidBalance ∧ monthsSinceReport ≤ 2)

/-- R-9.2, s. 88. Models deadline by end of the year of attaining 69. -/
def workingPensionerAge69Deadline (verifiedApplicableVersion : Prop)
    (year69 paymentStartYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (paymentStartYear ≤ year69)

/-- R-9.2, s. 89. Models notification timing upon a verified listing. -/
def recallListingNotification (verifiedApplicableVersion : Prop)
    (listingDecision noticeSent : Prop) (daysSinceDecision : Nat) : Prop :=
  verifiedApplicableVersion ∧ (listingDecision → noticeSent ∧ daysSinceDecision ≤ 30)

/-- R-9.2, s. 90. Models exclusion from plan employee status. -/
def recallPensionerEmployeeStatus (verifiedApplicableVersion : Prop)
    (verifiedRecallOrSupernumeraryStatus planEmployee : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedRecallOrSupernumeraryStatus → ¬ planEmployee)

/-- R-9.2, s. 91. Models the ordinary full-year benefit ceiling without rounding. -/
def ordinaryRecallAnnualCap (verifiedApplicableVersion : Prop)
    (averageSalary remuneration benefits : Nat) : Prop :=
  verifiedApplicableVersion ∧ (100 * benefits ≤ 70 * averageSalary - 100 * remuneration)

/-- R-9.2, s. 92. Models notification before February in the concerned calendar year. -/
def annualAmountNoticeDeadline (verifiedApplicableVersion : Prop)
    (noticeSent : Prop) (monthOfNotice : Nat) : Prop :=
  verifiedApplicableVersion ∧ (noticeSent ∧ monthOfNotice = 1)

/-- R-9.2, s. 93. Models the March 1 inclusive deadline with verified calendar inputs. -/
def annualRemunerationReportDeadline (verifiedApplicableVersion : Prop)
    (submitted : Prop) (reportMonth reportDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (submitted ∧ (reportMonth < 3 ∨ (reportMonth = 3 ∧ reportDay ≤ 1)))

/-- R-9.2, s. 94. Models cross-reference on nil section 91 benefits. -/
def nilSection91Benefits (verifiedApplicableVersion : Prop)
    (computedBenefit : Nat) (apply106To109 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (computedBenefit = 0 → apply106To109)

/-- R-9.2, s. 95. Models the yearly computation basis for the death year. -/
def recallBenefitsDeathYearBasis (verifiedApplicableVersion : Prop)
    (pensionerDiedThisYear annualBasisApplied : Prop) : Prop :=
  verifiedApplicableVersion ∧ (pensionerDiedThisYear → annualBasisApplied)

/-- R-9.2, s. 96. Models the deduction deadline from receipt of the employer’s report. -/
def recallOverpaymentOffset (verifiedApplicableVersion : Prop)
    (overpayment reportReceived deducted : Prop) (monthsAfterReport : Nat) : Prop :=
  verifiedApplicableVersion ∧ (overpayment ∧ reportReceived → deducted ∧ monthsAfterReport ≤ 12)

/-- R-9.2, s. 97. Models start no later than the end of year of attaining 69. -/
def recallPensionerAge69Deadline (verifiedApplicableVersion : Prop)
    (year69 paymentStartYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (paymentStartYear ≤ year69)

/-- R-9.2, s. 98. Models the ceiling on qualifying added contributory days. -/
def creditedContributionDaysCap (verifiedApplicableVersion : Prop)
    (additionalDays : Nat) : Prop :=
  verifiedApplicableVersion ∧ (additionalDays ≤ 90)

/-- R-9.2, s. 98.1. Models year and employment gates for the specified uncredited time. -/
def annualServiceRecognitionGate (verifiedApplicableVersion : Prop)
    (atLeastOneDayCoveredEmployment : Prop) (calendarYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (atLeastOneDayCoveredEmployment ∧ 1988 ≤ calendarYear)

/-- R-9.2, s. 98.2. Models the factor and criteria regulation subject. -/
def reductionFactorRegulatoryScope (verifiedApplicableVersion : Prop)
    (definesFactor criterionForSection98point1 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (definesFactor ∧ criterionForSection98point1)

/-- R-9.2, s. 99. Models recognition for entitlement from qualifying plans. -/
def legacyEntitlementOnlyService (verifiedApplicableVersion : Prop)
    (recognizedOnlyForEntitlement underSpecifiedPlan addedForEntitlement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (recognizedOnlyForEntitlement ∧ underSpecifiedPlan → addedForEntitlement)

/-- R-9.2, s. 100. Models excess over 3% on the pre-2000 service component for nonnegative index inputs. -/
def pensionIndexationBefore2000 (verifiedApplicableVersion : Prop)
    (indexIncreaseBasisPoints increaseBasisPoints : Nat) : Prop :=
  verifiedApplicableVersion ∧ (increaseBasisPoints = indexIncreaseBasisPoints - 300)

/-- R-9.2, s. 101. Models the ordinary first-year adjustment reference period. -/
def firstAdjustmentProrated (verifiedApplicableVersion : Prop)
    (ordinaryPension paidOrPayableDaysUsedForProration : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ordinaryPension → paidOrPayableDaysUsedForProration)

/-- R-9.2, s. 102. Models the service threshold and comparison to the verified indexed floor. -/
def qualifyingSpouseIndexedFloor (verifiedApplicableVersion : Prop)
    (creditedYears spousePension indexedFloor : Nat) : Prop :=
  verifiedApplicableVersion ∧ (10 ≤ creditedYears → indexedFloor ≤ spousePension)

/-- R-9.2, s. 103. Models the threshold and main discretionary cash-payment gates. -/
def cashPaymentOfSmallPension (verifiedApplicableVersion : Prop)
    (beneficiaryApplied pensionPayable excludedBeneficiary : Prop) (annualDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (beneficiaryApplied ∧ pensionPayable ∧ ¬ excludedBeneficiary ∧ annualDollars ≤ 881)

/-- R-9.2, s. 104. Models the cessation month for pension under paragraph 44(5). -/
def disabilityGroundEndsPayment (verifiedApplicableVersion : Prop)
    (groundEndsMonth paymentStopsMonth : Nat) : Prop :=
  verifiedApplicableVersion ∧ (paymentStopsMonth = groundEndsMonth + 1)

/-- R-9.2, s. 106. Models coverage of a pensioner under this plan. -/
def pensionerCoveredByReturnRegime (verifiedApplicableVersion : Prop)
    (pensionerUnderThisPlan : Prop) : Prop :=
  verifiedApplicableVersion ∧ (pensionerUnderThisPlan)

/-- R-9.2, s. 107. Models preservation to age 65 under qualifying reemployment. -/
def preserveBenefitsUntil65OnReemployment (verifiedApplicableVersion : Prop)
    (qualifyingReemployment beforeAge65 continuesSection82Benefits : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingReemployment ∧ beforeAge65 → continuesSection82Benefits)

/-- R-9.2, s. 108. Models saving of pre-2005 section text for the specified person. -/
def legacyReturnToEmploymentRules (verifiedApplicableVersion : Prop)
    (verifiedSection106Paragraph3Person former116117And118Paragraph1Applied : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedSection106Paragraph3Person → former116117And118Paragraph1Applied)

/-- R-9.2, s. 109. Models adjustment or indexation of accrued amounts whose payment ceased. -/
def indexPreviouslyStoppedBenefits (verifiedApplicableVersion : Prop)
    (qualifyingCessation entitledToAccruedBenefits adjustedUnderRelevantPlan : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingCessation ∧ entitledToAccruedBenefits → adjustedUnderRelevantPlan)

end QuebecLaw.CorrectionalPeaceOfficersPension.Provisions111To220
