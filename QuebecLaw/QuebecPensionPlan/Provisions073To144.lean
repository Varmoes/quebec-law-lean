import Std

namespace QuebecLaw.QuebecPensionPlan.Provisions073To144

/-- Applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  verifiedTemporalAndPlanScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.verifiedTemporalAndPlanScope

/-- Section 44. Both annual maximum contributory earnings formulas, using verified exemption without section 43 fourth paragraph. -/
def maximumContributoryEarnings (a : Applicability) (maximumPensionable exemption additionalMaximum baseAndFirstMaximum secondMaximum : Nat) : Prop :=
  a.verified ∧ (exemption ≤ maximumPensionable ∧ maximumPensionable ≤ additionalMaximum ∧ baseAndFirstMaximum = maximumPensionable - exemption ∧ secondMaximum = additionalMaximum - maximumPensionable)

/-- Section 44.1. Base contribution rate table through 2011 in basis points. -/
def historicalBaseRate (a : Applicability) (year basisPoints : Nat) : Prop :=
  a.verified ∧ ((1966 ≤ year ∧ year ≤ 1986 ∧ basisPoints = 360) ∨ (1987 ≤ year ∧ year ≤ 1996 ∧ basisPoints = 380 + 20 * (year - 1987)) ∨ (year = 1997 ∧ basisPoints = 600) ∨ (year = 1998 ∧ basisPoints = 640) ∨ (1999 ≤ year ∧ year ≤ 2002 ∧ basisPoints = 700 + 80 * (year - 1999)) ∨ (2003 ≤ year ∧ year ≤ 2011 ∧ basisPoints = 990))

/-- Section 44.2. First additional contribution rate schedule through 2041 in basis points. -/
def firstAdditionalRate (a : Applicability) (year basisPoints : Nat) : Prop :=
  a.verified ∧ ((year = 2019 ∧ basisPoints = 30) ∨ (year = 2020 ∧ basisPoints = 60) ∨ (year = 2021 ∧ basisPoints = 100) ∨ (year = 2022 ∧ basisPoints = 150) ∨ (2023 ≤ year ∧ year ≤ 2041 ∧ basisPoints = 200))

/-- Section 44.3. 8% second additional rate for 2024–2041. -/
def secondAdditionalRate (a : Applicability) (year basisPoints : Nat) : Prop :=
  a.verified ∧ (2024 ≤ year ∧ year ≤ 2041 ∧ basisPoints = 800)

/-- Section 45. Includes qualifying employment income computed under provincial taxation rules. -/
def pensionableEmploymentIncome (a : Applicability) (fromPensionableEmployment computedUnderTaxationAct : Prop) : Prop :=
  a.verified ∧ (fromPensionableEmployment ∧ computedUnderTaxationAct)

/-- Section 46. Apply other province’s similar plan salary method. -/
def similarPlanSalary (a : Applicability) (pensionableEmploymentUnderSimilarPlan computedUnderSimilarPlan : Prop) : Prop :=
  a.verified ∧ (pensionableEmploymentUnderSimilarPlan → computedUnderSimilarPlan)

/-- Section 47. Eligible direct business or active partnership income. -/
def directOrActivePartnershipBusinessIncome (a : Applicability) (directBusiness activeBusinessPartner includedInSelfEmploymentEarnings : Prop) : Prop :=
  a.verified ∧ ((directBusiness ∨ activeBusinessPartner) → includedInSelfEmploymentEarnings)

/-- Section 47.0.1. Qualifying resource payment under section 47 expense cross-reference. -/
def resourceExpenseCrossReference (a : Applicability) (paidByFamilyOrIntermediateResource satisfiesStatutoryServiceCondition : Prop) : Prop :=
  a.verified ∧ (paidByFamilyOrIntermediateResource ∧ satisfiesStatutoryServiceCondition)

/-- Section 47.1. Apply required statutory reduction to covered worker's self-employed earnings. -/
def statutorySelfEmploymentReduction (a : Applicability) (preReduction requiredReduction result : Nat)  (withinIndianActClass : Prop) : Prop :=
  a.verified ∧ (requiredReduction ≤ preReduction ∧ withinIndianActClass ∧ result = preReduction - requiredReduction)

/-- Section 48. Ordinary pensionable self-employment earnings after exclusions. -/
def ordinaryPensionableSelfEmployment (a : Applicability) (selfEmployment excludedIncome pensionable : Nat)  (exceptionUnder4801 : Prop) : Prop :=
  a.verified ∧ (¬ exceptionUnder4801 ∧ excludedIncome ≤ selfEmployment ∧ pensionable = selfEmployment - excludedIncome)

/-- Section 48.0.1. Earnings are nil in eligible later year under continuing self-employment election. -/
def electedSelfEmploymentZero (a : Applicability) (earnings : Nat)  (firstParagraph491Election subsequentYear electionStillApplies : Prop) : Prop :=
  a.verified ∧ (firstParagraph491Election ∧ subsequentYear ∧ electionStillApplies → earnings = 0)

/-- Section 48.1. Ordinary resource earnings after exclusions. -/
def ordinaryPensionableResourceEarnings (a : Applicability) (resourceEarnings excludedIncome pensionable : Nat)  (exceptionUnder482 : Prop) : Prop :=
  a.verified ∧ (¬ exceptionUnder482 ∧ excludedIncome ≤ resourceEarnings ∧ pensionable = resourceEarnings - excludedIncome)

/-- Section 48.2. Resource earnings are nil in eligible later year under continuing election. -/
def electedResourceEarningsZero (a : Applicability) (earnings : Nat)  (secondParagraph491Election subsequentYear electionStillApplies : Prop) : Prop :=
  a.verified ∧ (secondParagraph491Election ∧ subsequentYear ∧ electionStillApplies → earnings = 0)

/-- Section 49. Last-day residency triggers other province’s plan computation. -/
def otherProvinceSelfEmploymentMethod (a : Applicability) (lastDayResidentInSimilarPlanProvince computedUnderSimilarPlan : Prop) : Prop :=
  a.verified ∧ (lastDayResidentInSimilarPlanProvince → computedUnderSimilarPlan)

/-- Section 49.1. Initial election eligibility based on age 65, payable pension, eligible year and no duplicate election. -/
def selfEmploymentElectionEligibility (a : Applicability) (ageAttained : Nat)  (retirementPensionPayable excludedYear sameElectionAlreadyMade : Prop) : Prop :=
  a.verified ∧ (65 ≤ ageAttained ∧ retirementPensionPayable ∧ ¬ excludedYear ∧ ¬ sameElectionAlreadyMade)

/-- Section 49.2. An election may be revoked in a subsequent year under prescribed procedure. -/
def laterSelfEmploymentElectionRevocation (a : Applicability) (previousValidElection subsequentYear prescribedRevocation : Prop) : Prop :=
  a.verified ∧ (previousValidElection ∧ subsequentYear ∧ prescribedRevocation)

/-- Section 50. Employee base contribution at one-half full rate, using verified earnings base before rounding. -/
def baseEmployeeContributionOnVerifiedBase (a : Applicability) (contribution baseRateBps contributionBase : Nat) : Prop :=
  a.verified ∧ (20000 * contribution = baseRateBps * contributionBase)

/-- Section 50.0.2. Employer-specific employee election to exclude payments from pensionable earnings. -/
def employeeStopContributionElection (a : Applicability) (performsPensionableEmployment coveredEmployer eligibilityVerified : Prop) : Prop :=
  a.verified ∧ (performsPensionableEmployment ∧ coveredEmployer ∧ eligibilityVerified)

/-- Section 50.0.3. Employee revokes election for particular employer in later year. -/
def employeeElectionRevocation (a : Applicability) (performedCoveredEmployment priorEmployerElection subsequentYear : Prop) : Prop :=
  a.verified ∧ (performedCoveredEmployment ∧ priorEmployerElection ∧ subsequentYear)

/-- Section 50.1. Special treatment of qualifying supplementary amounts, excluding named taxation payments. -/
def employmentSupplementAttribution (a : Applicability) (paidByAnotherPerson excludedTaxationAmount qualifiesAsSupplement : Prop) : Prop :=
  a.verified ∧ (paidByAnotherPerson ∧ ¬ excludedTaxationAmount ∧ qualifiesAsSupplement)

/-- Section 51. Post-2012 withholding overpayment when verified combined deductions exceed required amount. -/
def deductionOverpayment (a : Applicability) (deductions lawfulRequired overpayment : Nat)  (after2012 : Prop) : Prop :=
  a.verified ∧ (after2012 ∧ lawfulRequired < deductions ∧ overpayment = deductions - lawfulRequired)

/-- Section 51.0.1. Similar-plan proportional exemption or earnings maximum using verified statutory fraction. -/
def similarPlanProportionalShare (a : Applicability) (fullAmount numerator denominator proportionateAmount : Nat) : Prop :=
  a.verified ∧ (0 < denominator ∧ numerator ≤ denominator ∧ proportionateAmount * denominator = fullAmount * numerator)

/-- Section 51.0.2. Special withholding route for employee resident outside Québec at year-end. -/
def outsideQuebecOverpaymentRoute (a : Applicability) (after2012 deductionsUnderEitherPlan residentOutsideQuebecAtYearEnd : Prop) : Prop :=
  a.verified ∧ (after2012 ∧ deductionsUnderEitherPlan ∧ residentOutsideQuebecAtYearEnd)

/-- Section 52. Employer matches required employee contribution under section 50. -/
def employerMatchingContribution (a : Applicability) (employerContribution employeeRequiredUnder50 : Nat) : Prop :=
  a.verified ∧ (employerContribution = employeeRequiredUnder50)

/-- Section 53. Multiply rate by lesser of verified statutory bases, before rounding. -/
def ordinarySelfEmployedContribution (a : Applicability) (rateBps branchA branchB amount : Nat) : Prop :=
  a.verified ∧ (10000 * amount = rateBps * min branchA branchB)

/-- Section 53.1. First additional contribution using section 53 adjusted bases from 2019. -/
def selfEmployedFirstAdditionalContribution (a : Applicability) (year rateBps branchA branchB amount : Nat) : Prop :=
  a.verified ∧ (2019 ≤ year ∧ 10000 * amount = rateBps * min branchA branchB)

/-- Section 53.2. Second additional contribution as rate times least of verified three bases from 2024. -/
def selfEmployedSecondAdditionalContribution (a : Applicability) (year rateBps branchA branchB branchC amount : Nat) : Prop :=
  a.verified ∧ (2024 ≤ year ∧ 10000 * amount = rateBps * min branchA (min branchB branchC))

/-- Section 54. Base contribution exemption below historical minimum during 1966–1973. -/
def historicalSmallEarningsExemption (a : Applicability) (year coveredEarnings statutoryMinimum : Nat) : Prop :=
  a.verified ∧ (1966 ≤ year ∧ year ≤ 1973 ∧ coveredEarnings < statutoryMinimum)

/-- Section 55. Written base contribution election by June 15 of second following year. -/
def electedBaseContributionDeadline (a : Applicability) (writtenElection receivedByJune15SecondFollowingYear meetsConditions : Prop) : Prop :=
  a.verified ∧ (writtenElection ∧ receivedByJune15SecondFollowingYear ∧ meetsConditions)

/-- Section 55.1. Section 55 election triggers first additional contribution from 2019. -/
def electiveFirstAdditionalGate (a : Applicability) (year : Nat)  (electedUnder55 : Prop) : Prop :=
  a.verified ∧ (2019 ≤ year ∧ electedUnder55)

/-- Section 55.2. Section 55 election triggers second additional contribution from 2024. -/
def electiveSecondAdditionalGate (a : Applicability) (year : Nat)  (electedUnder55 : Prop) : Prop :=
  a.verified ∧ (2024 ≤ year ∧ electedUnder55)

/-- Section 56. Recover base-contribution salary at one-half rate from verified adjusted contribution. -/
def reverseBaseContribution (a : Applicability) (rateBps netContribution salaryBase : Nat) : Prop :=
  a.verified ∧ (0 < rateBps ∧ salaryBase * rateBps = 20000 * netContribution)

/-- Section 56.1. Other-plan contributed base salary is the least of verified statutory amounts. -/
def similarPlanBaseSalary (a : Applicability) (branchA branchB branchC salaryBase : Nat) : Prop :=
  a.verified ∧ (salaryBase = min branchA (min branchB branchC))

/-- Section 56.2. Recover first additional salary basis at one-half rate. -/
def reverseFirstAdditionalContribution (a : Applicability) (rateBps netContribution salaryBase : Nat) : Prop :=
  a.verified ∧ (0 < rateBps ∧ salaryBase * rateBps = 20000 * netContribution)

/-- Section 56.3. Other-plan first additional salary is lesser of verified statutory amounts. -/
def similarPlanFirstAdditionalSalary (a : Applicability) (branchA branchB salaryBase : Nat) : Prop :=
  a.verified ∧ (salaryBase = min branchA branchB)

/-- Section 56.4. Recover second additional salary basis at one-half rate. -/
def reverseSecondAdditionalContribution (a : Applicability) (rateBps netContribution salaryBase : Nat) : Prop :=
  a.verified ∧ (0 < rateBps ∧ salaryBase * rateBps = 20000 * netContribution)

/-- Section 56.5. Other-plan second additional salary is lesser of verified statutory amounts. -/
def similarPlanSecondAdditionalSalary (a : Applicability) (branchA branchB salaryBase : Nat) : Prop :=
  a.verified ∧ (salaryBase = min branchA branchB)

/-- Section 57. Employer-paid amount not actually deducted is deemed deducted for specified computations. -/
def employerPaidContributionScope (a : Applicability) (paidByEmployer onAccountOfEmployee coveredContributionUnderEitherPlan failedToDeduct : Prop) : Prop :=
  a.verified ∧ (paidByEmployer ∧ onAccountOfEmployee ∧ coveredContributionUnderEitherPlan ∧ failedToDeduct)

/-- Section 58. Special treatment of employer-reported contributed salary. -/
def reportedContributedSalary (a : Applicability) (filedEmployerReturn reportsSalaryOnWhichContributionMade : Prop) : Prop :=
  a.verified ∧ (filedEmployerReturn ∧ reportsSalaryOnWhichContributionMade)

/-- Section 59. Deduct prescribed contribution from remuneration for pensionable employment. -/
def requiredPayrollDeduction (a : Applicability) (paidPensionableRemuneration prescribedAmountDeducted : Prop) : Prop :=
  a.verified ∧ (paidPensionableRemuneration → prescribedAmountDeducted)

/-- Section 59.1. Deduction permissible in regulated establishment case without reducing specified federal income tax and employment insurance withholding. -/
def regulatedEstablishmentDeduction (a : Applicability) (regulatedEstablishment performsEmploymentDuties doesNotReduceFederalWithholdings : Prop) : Prop :=
  a.verified ∧ (regulatedEstablishment ∧ performsEmploymentDuties ∧ doesNotReduceFederalWithholdings)

/-- Section 59.2. Special deemed non-deduction route for covered excess remuneration. -/
def excessPaymentDeductionCorrection (a : Applicability) (after2015 qualifyingExcessPayment qualifyingRepayment statutoryConditionsVerified : Prop) : Prop :=
  a.verified ∧ (after2015 ∧ qualifyingExcessPayment ∧ qualifyingRepayment ∧ statutoryConditionsVerified)

/-- Section 60. Employer liable to Minister for prescribed missed deduction. -/
def missedDeductionLiability (a : Applicability) (failedRequiredDeduction employerPaysMinister : Prop) : Prop :=
  a.verified ∧ (failedRequiredDeduction → employerPaysMinister)

/-- Section 61. Deducted amount deemed paid to employee on deduction date. -/
def deductionDeemedPaid (a : Applicability) (deductionDate deemedPaymentDate : Nat)  (under59Or60 : Prop) : Prop :=
  a.verified ∧ (under59Or60 ∧ deemedPaymentDate = deductionDate)

/-- Section 62. No action for statutorily authorized deduction from amount owed. -/
def authorizedDeductionActionBar (a : Applicability) (deductedFromAmountOwed statutoryAuthority : Prop) : Prop :=
  a.verified ∧ (deductedFromAmountOwed ∧ statutoryAuthority)

/-- Section 63. Remit prescribed amounts in manner and periods set under Taxation Act section 1015. -/
def employerRemittanceTiming (a : Applicability) (employer requiredAmountRemitted compliedWithTaxation1015 : Prop) : Prop :=
  a.verified ∧ (employer → requiredAmountRemitted ∧ compliedWithTaxation1015)

/-- Section 64. Special route following Minister’s written advice that withholding is not required. -/
def writtenNoWithholdingDetermination (a : Applicability) (ministerWrittenNoDeduction outside65_69_70 : Prop) : Prop :=
  a.verified ∧ (ministerWrittenNoDeduction ∧ outside65_69_70)

/-- Section 65. Employee or employer may seek Minister’s contribution determination by April 30 of next year. -/
def determinationApplication (a : Applicability) (coveredApplicant contributionIssue byApril30FollowingYear prescribedForm registeredMail : Prop) : Prop :=
  a.verified ∧ (coveredApplicant ∧ contributionIssue ∧ byApril30FollowingYear ∧ prescribedForm ∧ registeredMail)

/-- Section 65.1. Companion parental insurance application precludes section 65 application. -/
def parentalInsuranceApplicationBar (a : Applicability) (sameYear parentalInsurance44Application listedEmployerOrEmployee : Prop) : Prop :=
  a.verified ∧ (sameYear ∧ parentalInsurance44Application ∧ listedEmployerOrEmployee)

/-- Section 66. Employer assessment within four years or under statutory exception. -/
def employerAssessmentAuthority (a : Applicability) (yearsAfterDue : Nat)  (employerAmount noReturn misrepresentationOrFraud prescribedWaiver : Prop) : Prop :=
  a.verified ∧ (employerAmount ∧ (yearsAfterDue ≤ 4 ∨ noReturn ∨ misrepresentationOrFraud ∨ prescribedWaiver))

/-- Section 67. Assessment remains binding despite error until varied or vacated. -/
def assessmentBinding (a : Applicability) (assessmentMade varied vacated : Prop) : Prop :=
  a.verified ∧ (assessmentMade ∧ ¬ varied ∧ ¬ vacated)

/-- Section 68. Notice of objection within ninety days after sending assessment notice. -/
def filingObjection (a : Applicability) (daysAfterSending : Nat)  (noticeFiledWithMinister : Prop) : Prop :=
  a.verified ∧ (daysAfterSending ≤ 90 ∧ noticeFiledWithMinister)

/-- Section 69. Give affected employee opportunity to supply information before deciding employer objection. -/
def employeeOpportunityOnEmployerObjection (a : Applicability) (employerObjects affectedEmployee opportunityToRespond beforeDecision : Prop) : Prop :=
  a.verified ∧ (employerObjects ∧ affectedEmployee → opportunityToRespond ∧ beforeDecision)

/-- Section 70. Minister decides law or fact, subject to review. -/
def ministerDecisionAuthority (a : Applicability) (questionOfFactOrLaw decidedByMinister subjectToReview : Prop) : Prop :=
  a.verified ∧ (questionOfFactOrLaw ∧ decidedByMinister ∧ subjectToReview)

/-- Section 71. On April 30 deductions or payment are deemed proper absent determination application. -/
def deemedConformingContribution (a : Applicability) (april30FollowingYear deductedOrPaid section65Application : Prop) : Prop :=
  a.verified ∧ (april30FollowingYear ∧ deductedOrPaid ∧ ¬ section65Application)

/-- Section 72. Prioritize payroll contributions for covered remittances. -/
def remitContributionPriority (a : Applicability) (coveredPayment contributionsOutstanding imputedFirstToContributions : Prop) : Prop :=
  a.verified ∧ (coveredPayment ∧ contributionsOutstanding → imputedFirstToContributions)

/-- Section 73. Contribution title is a fiscal law under Tax Administration Act. -/
def fiscalLawClassification (a : Applicability) (underCurrentTitle : Prop) : Prop :=
  a.verified ∧ (underCurrentTitle)

/-- Section 74. Self-employment or resource contribution deemed zero after four years absent timely return or determination. -/
def presumedZeroWithoutReturn (a : Applicability) (noReturnAtFourYearExpiry ministerDeterminedBeforeExpiry : Prop) : Prop :=
  a.verified ∧ (noReturnAtFourYearExpiry ∧ ¬ ministerDeterminedBeforeExpiry)

/-- Section 75. Tax instalment exemption extends to contribution instalments. -/
def instalmentExemption (a : Applicability) (notRequiredToPayTaxInstalments : Prop) : Prop :=
  a.verified ∧ (notRequiredToPayTaxInstalments)

/-- Section 76. Imported tax and tax administration provisions apply subject to Act or regulation. -/
def taxProcedureImported (a : Applicability) (listedTaxProcedure noContraryActOrRegulation : Prop) : Prop :=
  a.verified ∧ (listedTaxProcedure ∧ noContraryActOrRegulation)

/-- Section 77. Apply covered payments first to outstanding contributions. -/
def selfEmployedImputationRule (a : Applicability) (coveredPayment outstandingContribution imputedFirstToContributions : Prop) : Prop :=
  a.verified ∧ (coveredPayment ∧ outstandingContribution ∧ imputedFirstToContributions)

/-- Section 78. Minister must refund overpayment on timely written claim or qualifying decision. -/
def mandatoryRefundRoute (a : Applicability) (excessPaid writtenClaimWithinFourYears followsCoveredDecision : Prop) : Prop :=
  a.verified ∧ (excessPaid ∧ (writtenClaimWithinFourYears ∨ followsCoveredDecision))

/-- Section 78.0.1. Exclude covered employer amounts from section 78 overpayment. -/
def excludeEmployerOverpaymentAmount (a : Applicability) (paidUnder52 protectedByStatutoryException : Prop) : Prop :=
  a.verified ∧ (paidUnder52 ∧ protectedByStatutoryException)

/-- Section 78.2. Discretionary refund to employer following deemed non-deduction and four-year application. -/
def refundDeemedUndeductedAmount (a : Applicability) (paidToMinister deemedNotDeducted timelyEmployerApplication : Prop) : Prop :=
  a.verified ∧ (paidToMinister ∧ deemedNotDeducted ∧ timelyEmployerApplication)

/-- Section 79. Combined overpayment refund under interplan agreement. -/
def similarPlanOverpaymentRefund (a : Applicability) (agreementWithOtherAuthority employeeOverpayment underCoveredPlan : Prop) : Prop :=
  a.verified ∧ (agreementWithOtherAuthority ∧ employeeOverpayment ∧ underCoveredPlan)

/-- Section 80. Interest on refunds or liability credits at prescribed fiscal rate and period. -/
def refundInterest (a : Applicability) (amountRefundedOrApplied interestAtSection28Rate prescribedPeriod : Prop) : Prop :=
  a.verified ∧ (amountRefundedOrApplied → interestAtSection28Rate ∧ prescribedPeriod)

/-- Section 81. Government may regulate matters prescribed under contribution title or Title V Division I. -/
def governmentRegulatoryAuthority (a : Applicability) (governmentRegulation matterAuthorizedByTitleOrTitleVDivisionI : Prop) : Prop :=
  a.verified ∧ (governmentRegulation ∧ matterAuthorizedByTitleOrTitleVDivisionI)

end QuebecLaw.QuebecPensionPlan.Provisions073To144
