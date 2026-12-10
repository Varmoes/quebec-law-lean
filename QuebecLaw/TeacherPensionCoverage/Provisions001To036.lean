import Std.Internal.Rat

namespace QuebecLaw.TeacherPensionCoverage.Provisions001To036

open Std.Internal

/-- The caller verifies the edition and any governing transitional rules for the facts. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

private def salaryBasis (salary : Rat) : Rat := if salary < 14000 then 14000 else salary

/-- P-32.1, s. 1. Ordinary ten-month teaching-year requirement. -/
def ordinaryYearOfTeaching (law : Applicability)
    (months : Nat)
    (withinJulyToJune taught : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (10 ≤ months ∧ withinJulyToJune ∧ taught)

/-- P-32.1, s. 2. Models the section 2(a) gateway. -/
def currentPublicPlanContributor (law : Applicability)
    (contributesToR10 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (contributesToR10)

/-- P-32.1, s. 3. Election to R-10 by sending notice. -/
def electionViaNotice (law : Applicability)
    (contributesToOtherPensionPlan noticeElectsR10 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (contributesToOtherPensionPlan ∧ noticeElectsR10)

/-- P-32.1, s. 4. June 30 1979 deadline for an eligible employee’s repayment notice. -/
def reimbursementNoticeCutoff (law : Applicability)
    (employeeUnder2e intentToRepay : Prop)
    (noticeDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (employeeUnder2e ∧ intentToRepay ∧ noticeDate ≤ 19790630)

/-- P-32.1, s. 5. Gateway for reimbursed employees with fewer than two assessed years. -/
def shortServiceRefundGateway (law : Applicability)
    (reimbursed joinedR10 : Prop)
    (assessedYears : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (reimbursed ∧ joinedR10 ∧ assessedYears < 2)

/-- P-32.1, s. 6. Compliance with section 3 or 4 brings in the statutory credit rule. -/
def priorServiceAndSalaryGateway (law : Applicability)
    (compliedWith3 compliedWith4 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (compliedWith3 ∨ compliedWith4)

/-- P-32.1, s. 7. Required credits up to the shortfall from 15 years and capped by prior teaching. -/
def section6PurchaseYears (law : Applicability)
    (credited eligiblePastTeaching purchased : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (purchased = min eligiblePastTeaching (15 - credited))

/-- P-32.1, s. 8. Applies the same purchase cap to the listed categories. -/
def ordinaryPurchaseYears (law : Applicability)
    (employeeUnder2a2cOr2d : Prop)
    (credited eligiblePastTeaching purchased : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (employeeUnder2a2cOr2d ∧ purchased = min eligiblePastTeaching (15 - credited))

/-- P-32.1, s. 9. One percent per eligible year using June 30 1977 basis and statutory floor. -/
def contributingTeacherCredit (law : Applicability)
    (compliedWithPurchaseRequirement : Prop)
    (salaryJune1977 uncountedYears credit : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (compliedWithPurchaseRequirement ∧ credit = salaryBasis salaryJune1977 * uncountedYears / 100)

/-- P-32.1, s. 10. One percent per uncounted teaching year for eligible pensioners or deferred annuitants. -/
def pensionerOrDeferredAnnuityCredit (law : Applicability)
    (coveredPensionOrDeferredAnnuity compliedWith8 : Prop)
    (classifiedSalary uncountedYears credit : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredPensionOrDeferredAnnuity ∧ compliedWith8 ∧ credit = salaryBasis classifiedSalary * uncountedYears / 100)

/-- P-32.1, s. 11. One percent per uncounted teaching year for eligible reimbursed contributors. -/
def reimbursedContributorCredit (law : Applicability)
    (employeeUnder2e compliedWith7 : Prop)
    (classifiedSalary uncountedYears credit : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (employeeUnder2e ∧ compliedWith7 ∧ credit = salaryBasis classifiedSalary * uncountedYears / 100)

/-- P-32.1, s. 12. One percent of $14,000 per eligible year neither counted nor transferred. -/
def untransferredTeachingCredit (law : Applicability)
    (employeeUnder2f : Prop)
    (uncountedUntransferredYears credit : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (employeeUnder2f ∧ credit = 140 * uncountedUntransferredYears)

/-- P-32.1, s. 13. One percent of $14,000 per uncounted year for an eligible employee with required purchase. -/
def shortServiceRefundCredit (law : Applicability)
    (employeeUnder5 sufficientPurchase : Prop)
    (uncountedTeachingYears credit : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (employeeUnder5 ∧ sufficientPurchase ∧ credit = 140 * uncountedTeachingYears)

/-- P-32.1, s. 14. Ordinary life annuity begins at age 65 or later retirement. -/
def ordinaryLifeAnnuityStart (law : Applicability)
    (birthday65 retirementDate startDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (startDate = max birthday65 retirementDate)

/-- P-32.1, s. 15. Statutory floor of $14,000 for annual pensionable salary used to compute credit. -/
def minimumSalaryBasis (law : Applicability)
    (salary effectiveSalary : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (effectiveSalary = salaryBasis salary)

/-- P-32.1, s. 16. Teaching in Canada or abroad may count under this division and section 24. -/
def geographicTeachingCoverage (law : Applicability)
    (canada abroad : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (canada ∨ abroad)

/-- P-32.1, s. 17. Ordinary annual adjustment follows R-10 sections 77 and 78. -/
def ordinaryAnnualIndexing (law : Applicability)
    (onePercentCredit ordinaryBranch indexedUnderR10Sections77And78 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (onePercentCredit ∧ ordinaryBranch ∧ indexedUnderR10Sections77And78)

/-- P-32.1, s. 18. Permits the three guaranteed periods when elected before retirement. -/
def guaranteedAnnuityElection (law : Applicability)
    (beforeRetirement : Prop)
    (yearsGuaranteed : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (beforeRetirement ∧ (yearsGuaranteed = 5 ∨ yearsGuaranteed = 10 ∨ yearsGuaranteed = 15))

/-- P-32.1, s. 19. Deems default life annuity where death occurs without election. -/
def deemedDefaultAnnuity (law : Applicability)
    (noElection death receivingOrQualified : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (noElection ∧ death ∧ receivingOrQualified)

/-- P-32.1, s. 20. Adjusts the optional annuity against section 14 credit under prescribed criteria. -/
def optionalAnnuityAdjustment (law : Applicability)
    (section18Annuity followsRegulatoryCriteriaRelativeToSection14 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (section18Annuity ∧ followsRegulatoryCriteriaRelativeToSection14)

/-- P-32.1, s. 21. Election becomes irrevocable when payment begins. -/
def irrevocableAnnuityElection (law : Applicability)
    (previousElection paymentStarted : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (previousElection ∧ paymentStarted)

/-- P-32.1, s. 22. Requires payment of the division’s pension credit in arrears. -/
def arrearsPayment (law : Applicability)
    (requiredCredit paidInArrears : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (requiredCredit → paidInArrears)

/-- P-32.1, s. 24. Models per-year credit component for a qualifying teacher already receiving a pension. -/
def qualifyingTeacherPensionCreditRate (law : Applicability)
    (eligibleNonCountedYears salaryAtPensionStart creditComponent : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (creditComponent = salaryBasis salaryAtPensionStart * eligibleNonCountedYears / 100)

/-- P-32.1, s. 25. Section 24 amount paid in one June instalment each year. -/
def juneSingleInstalment (law : Applicability)
    (month count : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (month = 6 ∧ count = 1)

/-- P-32.1, s. 25.1. 1985 special calculation indexes from original payability through the applicable periods. -/
def special1985Indexing (law : Applicability)
    (amountPayableIn1985 annualIndexedFromOriginalPayability : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (amountPayableIn1985 ∧ annualIndexedFromOriginalPayability)

/-- P-32.1, s. 26. Application to the responsible Commission is a necessary condition. -/
def claimApplicationGateway (law : Applicability)
    (applicationToCommission : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (applicationToCommission)

/-- P-32.1, s. 27. Allocates ordinary application sums to the Consolidated Revenue Fund. -/
def ordinaryConsolidatedFunding (law : Applicability)
    (sumsForApplication sumsForAdministration paidFromConsolidatedFund : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((sumsForApplication ∧ ¬ sumsForAdministration) → paidFromConsolidatedFund)

/-- P-32.1, s. 31. Requires consultation for regulations on specified subjects. -/
def regulationConsultationCondition (law : Applicability)
    (governmentRegulation coveredSubject consultedCommittee : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((governmentRegulation ∧ coveredSubject) → consultedCommittee)

/-- P-32.1, s. 32.1. Government appoints the minister responsible for administration. -/
def ministerialAppointment (law : Applicability)
    (governmentAppointed responsibleMinister : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (governmentAppointed ∧ responsibleMinister)

/-- P-32.1, s. 34. Identifies the Charter sections named in the archived override. -/
def historicalOverrideScope (law : Applicability)
    (constitutionalSection : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (constitutionalSection = 2 ∨ (7 ≤ constitutionalSection ∧ constitutionalSection ≤ 15))

end QuebecLaw.TeacherPensionCoverage.Provisions001To036
