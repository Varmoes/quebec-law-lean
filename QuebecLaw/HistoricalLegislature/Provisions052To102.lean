import Std

namespace QuebecLaw.HistoricalLegislature.Provisions052To102

/-- Historical applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  beforeReplacementOrVerifiedSaving : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.beforeReplacementOrVerifiedSaving

/-- Section 85. Ordinary subdivision 5 meaning of indemnity excludes entertainment expenses. -/
def ordinaryPensionIndemnity (a : Applicability) (ordinaryContext parliamentarySessionIndemnity entertainmentExpense : Prop) : Prop :=
  a.verified ∧ (ordinaryContext ∧ parliamentarySessionIndemnity ∧ ¬ entertainmentExpense)

/-- Section 86. Contributory plan covers Members unless opted out by notice after swearing. -/
def participatesInContributoryPlan (a : Applicability) (member notifiedMinisterOfOptOutAfterSwearing : Prop) : Prop :=
  a.verified ∧ (member ∧ ¬ notifiedMinisterOfOptOutAfterSwearing)

/-- Section 87. Ordinary 8% deduction with additional 2% after notice for survivor coverage, expressed before rounding. -/
def monthlyPensionDeduction (a : Applicability) (indemnity deduction : Nat) (participant survivorCoverageNotice : Prop) : Prop :=
  a.verified ∧ (participant ∧ ((survivorCoverageNotice → 100 * deduction = 10 * indemnity) ∧ (¬ survivorCoverageNotice → 100 * deduction = 8 * indemnity)))

/-- Section 88. Unseizability, payment into Consolidated Revenue Fund and separate contributor credit. -/
def protectionAndAccounting (a : Applicability) (contribution unseizable paidIntoConsolidatedRevenueFund separateCredit : Prop) : Prop :=
  a.verified ∧ (contribution → unseizable ∧ paidIntoConsolidatedRevenueFund ∧ separateCredit)

/-- Section 89. Service and legislature gates with all tabulated rates from 60 to 96 months before section 90 cap. Rate is credited months divided by 128. -/
def ordinaryPensionTable (a : Applicability) (months legislatures contributions annualPensionBeforeCap : Nat) (ceased : Prop) : Prop :=
  a.verified ∧ (ceased ∧ 60 ≤ months ∧ months ≤ 96 ∧ 2 ≤ legislatures ∧ 128 * annualPensionBeforeCap = months * contributions)

/-- Section 90. Annual pension capped at verified reference indemnity. -/
def statutoryPensionCap (a : Applicability) (annualPension certifiedReferenceIndemnity : Nat) : Prop :=
  a.verified ∧ (annualPension ≤ certifiedReferenceIndemnity)

/-- Section 91. Dissolution alone does not end membership before election day; reelection preserves continuity. -/
def continuityAfterDissolution (a : Applicability) (dissolved electionDayReached reelected : Prop) : Prop :=
  a.verified ∧ (dissolved ∧ (¬ electionDayReached ∨ reelected))

/-- Section 92. Withdrawal of ordinary and additional contributions upon cessation before pension entitlement. -/
def ordinaryWithdrawal (a : Applicability) (ceased entitledToSection89Pension : Prop) : Prop :=
  a.verified ∧ (ceased ∧ ¬ entitledToSection89Pension)

/-- Section 93. Repayment of contributions only following vacancy of seat for covered offence. -/
def offenceSeatVacancyRepayment (a : Applicability) (seatVacatedForCoveredOffence : Prop) : Prop :=
  a.verified ∧ (seatVacatedForCoveredOffence)

/-- Section 94. Redemption on reelection with prescribed notice, payment and legal interest following withdrawal. -/
def reelectedMemberRedemption (a : Applicability) (monthsAfterElection contributionDue paidContributions : Nat) (reelected prescribedNotice previouslyWithdrew paidStatutoryInterest : Prop) : Prop :=
  a.verified ∧ (reelected ∧ prescribedNotice ∧ monthsAfterElection ≤ 12 ∧ paidContributions = contributionDue ∧ (previouslyWithdrew → paidStatutoryInterest))

/-- Section 95. Annual top-up caps of 2% plus optional 0.5% for qualifying pre-1970 service. -/
def pre1970AdditionalContribution (a : Applicability) (year priorIndemnity extraOrdinary extraSurvivor : Nat) (servedInYear section87SurvivorRoute : Prop) : Prop :=
  a.verified ∧ (year < 1970 ∧ servedInYear ∧ 100 * extraOrdinary ≤ 2 * priorIndemnity ∧ 200 * extraSurvivor ≤ priorIndemnity ∧ (0 < extraSurvivor → section87SurvivorRoute))

/-- Section 96. Payment suspension while beneficiary holds office again before age 71. -/
def pensionSuspendedOnReturn (a : Applicability) (age : Nat) (againHoldsOffice : Prop) : Prop :=
  a.verified ∧ (againHoldsOffice ∧ age < 71)

/-- Section 97. Use paid contributions where remainder neither paid within sixty days nor under compliant instalments. -/
def usePaidContributionsOnly (a : Applicability) (pensionPayable unpaidAmount timelyRemainderPayment compliantInstalments : Prop) : Prop :=
  a.verified ∧ (pensionPayable ∧ unpaidAmount ∧ ¬ timelyRemainderPayment ∧ ¬ compliantInstalments)

/-- Section 98. Lifetime 50% survivor pension after death of qualifying former member, subject to contribution and pension-entitlement conditions. -/
def pensionOfSurvivorAfterCessation (a : Applicability) (formerMemberPension annualSurvivorPension : Nat) (additionalPaid section97Satisfied eligibleNonDivorcedSurvivor deceasedFormerMemberPensionEligible : Prop) : Prop :=
  a.verified ∧ (additionalPaid ∧ section97Satisfied ∧ eligibleNonDivorcedSurvivor ∧ deceasedFormerMemberPensionEligible ∧ 2 * annualSurvivorPension = formerMemberPension)

/-- Section 99. January 1969 increase for earlier pensions reproduces the rate table. -/
def historicalIncrease1969 (a : Applicability) (accrualYear increasePercent : Nat) : Prop :=
  a.verified ∧ (((accrualYear < 1962 ∧ increasePercent = 16) ∨ (1962 ≤ accrualYear ∧ accrualYear < 1969 ∧ increasePercent = 2 * (1969 - accrualYear))))

/-- Section 100. Monthly pension adjusted by ratio of applicable current to previous pension index from 1969. -/
def annualPensionIndexation (a : Applicability) (year baseMonthAmount adjustedMonthAmount previousIndex followingIndex : Nat) (followingAccrualYear verifiedSection119Method : Prop) : Prop :=
  a.verified ∧ (1969 ≤ year ∧ followingAccrualYear ∧ verifiedSection119Method ∧ 0 < previousIndex ∧ adjustedMonthAmount * previousIndex = baseMonthAmount * followingIndex)

end QuebecLaw.HistoricalLegislature.Provisions052To102
