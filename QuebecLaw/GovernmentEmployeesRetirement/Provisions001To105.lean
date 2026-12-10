import Std.Internal.Rat

namespace QuebecLaw.GovernmentEmployeesRetirement.Provisions001To105

open Std.Internal (Rat)

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1. Principal Schedule I and historic Schedule II coverage routes. -/
def scheduledEmployeeCoverage (c : Context) (scheduleOneDesignation scheduleTwoDesignation notAlreadyInPlanOnJune301973 appointedAfterJune301973 : Prop) : Prop :=
  c.sectionApplies "1" ∧
    (scheduleOneDesignation ∨ (scheduleTwoDesignation ∧ (notAlreadyInPlanOnJune301973 ∨ appointedAfterJune301973)))

/-- Section 2. Coverage following qualifying supplemental plan termination. -/
def closedSupplementalPlanCoverage (c : Context) (employerParty supplementalPlanTerminatedAfterJune301973 terminationByAmendment researchCentreException : Prop) : Prop :=
  c.sectionApplies "2" ∧
    (employerParty ∧ supplementalPlanTerminatedAfterJune301973 ∧ terminationByAmendment ∧ ¬ researchCentreException)

/-- Section 3. General employee classification with pensioner qualifications. -/
def ordinaryEmployeeDeeming (c : Context) (personCoveredByActOrRegulation pensioner exceptionToPensionerExclusion : Prop) : Prop :=
  c.sectionApplies "3" ∧
    (personCoveredByActOrRegulation ∧ (¬ pensioner ∨ exceptionToPensionerExclusion))

/-- Section 3.0.1. Ordinary authorized unpaid absence definition. -/
def ordinaryAbsenceWithoutPay (c : Context) (providedByEmploymentConditions employerAuthorized unpaid otherwiseCouldOrWouldWork : Prop) : Prop :=
  c.sectionApplies "3.0.1" ∧
    (providedByEmploymentConditions ∧ employerAuthorized ∧ unpaid ∧ otherwiseCouldOrWouldWork)

/-- Section 3.1. Participation from first pensionable service day subject to prior-service exceptions. -/
def ordinaryParticipationStart (c : Context) (firstPensionableServiceDay participationStart : Nat) (noPriorServiceException : Prop) : Prop :=
  c.sectionApplies "3.1" ∧
    (noPriorServiceException ∧ participationStart = firstPensionableServiceDay)

/-- Section 3.1.1. Exclusion of periods where judgment or settlement shows absence of required status. -/
def noParticipationForNonEmploymentFinding (c : Context) (decisionOrSettlementShowsNotEmployee periodRecognized : Prop) : Prop :=
  c.sectionApplies "3.1.1" ∧
    (decisionOrSettlementShowsNotEmployee → ¬ periodRecognized)

/-- Section 3.2. Selected pension credit and paid-up annuity treatment for management plan members. -/
def creditRulesApplyToManagementMember (c : Context) (memberOfManagementPersonnelPlan eligiblePensionCreditOrPaidUpCertificate : Prop) : Prop :=
  c.sectionApplies "3.2" ∧
    (memberOfManagementPersonnelPlan ∧ eligiblePensionCreditOrPaidUpCertificate)

/-- Section 3.3. Deemed entry on earlier verified statutory date. -/
def deemedPlanMembershipDate (c : Context) (firstManagementPensionableService statutoryAlternativeDate deemedMembershipDate : Nat) : Prop :=
  c.sectionApplies "3.3" ∧
    (deemedMembershipDate = min firstManagementPensionableService statutoryAlternativeDate)

/-- Section 4. Selected age and regulation-based exclusions. -/
def selectedPlanExclusions (c : Context) (belowEighteen becameEmployeeOnOrAfterAge71YearEnd regulatoryExcluded : Prop) : Prop :=
  c.sectionApplies "4" ∧
    (belowEighteen ∨ becameEmployeeOnOrAfterAge71YearEnd ∨ regulatoryExcluded)

/-- Section 5. Employee status ends December 31 in year attaining 71. -/
def ceaseEmployeeStatusAt71 (c : Context) (yearTurns71 year month day : Nat) : Prop :=
  c.sectionApplies "5" ∧
    (year = yearTurns71 ∧ month = 12 ∧ day = 31)

/-- Section 6. Membership by regulated poll for qualifying supplemental plan employees. -/
def pollElectionCoverage (c : Context) (supplementalPlanMember employerParty electedThroughRegulatedPoll : Prop) : Prop :=
  c.sectionApplies "6" ∧
    (supplementalPlanMember ∧ employerParty ∧ electedThroughRegulatedPoll)

/-- Section 6.1. Selected research-centre route and funding criterion. -/
def selectedResearchCentreMembership (c : Context) (coveredResearchCentreEmployment salaryFromCentreBudget noSecondParagraphExclusion statutoryRequirementsMet : Prop) : Prop :=
  c.sectionApplies "6.1" ∧
    (coveredResearchCentreEmployment ∧ salaryFromCentreBudget ∧ noSecondParagraphExclusion ∧ statutoryRequirementsMet)

/-- Section 6.2. Research centre definition with incorporated governance statute. -/
def researchCentreQualification (c : Context) (qualifyingResearchOrganization describedUnder88Through91 : Prop) : Prop :=
  c.sectionApplies "6.2" ∧
    (qualifyingResearchOrganization ∧ describedUnder88Through91)

/-- Section 7. Exclusion after opting to retain supplemental plan or declining entry. -/
def pollOptOutExcludesLaterMembership (c : Context) (coveredPollEmployee retainedSupplementalOrDeclinedPlan memberUnderOptOutRule : Prop) : Prop :=
  c.sectionApplies "7" ∧
    (coveredPollEmployee ∧ retainedSupplementalOrDeclinedPlan → ¬ memberUnderOptOutRule)

/-- Section 8. Membership after qualifying election commences January 1 or July 1 as prescribed. -/
def pollMembershipEffectiveMonth (c : Context) (qualifyingElection subjectToManagementPlan : Prop) (month day : Nat) : Prop :=
  c.sectionApplies "8" ∧
    (qualifyingElection ∧ subjectToManagementPlan ∧ (month = 1 ∨ month = 7) ∧ day = 1)

/-- Section 9. Coverage for designated body employees grouped into covered employment from September 30, 1975. -/
def healthAndSocialServicesGrouping (c : Context) (governmentDesignatedBody groupedIntoPensionableEmployment : Prop) (groupingDate : Nat) : Prop :=
  c.sectionApplies "9" ∧
    (governmentDesignatedBody ∧ groupedIntoPensionableEmployment ∧ 19750930 ≤ groupingDate)

/-- Section 10. Specified federal hospital employees may elect following grouping. -/
def federalHospitalEmployeeElection (c : Context) (designatedFederalHospital groupedIntoEligiblePensionableEmployment electedUnderRules : Prop) : Prop :=
  c.sectionApplies "10" ∧
    (designatedFederalHospital ∧ groupedIntoEligiblePensionableEmployment ∧ electedUnderRules)

/-- Section 10.0.1. Covered transfer under federal–Québec agreement. -/
def federalEmployeeTransferRoute (c : Context) (federalEmployee qualifyingIntergovernmentalAgreement transferredToCoveredPensionableEmployment : Prop) : Prop :=
  c.sectionApplies "10.0.1" ∧
    (federalEmployee ∧ qualifyingIntergovernmentalAgreement ∧ transferredToCoveredPensionableEmployment)

/-- Section 10.2. Regulatory extension of adapted partition rules. -/
def familyPatrimonyRegulatoryApplication (c : Context) (section10_0_1Plan familyPatrimonyPartition governmentAppliedAdaptedRules : Prop) : Prop :=
  c.sectionApplies "10.2" ∧
    (section10_0_1Plan ∧ familyPatrimonyPartition ∧ governmentAppliedAdaptedRules)

/-- Section 11. Actuarial value assessed at employee grouping date. -/
def groupingBenefitValuationDate (c : Context) (coveredEmployeeUnder9Or10 : Prop) (groupingDate valuationDate : Nat) : Prop :=
  c.sectionApplies "11" ∧
    (coveredEmployeeUnder9Or10 ∧ valuationDate = groupingDate)

/-- Section 12. Ordinary trigger for former supplemental plan employee coverage. -/
def formerSupplementalPlanMember (c : Context) (ceasedCoveredSupplementalMembership laterHoldsEmploymentPensionableUnderSupplementalPlan : Prop) : Prop :=
  c.sectionApplies "12" ∧
    (ceasedCoveredSupplementalMembership ∧ laterHoldsEmploymentPensionableUnderSupplementalPlan)

/-- Section 13. Membership election by former plan participant before January 1, 1991. -/
def historicalPlanElectionDeadline (c : Context) (civilServiceOrTeachersPlanMember noticeSent : Prop) (noticeDate : Nat) : Prop :=
  c.sectionApplies "13" ∧
    (civilServiceOrTeachersPlanMember ∧ noticeSent ∧ noticeDate < 19910101)

/-- Section 14. Calendar-year basic salary in ordinary employment. -/
def ordinaryBaseSalary (c : Context) (basicSalaryPaid pensionableSalary : Rat) (ordinaryCase : Prop) : Prop :=
  c.sectionApplies "14" ∧
    (ordinaryCase ∧ pensionableSalary = basicSalaryPaid)

/-- Section 14.1. Salary for last membership days allocated to credited-service year despite later payment. -/
def allocateLastServiceDaysSalaryEarlierYear (c : Context) (ceasedAtYearEnd salaryForLastCreditedDays paidEarlyFollowingYear : Prop) (serviceYear allocatedYear : Nat) : Prop :=
  c.sectionApplies "14.1" ∧
    (ceasedAtYearEnd ∧ salaryForLastCreditedDays ∧ paidEarlyFollowingYear ∧ allocatedYear = serviceYear)

/-- Section 16. Lump-sum prior-year adjustment included in payment year even without service credit. -/
def ordinaryAdjustmentPaymentYear (c : Context) (qualifyingPriorYearAdjustment : Prop) (paymentYear pensionableSalaryYear : Nat) : Prop :=
  c.sectionApplies "16" ∧
    (qualifyingPriorYearAdjustment ∧ pensionableSalaryYear = paymentYear)

/-- Section 16.1. Combined employer and designated-body salary on paid union release. -/
def paidUnionReleaseSalary (c : Context) (qualifyingPaidUnionRelease : Prop) (employerSalary designatedBodySalary pensionableSalary : Rat) : Prop :=
  c.sectionApplies "16.1" ∧
    (qualifyingPaidUnionRelease ∧ pensionableSalary = employerSalary + designatedBodySalary)

/-- Section 16.2. Salary paid by designated body on qualifying unpaid union release. -/
def unpaidUnionReleaseSalary (c : Context) (qualifyingUnpaidUnionRelease : Prop) (designatedBodySalary pensionableSalary : Rat) : Prop :=
  c.sectionApplies "16.2" ∧
    (qualifyingUnpaidUnionRelease ∧ pensionableSalary = designatedBodySalary)

/-- Section 17. Basic-salary floor for annual pensionable salary. -/
def ordinaryPensionableSalaryFloor (c : Context) (qualifyingBasicSalary pensionableSalary : Rat) : Prop :=
  c.sectionApplies "17" ∧
    (qualifyingBasicSalary ≤ pensionableSalary)

/-- Section 17.2. Counterfactual salary for redeemed unpaid absence. -/
def redeemedUnpaidAbsenceSalary (c : Context) (redeemedUnder24Or24_0_2 alternateRegulatorySalary : Prop) (wouldHaveReceived pensionableSalary : Rat) : Prop :=
  c.sectionApplies "17.2" ∧
    (redeemedUnder24Or24_0_2 ∧ ¬ alternateRegulatorySalary → pensionableSalary = wouldHaveReceived)

/-- Section 18. Salary aggregation for concurrent employments totaling at most one credited year. -/
def ordinaryConcurrentSalaryAggregate (c : Context) (serviceYears aggregatePensionableSalaries pensionableSalary : Rat) : Prop :=
  c.sectionApplies "18" ∧
    (serviceYears ≤ 1 → pensionableSalary = aggregatePensionableSalaries)

/-- Section 18.1. Salary ceiling tied to federal defined-benefit limit. -/
def definedBenefitSalaryLimit (c : Context) (ordinaryAnnualLimitApplies : Prop) (salaryAtFederalDefinedBenefitLimit pensionableSalary : Rat) : Prop :=
  c.sectionApplies "18.1" ∧
    (ordinaryAnnualLimitApplies → pensionableSalary ≤ salaryAtFederalDefinedBenefitLimit)

/-- Section 18.2. Ordinary pensionable salary reference includes cap only from 1992. -/
def referenceExcludesCapBefore1992 (c : Context) (year : Nat) : Prop :=
  c.sectionApplies "18.2" ∧
    (1992 ≤ year)

/-- Section 19. Credited service fraction based on applicable annual days. -/
def fractionalServiceCredit (c : Context) (eligibleDays annualBasis creditedService : Rat) : Prop :=
  c.sectionApplies "19" ∧
    ((annualBasis = 200 ∨ annualBasis = 260) ∧ 0 ≤ eligibleDays ∧ eligibleDays ≤ annualBasis ∧ creditedService = eligibleDays / annualBasis)

/-- Section 20. Ordinary one-year cap for concurrent employments with same employer. -/
def ordinaryConcurrentServiceCap (c : Context) (sameEmployer concurrentEmployment : Prop) (creditedService : Rat) : Prop :=
  c.sectionApplies "20" ∧
    (sameEmployer ∧ concurrentEmployment → creditedService ≤ 1)

/-- Section 20.1. Coordinated annual credit ceiling with management plan. -/
def coordinationWithManagementPlanService (c : Context) (managementPlanSection33Applies : Prop) (rregopCredited managementCredited : Rat) : Prop :=
  c.sectionApplies "20.1" ∧
    (managementPlanSection33Applies → rregopCredited + managementCredited ≤ 1)

/-- Section 20.2. Coordinated annual credit ceiling with correctional peace officer plan. -/
def coordinationWithCorrectionalPlanService (c : Context) (correctionalSection17Applies : Prop) (rregopCredited correctionalCredited : Rat) : Prop :=
  c.sectionApplies "20.2" ∧
    (correctionalSection17Applies → rregopCredited + correctionalCredited ≤ 1)

/-- Section 21. Service credit for qualifying insured or substitute disability period. -/
def ordinaryInsuredServiceCredit (c : Context) (qualifyingInsuredOrSubstitutePeriod ordinaryCreditLimitOrException : Prop) : Prop :=
  c.sectionApplies "21" ∧
    (qualifyingInsuredOrSubstitutePeriod ∧ ordinaryCreditLimitOrException)

/-- Section 21.0.1. Insurer contribution duty for qualifying coverage up to prescribed date. -/
def longTermBasicInsurerContributions (c : Context) (coveredMandatoryBasicLongTermInsurance untilPrescribedDate insurerPaidPlan : Prop) : Prop :=
  c.sectionApplies "21.0.1" ∧
    (coveredMandatoryBasicLongTermInsurance ∧ untilPrescribedDate → insurerPaidPlan)

/-- Section 21.1. Selected additional participation and credit after two-year insurance period. -/
def extraYearAfterTwoYearInsurance (c : Context) (qualifyingTwoYearInsurance disabledAtEnd withinFollowingYear : Prop) : Prop :=
  c.sectionApplies "21.1" ∧
    (qualifyingTwoYearInsurance ∧ disabledAtEnd ∧ withinFollowingYear)

/-- Section 22. Up to 135 contribution-free days on covered leave beginning after 1988. -/
def maternityRelatedServiceCredit (c : Context) (qualifyingMaternityOrPregnancyLeave after1988 : Prop) (creditedDays : Rat) : Prop :=
  c.sectionApplies "22" ∧
    (qualifyingMaternityOrPregnancyLeave ∧ after1988 ∧ 0 ≤ creditedDays ∧ creditedDays ≤ 135)

/-- Section 23. Contribution condition on compensated sick leave unless 40 years credited. -/
def sickLeaveCreditContributions (c : Context) (fullyCompensatedByAccumulatedSickLeave credited contributionsPaid : Prop) (creditedYears : Rat) : Prop :=
  c.sectionApplies "23" ∧
    (fullyCompensatedByAccumulatedSickLeave ∧ credited → (contributionsPaid ∨ 40 ≤ creditedYears))

/-- Section 23.1. Harmonized service on 260-day basis with eligible days over 260. -/
def harmonized260DayService (c : Context) (adjustedEligibleDays service : Rat) (correctSalaryReferencePeriod : Prop) : Prop :=
  c.sectionApplies "23.1" ∧
    (correctSalaryReferencePeriod ∧ service = adjustedEligibleDays / 260)

/-- Section 23.2. Aggregate harmonized service for concurrent employment up to a credited year. -/
def concurrentHarmonizedServiceAggregate (c : Context) (creditYears sumOfEmploymentHarmonizedService harmonizedService : Rat) : Prop :=
  c.sectionApplies "23.2" ∧
    (creditYears ≤ 1 → harmonizedService = sumOfEmploymentHarmonizedService)

/-- Section 23.3. Scale harmonized service by ratio of coordinated to prior credited service. -/
def scaleHarmonizedServiceForOtherPlans (c : Context) (statutoryPlanCoordination : Prop) (ordinaryHarmonized creditedAfterCoordination serviceUnder19And20 adjusted : Rat) : Prop :=
  c.sectionApplies "23.3" ∧
    (statutoryPlanCoordination ∧ 0 < serviceUnder19And20 ∧ adjusted = ordinaryHarmonized * creditedAfterCoordination / serviceUnder19And20)

/-- Section 24. Unpaid absence redemption and post-2001 strict duration or share thresholds. -/
def unpaidAbsenceRedemptionThreshold (c : Context) (heldPensionableEmployment appliedWhileContributing absenceEndedAfter2001 partTime : Prop) (consecutiveDays : Nat) (partTimeWorkShare : Rat) : Prop :=
  c.sectionApplies "24" ∧
    (heldPensionableEmployment ∧ appliedWhileContributing ∧ (absenceEndedAfter2001 → ((¬ partTime ∧ 30 < consecutiveDays) ∨ (partTime ∧ 1 / 5 < partTimeWorkShare))))

/-- Section 24.0.1. Credit of eligible former Teachers or Civil Service service. -/
def priorTeachersOrCivilServiceAbsenceCredit (c : Context) (formerTeacherOrOfficer transferredToThisPlan specifiedElectionExcluded otherwiseCreditableAndConditionsMet : Prop) : Prop :=
  c.sectionApplies "24.0.1" ∧
    (formerTeacherOrOfficer ∧ transferredToThisPlan ∧ ¬ specifiedElectionExcluded ∧ otherwiseCreditableAndConditionsMet)

/-- Section 24.0.2. Management Personnel plan unpaid absence redemption threshold. -/
def managementPlanUnpaidAbsenceRedemption (c : Context) (unpaidAbsenceDuringManagementPlan applied partTime : Prop) (consecutiveDays : Nat) (partTimeWorkShare : Rat) : Prop :=
  c.sectionApplies "24.0.2" ∧
    (unpaidAbsenceDuringManagementPlan ∧ applied ∧ ((¬ partTime ∧ 30 < consecutiveDays) ∨ (partTime ∧ 1 / 5 < partTimeWorkShare)))

/-- Section 25. Ordinary redemption cost of 200 percent of prorated hypothetical contributions. -/
def ordinaryRedemptionCost (c : Context) (ordinaryRuleApplies : Prop) (adjustedHypotheticalContributions cost : Rat) : Prop :=
  c.sectionApplies "25" ∧
    (ordinaryRuleApplies ∧ cost = 2 * adjustedHypotheticalContributions)

/-- Section 25.1. Half of section 25 amount for qualifying family or protected absence. -/
def qualifyingFamilyLeaveRedemptionCost (c : Context) (qualifyingLeaveCondition : Prop) (ordinarySection25Amount cost : Rat) : Prop :=
  c.sectionApplies "25.1" ∧
    (qualifyingLeaveCondition ∧ cost = ordinarySection25Amount / 2)

/-- Section 26. Lump sum, established installments, or permitted sick leave use. -/
def unpaidAbsenceRedemptionPaymentModes (c : Context) (lumpSum approvedInstallments usesSickLeave permittedByEmploymentConditions : Prop) : Prop :=
  c.sectionApplies "26" ∧
    (lumpSum ∨ approvedInstallments ∨ (usesSickLeave ∧ permittedByEmploymentConditions))

/-- Section 27. At least thirty days of qualifying designated-association leave in 1979. -/
def historicalAssociationLeaveCredit (c : Context) (memberOfDesignatedAssociation withinJuneToNovember1979 regulatoryConditionsMet : Prop) (leaveDays : Nat) : Prop :=
  c.sectionApplies "27" ∧
    (memberOfDesignatedAssociation ∧ withinJuneToNovember1979 ∧ regulatoryConditionsMet ∧ 30 ≤ leaveDays)

/-- Section 28. Potential credit of recognized historic service following qualifying employment loss. -/
def restoreSpecifiedHistoricalTeachingService (c : Context) (coveredTeachingOrProfessionalEmployee recognizedSeniorityUnderAgreement1979To1985 qualifyingMarriageOrMaternitySeparation : Prop) : Prop :=
  c.sectionApplies "28" ∧
    (coveredTeachingOrProfessionalEmployee ∧ recognizedSeniorityUnderAgreement1979To1985 ∧ qualifyingMarriageOrMaternitySeparation)

/-- Section 28.1. Extends section 28 to covered supervisors subject to documented policy. -/
def extendHistoricalCreditToSupervisors (c : Context) (qualifyingSchoolSupervisor dismissalOrForcedResignation qualifyingGround underBylawOrWrittenPolicy : Prop) : Prop :=
  c.sectionApplies "28.1" ∧
    (qualifyingSchoolSupervisor ∧ dismissalOrForcedResignation ∧ qualifyingGround ∧ underBylawOrWrittenPolicy)

/-- Section 29. Ordinary Schedule II.1.1 withholding threshold above 35 percent of earnings maximum. -/
def ordinaryWithholdingThreshold (c : Context) (pensionableSalary adjustedMaximumPensionableEarnings : Rat) : Prop :=
  c.sectionApplies "29" ∧
    (35 * adjustedMaximumPensionableEarnings < 100 * pensionableSalary)

/-- Section 29.0.1. Hypothetical regular withholding on qualifying short or small-share unpaid absence. -/
def shortUnpaidAbsenceWithholding (c : Context) (unpaidAbsence partTime specialException : Prop) (consecutiveDays : Nat) (partTimeWorkShare hypotheticalDeduction amountWithheld : Rat) : Prop :=
  c.sectionApplies "29.0.1" ∧
    (unpaidAbsence ∧ ¬ specialException ∧ ((¬ partTime ∧ consecutiveDays ≤ 30) ∨ (partTime ∧ partTimeWorkShare ≤ 1 / 5)) ∧ amountWithheld = hypotheticalDeduction)

/-- Section 29.1. Insurer withholding for qualifying rehabilitation salary protection lump sum. -/
def insurerWithholdsRehabilitationSettlement (c : Context) (qualifiedMandatorySupplementaryPlan lumpBenefitForRehabilitationSalaryProtection exceptionUnder29 : Prop) (requiredDeduction insurerWithheld : Rat) : Prop :=
  c.sectionApplies "29.1" ∧
    (qualifiedMandatorySupplementaryPlan ∧ lumpBenefitForRehabilitationSalaryProtection ∧ ¬ exceptionUnder29 → insurerWithheld = requiredDeduction)

/-- Section 29.2. Contribution withholding equal to ordinary deduction on covered parental indemnity. -/
def parentalLeaveIndemnityWithholding (c : Context) (coveredLeaveIndemnity : Prop) (hypotheticalOrdinaryDeduction amountWithheld : Rat) : Prop :=
  c.sectionApplies "29.2" ∧
    (coveredLeaveIndemnity → amountWithheld = hypotheticalOrdinaryDeduction)

/-- Section 29.3. Recalculation for specified pensionable salary adjustments. -/
def recomputeWithholdingAfterSalaryAdjustment (c : Context) (salaryAdjustedUnderListedSection recomputedWithholding : Prop) : Prop :=
  c.sectionApplies "29.3" ∧
    (salaryAdjustedUnderListedSection → recomputedWithholding)

/-- Section 31. Concurrent employer match, except Schedule II.2 employers. -/
def ordinaryEmployerMatchingContribution (c : Context) (notScheduleII_2Employer remittedAtSameTime : Prop) (employeeContribution employerContribution : Rat) : Prop :=
  c.sectionApplies "31" ∧
    (notScheduleII_2Employer → remittedAtSameTime ∧ employerContribution = employeeContribution)

/-- Section 31.2. Insurer matches deductions with contemporaneous remittance. -/
def insurerMatchingContribution (c : Context) (coveredBy29_1 remittedAtSameTime : Prop) (employeeContribution insurerContribution : Rat) : Prop :=
  c.sectionApplies "31.2" ∧
    (coveredBy29_1 → remittedAtSameTime ∧ insurerContribution = employeeContribution)

/-- Section 31.3. Specified payments must be federal qualifying employer premiums. -/
def contributionQualificationAsPremium (c : Context) (amountUnderListedSection qualifyingFederalEmployerPremium : Prop) : Prop :=
  c.sectionApplies "31.3" ∧
    (amountUnderListedSection → qualifyingFederalEmployerPremium)

/-- Section 32. Minister determines capitalizable amounts for public undertakings or guarantees. -/
def ministerCapitalizationDetermination (c : Context) (yearAndPeriodPrescribed governmentUndertakingOrGuarantee ministerDeterminedCapitalizableAmount : Prop) : Prop :=
  c.sectionApplies "32" ∧
    (yearAndPeriodPrescribed ∧ governmentUndertakingOrGuarantee ∧ ministerDeterminedCapitalizableAmount)

/-- Section 33. Eligibility routes after cessation including reduced pension from age 55. -/
def accruedPensionEligibility (c : Context) (ceasedParticipation subjectToSection38 : Prop) (age serviceYears : Rat) : Prop :=
  c.sectionApplies "33" ∧
    (ceasedParticipation ∧ (61 ≤ age ∨ 35 ≤ serviceYears ∨ (60 ≤ age ∧ 90 ≤ age + serviceYears) ∨ (55 ≤ age ∧ subjectToSection38)))

/-- Section 34. Qualifying teacher pension at school-year end if eligible within two months afterward. -/
def teacherEndOfYearPension (c : Context) (qualifyingTeacher entitledByEndOfTwoMonthWindow : Prop) (schoolYearEnd grantDate : Nat) : Prop :=
  c.sectionApplies "34" ∧
    (qualifyingTeacher ∧ entitledByEndOfTwoMonthWindow ∧ grantDate = schoolYearEnd)

/-- Section 34.1. Historic versions of specified pension sections for pre-2010 cessation. -/
def pre2010PensionVersions (c : Context) (cessationDate applicableVersionDate : Nat) : Prop :=
  c.sectionApplies "34.1" ∧
    (cessationDate < 20100101 ∧ applicableVersionDate = cessationDate)

/-- Section 34.2. Two-percent accrual in pre- and post-1991 components, forty-year service maximum. -/
def post2009AnnualPension (c : Context) (ceasedAfter2009 : Prop) (pre1992Years laterYears uncappedAverage cappedAverage amount : Rat) : Prop :=
  c.sectionApplies "34.2" ∧
    (ceasedAfter2009 ∧ 0 ≤ pre1992Years ∧ 0 ≤ laterYears ∧ pre1992Years + laterYears ≤ 40 ∧ amount = (pre1992Years * uncappedAverage + laterYears * cappedAverage) / 50)

/-- Section 34.3. Weighted average of selected salaries using contributory periods totaling up to five years. -/
def weightedAveragePensionableSalary (c : Context) (validHighestSalarySelection : Prop) (weightedTotal periodTotal average : Rat) : Prop :=
  c.sectionApplies "34.3" ∧
    (validHighestSalarySelection ∧ 0 < periodTotal ∧ periodTotal ≤ 5 ∧ average = weightedTotal / periodTotal)

/-- Section 36.1.1. Selected uncapped pre-2010 annualized salary ratio. -/
def annualizePre2010PensionableSalary (c : Context) (pre2010 : Prop) (salary serviceExcludingSpecifiedCredits annualized : Rat) : Prop :=
  c.sectionApplies "36.1.1" ∧
    (pre2010 ∧ 0 < serviceExcludingSpecifiedCredits ∧ annualized = salary / serviceExcludingSpecifiedCredits)

/-- Section 36.1.2. Restore qualifying prior-period amounts after annualization step. -/
def restorePre2010SalaryAdjustment (c : Context) (qualifyingAdjustment : Prop) (annualizedBase restoredAmount annualizedAdjusted : Rat) : Prop :=
  c.sectionApplies "36.1.2" ∧
    (qualifyingAdjustment ∧ annualizedAdjusted = annualizedBase + restoredAmount)

/-- Section 36.1.3. Remove eligible add-on before weighting and restore it afterward. -/
def separateAddOnInWeightedSalary (c : Context) (annualizedWithAddOn addOn contributoryPeriod weighted : Rat) : Prop :=
  c.sectionApplies "36.1.3" ∧
    (weighted = (annualizedWithAddOn - addOn) * contributoryPeriod + addOn)

/-- Section 36.1.4. Pre-2010 contributory-period fraction for 200- or 260-day employment. -/
def pre2010ContributoryPeriod (c : Context) (pre2010 : Prop) (eligibleDays basis period : Rat) : Prop :=
  c.sectionApplies "36.1.4" ∧
    (pre2010 ∧ (basis = 200 ∨ basis = 260) ∧ 0 ≤ eligibleDays ∧ eligibleDays ≤ basis ∧ period = eligibleDays / basis)

/-- Section 36.1.5. Prior-plan data used for covered credited service absent statutory exception. -/
def useCreditedPriorPlanData (c : Context) (eligiblePriorPlanServiceCredited statutoryException priorPlanDataUsed : Prop) : Prop :=
  c.sectionApplies "36.1.5" ∧
    (eligiblePriorPlanServiceCredited ∧ ¬ statutoryException → priorPlanDataUsed)

/-- Section 36.1.6. Selected uncapped post-2009 annualization with attributed lump sum. -/
def annualizePost2009PensionableSalary (c : Context) (after2009 : Prop) (adjustedSalary attributedLumpSum harmonizedService annualized : Rat) : Prop :=
  c.sectionApplies "36.1.6" ∧
    (after2009 ∧ 0 < harmonizedService ∧ annualized = (adjustedSalary + attributedLumpSum) / harmonizedService)

/-- Section 36.1.7. Selected 260-day adjusted salary reference-period rule. -/
def adjustedSalary260Basis (c : Context) (basis260 relevantSalaryReferencePeriodVerified adjustedSalaryDerivedFromReferencePeriod : Prop) : Prop :=
  c.sectionApplies "36.1.7" ∧
    (basis260 ∧ relevantSalaryReferencePeriodVerified ∧ adjustedSalaryDerivedFromReferencePeriod)

/-- Section 36.1.8. Selected 200-day adjusted salary link to constituent school-year periods. -/
def adjustedSalary200Basis (c : Context) (basis200 calendarYearSchoolSalaryPartsVerified adjustedSalaryDerivedFromSchoolCalendarParts : Prop) : Prop :=
  c.sectionApplies "36.1.8" ∧
    (basis200 ∧ calendarYearSchoolSalaryPartsVerified ∧ adjustedSalaryDerivedFromSchoolCalendarParts)

/-- Section 36.1.9. For qualified paid union release on a 260-day basis,
designated-body salary is removed from adjusted salary and attributed as a lump sum. -/
def paidUnionReleaseAdjustedSalary (c : Context) (basis260 paidUnionRelease : Prop)
    (pensionableSalary designatedBodySalary adjustedSalary attributedLumpSum : Rat) : Prop :=
  c.sectionApplies "36.1.9" ∧ basis260 ∧ paidUnionRelease ∧
    adjustedSalary = pensionableSalary - designatedBodySalary ∧
    attributedLumpSum = designatedBodySalary

/-- Section 36.1.10. Aggregate adjusted salaries in qualifying concurrent roles with up to one credited year. -/
def sumAdjustedConcurrentSalaries (c : Context) (notGovernedBy36_1_11 concurrent : Prop) (totalCreditedService sumOfAdjustedSalaries adjusted : Rat) : Prop :=
  c.sectionApplies "36.1.10" ∧
    (notGovernedBy36_1_11 ∧ concurrent ∧ totalCreditedService ≤ 1 → adjusted = sumOfAdjustedSalaries)

/-- Section 36.1.11. Concurrent jobs deemed one for adjusted salary when basis and periods coincide. -/
def oneEmploymentForAdjustedSalary (c : Context) (concurrentSameEmployer sameRemunerationBasis identicalReferencePeriodsOrCalendars : Prop) : Prop :=
  c.sectionApplies "36.1.11" ∧
    (concurrentSameEmployer ∧ sameRemunerationBasis ∧ identicalReferencePeriodsOrCalendars)

/-- Section 36.1.12. Scale adjusted salary by coordinated credited-service ratio. -/
def coordinateAdjustedPensionableSalary (c : Context) (coordinationUnder20_1Or20_2 : Prop) (ordinaryAdjusted coordinatedCredit ordinaryCredit adjusted : Rat) : Prop :=
  c.sectionApplies "36.1.12" ∧
    (coordinationUnder20_1Or20_2 ∧ 0 < ordinaryCredit ∧ adjusted = ordinaryAdjusted * coordinatedCredit / ordinaryCredit)

/-- Section 36.1.13. Harmonized service for qualifying 200-day employment using school-year portions. -/
def harmonizeSchoolEmploymentService (c : Context) (basis200 usingRelevantSchoolYearParts reconcilesAdjustedSalary : Prop) : Prop :=
  c.sectionApplies "36.1.13" ∧
    (basis200 ∧ usingRelevantSchoolYearParts ∧ reconcilesAdjustedSalary)

/-- Section 36.1.14. Aggregate covered concurrent harmonized service up to one credited year. -/
def sumConcurrentHarmonizedService (c : Context) (notGovernedBy36_1_15 concurrent : Prop) (totalCreditedService aggregate harmonized : Rat) : Prop :=
  c.sectionApplies "36.1.14" ∧
    (notGovernedBy36_1_15 ∧ concurrent ∧ totalCreditedService ≤ 1 → harmonized = aggregate)

/-- Section 36.1.15. Deem concurrent jobs one for harmonized service when periods and bases align. -/
def oneEmploymentForHarmonizedService (c : Context) (concurrentSameEmployer sameBasis identicalSalaryReferencePeriodsOrSchoolCalendars : Prop) : Prop :=
  c.sectionApplies "36.1.15" ∧
    (concurrentSameEmployer ∧ sameBasis ∧ identicalSalaryReferencePeriodsOrSchoolCalendars)

/-- Section 36.1.16. Scale post-2009 harmonized service by coordinated share of ordinary credit. -/
def coordinatePost2009HarmonizedService (c : Context) (coordinationUnder20_1Or20_2 : Prop) (ordinaryHarmonized coordinatedCredit ordinaryCredit harmonized : Rat) : Prop :=
  c.sectionApplies "36.1.16" ∧
    (coordinationUnder20_1Or20_2 ∧ 0 < ordinaryCredit ∧ harmonized = ordinaryHarmonized * coordinatedCredit / ordinaryCredit)

/-- Section 36.1.17. Applicable-year contributory period is eligible days divided by 200 or 260. -/
def ordinaryContributoryPeriodFraction (c : Context) (eligibleContributoryDays salaryBasis period : Rat) : Prop :=
  c.sectionApplies "36.1.17" ∧
    ((salaryBasis = 200 ∨ salaryBasis = 260) ∧ 0 ≤ eligibleContributoryDays ∧ period = eligibleContributoryDays / salaryBasis)

/-- Section 36.1.18. Regulation may set contributory period method for concurrent employment. -/
def setConcurrentContributoryPeriodMethod (c : Context) (governmentRegulation simultaneousPensionableEmployment : Prop) : Prop :=
  c.sectionApplies "36.1.18" ∧
    (governmentRegulation ∧ simultaneousPensionableEmployment)

/-- Section 36.1.19. Excluded credit and periods in average salary for specified actuarial transfers. -/
def excludeActuarialTransfersFromAverage (c : Context) (coveredActuariallyEquivalentCreditOrTransfer includedForAverageSalary : Prop) : Prop :=
  c.sectionApplies "36.1.19" ∧
    (coveredActuariallyEquivalentCreditOrTransfer → ¬ includedForAverageSalary)

/-- Section 36.1.20. Distribute qualifying post-2006 lump sums to years concerned. -/
def allocatePost2006LumpSum (c : Context) (paidAfter2006 qualifiedPriorYearAdjustment allocatedToYearsItConcerns : Prop) : Prop :=
  c.sectionApplies "36.1.20" ∧
    (paidAfter2006 ∧ qualifiedPriorYearAdjustment → allocatedToYearsItConcerns)

/-- Section 37. Minimum $7,000 for first component average under section 34.2. -/
def uncappedAverageSalaryMinimum (c : Context) (averagePensionableSalary : Rat) : Prop :=
  c.sectionApplies "37" ∧
    (7000 ≤ averagePensionableSalary)

/-- Section 38. Permanent reduction of 0.5 percent per verified month. -/
def monthlyActuarialReduction (c : Context) (entitledUnderSection33ReducedRoute : Prop) (basePension eligibleMonths reduction : Rat) : Prop :=
  c.sectionApplies "38" ∧
    (entitledUnderSection33ReducedRoute ∧ 0 ≤ eligibleMonths ∧ reduction = basePension * eligibleMonths / 200)

/-- Section 39. Ordinary 0.7-percent coordination with 35-year and average earnings limits. -/
def ordinaryAge65CoordinationReduction (c : Context) (triggerReached noSection43_1Adjustment : Prop) (after1965Service averageSalary averageQppMaximum reduction : Rat) : Prop :=
  c.sectionApplies "39" ∧
    (triggerReached ∧ noSection43_1Adjustment ∧ 0 ≤ after1965Service ∧ reduction = (7 / 1000 : Rat) * (if after1965Service ≤ 35 then after1965Service else 35) * (if averageSalary ≤ averageQppMaximum then averageSalary else averageQppMaximum))

/-- Section 39.1. Federal Income Tax Act limits on computed pension amounts. -/
def federalPensionLimits (c : Context) (planAmountWithinAuthorizedFederalTaxLimits : Prop) : Prop :=
  c.sectionApplies "39.1" ∧
    (planAmountWithinAuthorizedFederalTaxLimits)

end QuebecLaw.GovernmentEmployeesRetirement.Provisions001To105
