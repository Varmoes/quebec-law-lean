import Std.Internal.Rat

namespace QuebecLaw.CorrectionalPeaceOfficersPension.Provisions001To110

open Std.Internal

/-- The caller verifies the edition and any governing transitional rules for the facts. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- R-9.2, s. 1. Models the first peace-officer coverage route. -/
def peaceOfficerCoverageRoute (law : Applicability)
    (fromJanuary1988 certifiedUnitPeaceOfficer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (fromJanuary1988 ∧ certifiedUnitPeaceOfficer)

/-- R-9.2, s. 2. Models the legacy membership gateway. -/
def grandfatheredMembership (law : Applicability)
    (fromJanuary2005 legacyClass wasMember : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (fromJanuary2005 ∧ legacyClass ∧ wasMember)

/-- R-9.2, s. 3. Models the two stated age exclusions. -/
def ageExclusions (law : Applicability)
    (age : Nat)
    (joinedOnOrAfterYearEndAt69 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (age < 18 ∨ joinedOnOrAfterYearEndAt69)

/-- R-9.2, s. 4. Models the baseline employee deeming rule. -/
def ordinaryEmployeeClassification (law : Applicability)
    (planApplies specifiedPlanPensioner : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (planApplies ∧ ¬ specifiedPlanPensioner)

/-- R-9.2, s. 5. Models membership ending on December 31 of the year the employee turns 69. -/
def age69MembershipEnd (law : Applicability)
    (yearTurning69 cessationYear : Nat)
    (lastDayOfYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (lastDayOfYear ∧ cessationYear = yearTurning69)

/-- R-9.2, s. 6. Models employment held by a section 1 employee. -/
def thisPlanPensionableEmployment (law : Applicability)
    (section1Employee : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (section1Employee)

/-- R-9.2, s. 7. Models ordinary membership commencement. -/
def ordinaryFirstMemberDay (law : Applicability)
    (firstEmploymentDay memberSince : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (memberSince = firstEmploymentDay)

/-- R-9.2, s. 8. Models the ordinary membership continuation rule. -/
def continuingMembership (law : Applicability)
    (remainsStatutoryEmployee : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (remainsStatutoryEmployee)

/-- R-9.2, s. 8.1. Models the ten-year qualification threshold. -/
def tenYearQualification (law : Applicability)
    (eligibleServiceYears : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (10 ≤ eligibleServiceYears)

/-- R-9.2, s. 8.2. Models the service classification for the transfer-related qualification rule. -/
def priorTransferServiceExclusion (law : Applicability)
    (priorServiceTakenIntoAccount transferredThroughAgreement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (priorServiceTakenIntoAccount ∧ transferredThroughAgreement)

/-- R-9.2, s. 8.3. Classifies concurrent qualification for priority of this plan. -/
def qualificationPriority (law : Applicability)
    (qualifiedHere qualifiedUnderManagementPlan : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedHere ∧ qualifiedUnderManagementPlan)

/-- R-9.2, s. 8.4. Models section 2 employee qualification date. -/
def grandfatheredQualificationDate (law : Applicability)
    (section2Employee : Prop)
    (qualificationDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (section2Employee ∧ qualificationDate = 20050101)

/-- R-9.2, s. 8.5. Models the division's personal scope. -/
def unqualifiedFormerMemberDivision (law : Applicability)
    (presentOrPastMember unqualified pensionerUnderSection4 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (presentOrPastMember ∧ unqualified ∧ ¬ pensionerUnderSection4)

/-- R-9.2, s. 8.6. Identifies applications deemed made under the relevant alternate plan. -/
def deemedApplication (law : Applicability)
    (subjectToSection85 submittedApplication : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (subjectToSection85 ∧ submittedApplication)

/-- R-9.2, s. 8.7. Models the stated alternative pension entitlements. -/
def alternatePlanPensionGate (law : Applicability)
    (eligibleUnderR10 eligibleUnderR121 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleUnderR10 ∨ eligibleUnderR121)

/-- R-9.2, s. 8.8. Models the stated historic plan status gateway. -/
def legacyTeacherOrCivilServiceGate (law : Applicability)
    (legacyTeacherOrCivilServiceMember laterJoinedSpecifiedPlan : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (legacyTeacherOrCivilServiceMember ∧ ¬ laterJoinedSpecifiedPlan)

/-- R-9.2, s. 9. Models ordinary basic salary paid within the year. -/
def ordinaryPensionableSalary (law : Applicability)
    (basicPaid pensionable : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (pensionable = basicPaid)

/-- R-9.2, s. 9.1. Identifies final-day payroll for this allocation rule. -/
def yearEndSalaryAllocationGate (law : Applicability)
    (membershipEndsAtYearEnd salaryRelatesToLastCreditedDays : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (membershipEndsAtYearEnd ∧ salaryRelatesToLastCreditedDays)

/-- R-9.2, s. 11. Classifies lump sums included despite section 9. -/
def retroactiveCompensationInclusion (law : Applicability)
    (isLumpSum adjustsEarlierPensionableSalary : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (isLumpSum ∧ adjustsEarlierPensionableSalary)

/-- R-9.2, s. 12. Adds applicable employer and union salaries. -/
def unionReleasePay (law : Applicability)
    (employerPaid unionPaid salary : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (salary = employerPaid + unionPaid)

/-- R-9.2, s. 13. Models the statutory floor. -/
def pensionableSalaryFloor (law : Applicability)
    (basicSalaryEntitled pensionableSalary : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (basicSalaryEntitled ≤ pensionableSalary)

/-- R-9.2, s. 14. Models aggregate salary for simultaneous employments. -/
def simultaneousEmploymentSalary (law : Applicability)
    (salaries : List Rat)
    (total : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (total = salaries.foldl (· + ·) 0)

/-- R-9.2, s. 14.1. Models the statutory ceiling with the classified limit. -/
def definedBenefitSalaryCap (law : Applicability)
    (salary applicableCap : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (salary ≤ applicableCap)

/-- R-9.2, s. 14.2. Models the pre-1992 exclusion of section 14.1 from the statutory salary definition. -/
def salaryCapExcludedForYear (law : Applicability)
    (year : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (year < 1992)

/-- R-9.2, s. 15. Models contribution conditions for ordinary service credit. -/
def ordinaryServiceCreditGate (law : Applicability)
    (contributionsPaid refunded : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (contributionsPaid ∧ ¬ refunded)

/-- R-9.2, s. 16. Models the annual upper bound for simultaneous employment with one employer. -/
def sameEmployerCreditCap (law : Applicability)
    (sameEmployer simultaneous : Prop)
    (creditedYears : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (sameEmployer ∧ simultaneous ∧ creditedYears ≤ 1)

/-- R-9.2, s. 17. Models the threshold facts for concurrent cross-plan service. -/
def simultaneousCrossPlanCreditGate (law : Applicability)
    (unqualified pensionableHere pensionableUnderR10 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (unqualified ∧ pensionableHere ∧ pensionableUnderR10)

/-- R-9.2, s. 18. Identifies qualifying periods for salary insurance credit. -/
def salaryInsuranceCreditGate (law : Applicability)
    (paidSalaryInsurance wouldReceiveButForException : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (paidSalaryInsurance ∨ wouldReceiveButForException)

/-- R-9.2, s. 18.1. Identifies the mandatory basic management insurance class. -/
def mandatorySalaryInsuranceContributionGate (law : Applicability)
    (mandatoryBasicLongTermManagementInsurance : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (mandatoryBasicLongTermManagementInsurance)

/-- R-9.2, s. 19. Identifies the employee and plan-based entitlement for the extended rule. -/
def extendedSalaryInsuranceCreditGate (law : Applicability)
    (employeeUnder18FirstParagraph entitledUnderEmploymentPlan : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employeeUnder18FirstParagraph ∧ entitledUnderEmploymentPlan)

/-- R-9.2, s. 20. Identifies qualifying employee classes and insurance benefit receipt. -/
def supplementaryInsuranceGate (law : Applicability)
    (classUnderSection1 receivesMandatorySupplementaryInsurance : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (classUnderSection1 ∧ receivesMandatorySupplementaryInsurance)

/-- R-9.2, s. 21. Models the cap of 135 contributory days without contributions. -/
def maternityLeaveContributionFreeCap (law : Applicability)
    (coveredLeave : Prop)
    (days : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredLeave ∧ days ≤ 135)

/-- R-9.2, s. 22. Models the paid-contribution requirement for this service. -/
def fullyPaidSickLeaveContributionGate (law : Applicability)
    (fullyCompensatedFromSickBank contributionsPaid : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (fullyCompensatedFromSickBank ∧ contributionsPaid)

/-- R-9.2, s. 23. Identifies the two service categories governed by the transfer rule. -/
def transferServiceCategories (law : Applicability)
    (creditedService pensionCreditService : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (creditedService ∨ pensionCreditService)

/-- R-9.2, s. 24. Identifies the special section 143.3 service branch. -/
def section1433ServiceTransferGate (law : Applicability)
    (serviceUnder1433 excludedBy23 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (serviceUnder1433 ∧ excludedBy23)

/-- R-9.2, s. 25. Identifies the employee and two source-credit categories. -/
def section23EmployeeCreditCategories (law : Applicability)
    (employeeUnder23 creditedHere priorPensionCredit : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employeeUnder23 ∧ (creditedHere ∨ priorPensionCredit))

/-- R-9.2, s. 26. Models the order of crediting eligible restored service. -/
def restoreRecentServiceFirst (law : Applicability)
    (latestEligible firstRestored : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (firstRestored = latestEligible)

/-- R-9.2, s. 27. Identifies two cross-plan refund gateways. -/
def refundOnAlternatePlanTransfer (law : Applicability)
    (subjectToR10Section1093 subjectToManagementParallel : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (subjectToR10Section1093 ∨ subjectToManagementParallel)

/-- R-9.2, s. 27.1. Identifies the remuneration basis triggering harmonization. -/
def harmonizationFor260DayEmployment (law : Applicability)
    (basisDays : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (basisDays = 260)

/-- R-9.2, s. 27.2. Models aggregation without a service reduction. -/
def aggregateHarmonizedService (law : Applicability)
    (totalCredit : Rat)
    (harmonized : List Rat)
    (result : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (totalCredit ≤ 1 ∧ result = harmonized.foldl (· + ·) 0)

/-- R-9.2, s. 28. Models employee-requested redemption gateway. -/
def unpaidLeaveRedemptionGate (law : Applicability)
    (pensionableEmployment unpaidAbsence requestedCredit : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (pensionableEmployment ∧ unpaidAbsence ∧ requestedCredit)

/-- R-9.2, s. 29. Models the counterfactual contribution basis. -/
def unpaidLeaveRedemptionPrincipal (law : Applicability)
    (hypotheticalContributions principal : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (principal = hypotheticalContributions)

/-- R-9.2, s. 30. Models the lump-sum and regulated instalment branches. -/
def unpaidLeavePaymentModes (law : Applicability)
    (lumpSum instalmentsAtPrescribedIntervals : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (lumpSum ∨ instalmentsAtPrescribedIntervals)

/-- R-9.2, s. 31. Classifies unpaid absences under the two alternate plans. -/
def alternatePlanUnpaidLeaveGate (law : Applicability)
    (unpaidAbsence employmentUnderR10 employmentUnderR121 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (unpaidAbsence ∧ (employmentUnderR10 ∨ employmentUnderR121))

/-- R-9.2, s. 32. Classifies unpaid absence under the Civil Service Superannuation Plan. -/
def civilServiceUnpaidLeaveGate (law : Applicability)
    (unpaidAbsence employmentUnderCivilServicePlan : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (unpaidAbsence ∧ employmentUnderCivilServicePlan)

/-- R-9.2, s. 33. Models the counterfactual withholding basis. -/
def alternatePlanRedemptionPrincipal (law : Applicability)
    (hypotheticalContributions principal : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (principal = hypotheticalContributions)

/-- R-9.2, s. 34. Uses R-10 regulatory classification for casual employment. -/
def casualEmploymentCreditGateway (law : Applicability)
    (casualUnderR10Regulation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (casualUnderR10Regulation)

/-- R-9.2, s. 35. Models the dual year-end status gateway. -/
def startDateLegacyCreditGateway (law : Applicability)
    (peaceOfficerAt1988Start civilServiceMemberAt1987End : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (peaceOfficerAt1988Start ∧ civilServiceMemberAt1987End)

/-- R-9.2, s. 36. Classifies three statutory staff categories. -/
def publicOfficeEmploymentCategories (law : Applicability)
    (lieutenantGovernorStaff ministerStaff assemblyStaff : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (lieutenantGovernorStaff ∨ ministerStaff ∨ assemblyStaff)

/-- R-9.2, s. 37. Identifies predecessor Assembly plan membership. -/
def formerAssemblyPensionMembership (law : Applicability)
    (memberOfAssemblyPlanBefore1992 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (memberOfAssemblyPlanBefore1992)

/-- R-9.2, s. 38. Models the three prior-plan contribution exclusions. -/
def priorContributionExclusions (law : Applicability)
    (civilServicePaid publicEmployeesPaid certainTeachersPaid : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ civilServicePaid ∧ ¬ publicEmployeesPaid ∧ ¬ certainTeachersPaid)

/-- R-9.2, s. 39. Models the July 1 1983 ongoing leave branch. -/
def historicalMaternityLeaveAtJuly1983 (law : Applicability)
    (coveredMaternityOrPersonalLeave inProgressJuly1983 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredMaternityOrPersonalLeave ∧ inProgressJuly1983)

/-- R-9.2, s. 40. Models one prior-fund leave-credit gateway. -/
def teachingPlanMaternityLeave (law : Applicability)
    (coveredMaternityOrPersonalLeave memberOfEducationOfficersFund : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredMaternityOrPersonalLeave ∧ memberOfEducationOfficersFund)

/-- R-9.2, s. 41. Identifies the alternative source memberships for this departure rule. -/
def teacherOrFundMembershipGate (law : Applicability)
    (officersFundMember teacherUnderTeachersPlan : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (officersFundMember ∨ teacherUnderTeachersPlan)

/-- R-9.2, s. 41.1. Identifies past paid trainee service as potential credit. -/
def paidTraineeServiceCreditGateway (law : Applicability)
    (pastPaidTraineeService : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (pastPaidTraineeService)

/-- R-9.2, s. 41.2. Models adding that credit solely for eligibility. -/
def eligibilityOnlyServiceAddition (law : Applicability)
    (creditedService creditUnderSubdivision serviceForEligibility : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (serviceForEligibility = creditedService + creditUnderSubdivision)

/-- R-9.2, s. 41.3. Identifies credit subject to the specified R-10 rules. -/
def importedCreditRulesGate (law : Applicability)
    (pensionCreditUnderSubdivision : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (pensionCreditUnderSubdivision)

/-- R-9.2, s. 41.4. Models the applied tariff as the charge basis. -/
def pensionCreditTariff (law : Applicability)
    (amountByR10Section95Tariff actual : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (actual = amountByR10Section95Tariff)

/-- R-9.2, s. 41.5. Models addition of service when determining death benefits. -/
def creditedServiceOnDeath (law : Applicability)
    (credited pensionCredit serviceForDeath : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (serviceForDeath = credited + pensionCredit)

/-- R-9.2, s. 41.6. Identifies application of modified R-10 additional benefit rules. -/
def r10AdditionalBenefitRules (law : Applicability)
    (qualifyingSubdivisionCase : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingSubdivisionCase)

/-- R-9.2, s. 41.7. Models the source and actuarial basis of Sûreté du Québec credit. -/
def policeServiceTransferBasis (law : Applicability)
    (priorPoliceService actuarialEquivalence : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (priorPoliceService ∧ actuarialEquivalence)

/-- R-9.2, s. 41.8. Identifies service potentially redeemable through this exception. -/
def remainingPoliceServiceGateway (law : Applicability)
    (uncreditedBySection417 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (uncreditedBySection417)

/-- R-9.2, s. 41.9. Identifies qualifying transfer for a potential refund. -/
def policeTransferRefundGateway (law : Applicability)
    (transferToPolicePlan actuarialEquivalence : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (transferToPolicePlan ∧ actuarialEquivalence)

/-- R-9.2, s. 41.10. Identifies application of the relevant alternate-plan redemption law. -/
def alternateRedemptionLawGate (law : Applicability)
    (classifiedR10OrManagementRedemption : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (classifiedR10OrManagementRedemption)

/-- R-9.2, s. 41.11. Models a gateway applying Division III to the referred employee or person. -/
def alternatePensionDivisionGate (law : Applicability)
    (referredIn87Or88 entitledR10OrManagementPension : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (referredIn87Or88 ∧ entitledR10OrManagementPension)

/-- R-9.2, s. 41.12. Models the destination of the applicable transfer. -/
def lockedInTransferDestination (law : Applicability)
    (referredIn87Or88 intoLockedInAccount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (referredIn87Or88 ∧ intoLockedInAccount)

/-- R-9.2, s. 41.13. Models personal class and transfer prerequisites for a potential refund. -/
def alternatePlanRefundGateway (law : Applicability)
    (referredIn87Or88 serviceTransferred : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (referredIn87Or88 ∧ serviceTransferred)

/-- R-9.2, s. 41.14. Models the deadline for paying the balance after notice. -/
def alternateRedemptionBalanceDeadline (law : Applicability)
    (qualifiesWhileRedeeming : Prop)
    (daysAfterNotice : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiesWhileRedeeming ∧ daysAfterNotice ≤ 30)

/-- R-9.2, s. 42. Models baseline employer withholding scope. -/
def ordinaryEmployerWithholdingGate (law : Applicability)
    (coveredEmployee exceptedPensioner : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredEmployee ∧ ¬ exceptedPensioner)

/-- R-9.2, s. 42.0.1. Models equality with hypothetical salary withholding. -/
def notionalSalaryWithholding (law : Applicability)
    (notionalDeduction actual : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (actual = notionalDeduction)

/-- R-9.2, s. 42.1. Models insurer withholding using the section 42 amount. -/
def insurerLumpSumWithholding (law : Applicability)
    (mandatorySupplementaryLongTermLumpSum : Prop)
    (section42Amount withheld : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (mandatorySupplementaryLongTermLumpSum ∧ withheld = section42Amount)

/-- R-9.2, s. 42.1.1. Identifies the three covered indemnity leave categories. -/
def leaveIndemnityWithholdingGate (law : Applicability)
    (paternity nonBirthing adoption : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (paternity ∨ nonBirthing ∨ adoption)

/-- R-9.2, s. 42.2. Identifies employers covered by cross-reference. -/
def statutoryEmployerCrossReferenceGate (law : Applicability)
    (r10Section31Employer managementParallelEmployer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (r10Section31Employer ∨ managementParallelEmployer)

/-- R-9.2, s. 43. Models payment of the covered employer contribution to Retraite Québec. -/
def unionEmployerContribution (law : Applicability)
    (coveredEmployee employerContributionPaidToRetraiteQuebec : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredEmployee ∧ employerContributionPaidToRetraiteQuebec)

/-- R-9.2, s. 43.1. Models concurrent remittance of employee contributions and insurer amount. -/
def insurerContributionTiming (law : Applicability)
    (sameTimeAsEmployeeContributions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (sameTimeAsEmployeeContributions)

/-- R-9.2, s. 43.2. Models the requirement for a qualifying employer premium. -/
def taxQualifiedEmployerPremium (law : Applicability)
    (paymentUnder422Through431 qualifyingEmployerPremium : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (paymentUnder422Through431 ∧ qualifyingEmployerPremium)

/-- R-9.2, s. 43.3. Identifies applicability of the statutory recomputation. -/
def withholdingRecomputationGate (law : Applicability)
    (pensionableSalaryAdjustmentApplicable : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (pensionableSalaryAdjustmentApplicable)

/-- R-9.2, s. 43.4. Models responsible minister and prescribed period for capitalization determination. -/
def capitalizationDetermination (law : Applicability)
    (ministerDetermined prescribedPeriod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerDetermined ∧ prescribedPeriod)

/-- R-9.2, s. 44. Models the ordinary retirement age. -/
def normalRetirementAge (law : Applicability)
    (age : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (age = 65)

/-- R-9.2, s. 44.1. Models the historical cessation gate. -/
def priorTo2010CessationBranch (law : Applicability)
    (ceasedBeforeJanuary2010 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ceasedBeforeJanuary2010)

/-- R-9.2, s. 44.2. Models both annual pension accrual rates and their distinct salary bases. -/
def annualPensionAfter2009 (law : Applicability)
    (ceasedAfterDecember2009 : Prop)
    (uncappedAverage cappedAverage pre1992Years laterYears pension : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (ceasedAfterDecember2009 ∧ pension = uncappedAverage * pre1992Years * (21875/1000000) + cappedAverage * laterYears * (2/100))

/-- R-9.2, s. 44.3. Models the 0.1875 percent addition per eligible year of service. -/
def under65PensionIncrease (law : Applicability)
    (age : Nat)
    (salary eligibleYears increase : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (age < 65 ∧ increase = 1875/1000000 * salary * eligibleYears)

/-- R-9.2, s. 44.4. Models the division step using the sum of weighted selected salaries and the sum of their contributory periods. -/
def weightedAverageSalary (law : Applicability)
    (weightedSum contributoryPeriods average : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (0 < contributoryPeriods ∧ average = weightedSum / contributoryPeriods)

/-- R-9.2, s. 47.1. Models the temporal scope of prior salary annualization. -/
def salaryAnnualizationBefore2010 (law : Applicability)
    (serviceYear : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (serviceYear < 2010)

/-- R-9.2, s. 47.2. Classifies qualifying lump sums for annualization treatment. -/
def earlierSalaryAdjustmentGateway (law : Applicability)
    (lumpSum adjustedEarlierPensionableSalary : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (lumpSum ∧ adjustedEarlierPensionableSalary)

/-- R-9.2, s. 47.3. Identifies the annualized result governed by the special rule. -/
def specialAnnualizedSalaryGateway (law : Applicability)
    (computedUnder471FirstParagraphFirstSubparagraph : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (computedUnder471FirstParagraphFirstSubparagraph)

/-- R-9.2, s. 47.4. Models the fraction on the two supported bases. -/
def ordinaryContributoryPeriodFraction (law : Applicability)
    (contributoryDays basis proportion : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ ((basis = 200 ∨ basis = 260) ∧ proportion = contributoryDays / basis)

/-- R-9.2, s. 47.5. Models the three required determinations. -/
def averageSalaryRequiredInputs (law : Applicability)
    (determinedPensionableSalary determinedBasicSalary determinedContributoryPeriods : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (determinedPensionableSalary ∧ determinedBasicSalary ∧ determinedContributoryPeriods)

/-- R-9.2, s. 47.6. Models temporal scope of later salary annualization. -/
def salaryAnnualizationAfter2009 (law : Applicability)
    (serviceYear : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (2009 < serviceYear)

/-- R-9.2, s. 47.7. Models the 260-day salary calculation including subtraction of a prior-year adjustment lump sum. -/
def adjustedSalary260DayBasis (law : Applicability)
    (salary lessPriorYearLumpSum dailyFactor referenceDays adjusted : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (0 < referenceDays ∧ adjusted = (salary - lessPriorYearLumpSum) * dailyFactor / referenceDays)

/-- R-9.2, s. 47.8. Models the 200-day salary formula using classified inputs. -/
def adjustedSalary200DayBasis (law : Applicability)
    (fullTimeSalary contributoryDays workingTimeFraction adjustment adjusted : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (adjusted = (fullTimeSalary * contributoryDays / 200) * workingTimeFraction - adjustment)

/-- R-9.2, s. 47.9. Identifies the 260-day treatment for the stated union salary. -/
def unionSalary260DayBasis (law : Applicability)
    (basis : Nat)
    (qualifyingUnionPaidSalary : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (basis = 260 ∧ qualifyingUnionPaidSalary)

/-- R-9.2, s. 47.10. Models aggregation of adjusted salaries absent credit reduction. -/
def adjustedSalariesWithoutServiceReduction (law : Applicability)
    (section4711Applies : Prop)
    (totalService : Rat)
    (salaries : List Rat)
    (aggregate : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ section4711Applies ∧ totalService ≤ 1 ∧ aggregate = salaries.foldl (· + ·) 0)

/-- R-9.2, s. 47.11. Models the single-employment deeming for this subdivision. -/
def sameEmployerSingleEmploymentDeeming (law : Applicability)
    (simultaneous sameEmployer : Prop)
    (deemedCount : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (simultaneous ∧ sameEmployer ∧ deemedCount = 1)

/-- R-9.2, s. 47.12. Models harmonization as credited contributory days divided by 200. -/
def harmonizationFor200DayEmployment (law : Applicability)
    (basisDays : Nat)
    (contributoryDays harmonized : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (basisDays = 200 ∧ harmonized = contributoryDays / 200)

/-- R-9.2, s. 47.13. Models aggregation absent reduced credit and the same-employer rule. -/
def harmonizedServiceWithoutReduction (law : Applicability)
    (section4714Applies : Prop)
    (totalService : Rat)
    (harmonized : List Rat)
    (aggregate : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ section4714Applies ∧ totalService ≤ 1 ∧ aggregate = harmonized.foldl (· + ·) 0)

end QuebecLaw.CorrectionalPeaceOfficersPension.Provisions001To110
