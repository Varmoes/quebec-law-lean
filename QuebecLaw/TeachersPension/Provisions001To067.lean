import Std

namespace QuebecLaw.TeachersPension.Provisions001To067

/-- R-11, s. 1. -/
def initialTeacherCoverage (verifiedApplicableVersion : Prop)
    (coveredPosition scheduleOneInstitution : Prop) (appointmentDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredPosition ∧ scheduleOneInstitution ∧ appointmentDate < 19730701)

/-- R-11, s. 2. -/
def teacherRequiredByListedOrganization (verifiedApplicableVersion : Prop)
    (servicesRequiredByScheduleTwoOrganization regulatoryConditionsMet : Prop) : Prop :=
  verifiedApplicableVersion ∧ (servicesRequiredByScheduleTwoOrganization ∧ regulatoryConditionsMet)

/-- R-11, s. 2.1. -/
def teacherPensionableEmploymentScope (verifiedApplicableVersion : Prop)
    (coveredFullOrPartTimeEmployment qualifyingAbsenceOrLeaveOrInsurancePeriod : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredFullOrPartTimeEmployment ∨ qualifyingAbsenceOrLeaveOrInsurancePeriod)

/-- R-11, s. 2.1.1. -/
def ordinaryUnpaidAbsence (verifiedApplicableVersion : Prop)
    (allowedByEmploymentConditions employerAuthorized unpaid wouldOrCouldHaveWorked : Prop) : Prop :=
  verifiedApplicableVersion ∧ (allowedByEmploymentConditions ∧ employerAuthorized ∧ unpaid ∧ wouldOrCouldHaveWorked)

/-- R-11, s. 2.2. -/
def planParticipationBegins (verifiedApplicableVersion : Prop)
    (firstPensionableServiceDay participationStartDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (firstPensionableServiceDay = participationStartDay)

/-- R-11, s. 3. -/
def teacherPlanExclusions (verifiedApplicableVersion : Prop)
    (assemblyMember excludedByRegulation peaceOfficerPlan managementClass electedUnderR121 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (assemblyMember ∨ excludedByRegulation ∨ peaceOfficerPlan ∨ (managementClass ∧ ¬ electedUnderR121))

/-- R-11, s. 4. -/
def teacherAgeLimit (verifiedApplicableVersion : Prop)
    (yearOfSixtyNinthBirthday statusEndsOnDecember31OfThatYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (yearOfSixtyNinthBirthday → statusEndsOnDecember31OfThatYear)

/-- R-11, s. 5. -/
def teacherReturnWithin180Days (verifiedApplicableVersion : Prop)
    (qualifyingPensionableEmployment : Prop) (daysSinceCeasingCoverage : Nat) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingPensionableEmployment ∧ daysSinceCeasingCoverage ≤ 180)

/-- R-11, s. 5.0.1. -/
def formerAssemblyMemberElection (verifiedApplicableVersion : Prop)
    (previousCoverageEndedOnBecomingMember notPensionerUnderEitherPlan qualifyingPensionableEmployment noticeDelivered : Prop) (daysToEmployment daysAfter180DayPeriod : Nat) : Prop :=
  verifiedApplicableVersion ∧ (previousCoverageEndedOnBecomingMember ∧ notPensionerUnderEitherPlan ∧ qualifyingPensionableEmployment ∧ daysToEmployment ≤ 180 ∧ noticeDelivered ∧ daysAfter180DayPeriod ≤ 60)

/-- R-11, s. 6. -/
def laidOffTeacherServiceCredit (verifiedApplicableVersion : Prop)
    (surplusLayoff teachingThresholdMet appliedAndPaidWithinYearOfReturn : Prop) (monthsFromSchoolYearEndToReturn : Nat) : Prop :=
  verifiedApplicableVersion ∧ (surplusLayoff ∧ teachingThresholdMet ∧ appliedAndPaidWithinYearOfReturn ∧ monthsFromSchoolYearEndToReturn ≤ 30)

/-- R-11, s. 7. -/
def boardSchoolYear (verifiedApplicableVersion : Prop)
    (boardOrCentre : Prop) (startMonth startDay endMonth endDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (boardOrCentre → startMonth = 7 ∧ startDay = 1 ∧ endMonth = 6 ∧ endDay = 30)

/-- R-11, s. 8. -/
def pensionContinuationUniversityTransfer (verifiedApplicableVersion : Prop)
    (universityPositionInQuebec followedTransferFromGovernmentInstitution pensionCommitteeApproved : Prop) (acceptanceDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (universityPositionInQuebec ∧ followedTransferFromGovernmentInstitution ∧ pensionCommitteeApproved ∧ 19700701 ≤ acceptanceDate)

/-- R-11, s. 9. -/
def lieutenantGovernorStaffCoverage (verifiedApplicableVersion : Prop)
    (joinsLieutenantGovernorStaff : Prop) (daysSinceCoverageCeased : Nat) : Prop :=
  verifiedApplicableVersion ∧ (joinsLieutenantGovernorStaff ∧ daysSinceCoverageCeased ≤ 180)

/-- R-11, s. 9.0.1. -/
def qualifyingPoliticalStaffCoverage (verifiedApplicableVersion : Prop)
    (joinsQualifyingStaff entitledToReassignment appliedWithinYear : Prop) (daysSinceCoverageCeased : Nat) : Prop :=
  verifiedApplicableVersion ∧ (joinsQualifyingStaff ∧ daysSinceCoverageCeased ≤ 180 ∧ (entitledToReassignment ∨ appliedWithinYear))

/-- R-11, s. 10. -/
def teachersPlanAdministration (verifiedApplicableVersion : Prop)
    (retraiteQuebecAdministers : Prop) : Prop :=
  verifiedApplicableVersion ∧ (retraiteQuebecAdministers)

/-- R-11, s. 10.1. -/
def redemptionLumpSumProposalConditions (verifiedApplicableVersion : Prop)
    (acceptedBeforeExpiry lumpSumExigible lumpSumPaidBeforeExpiry : Prop) : Prop :=
  verifiedApplicableVersion ∧ (acceptedBeforeExpiry ∧ (lumpSumExigible → lumpSumPaidBeforeExpiry))

/-- R-11, s. 10.1.1. -/
def reviewSuspendsRedemptionAcceptance (verifiedApplicableVersion : Prop)
    (reviewRequestedWhileProposalValid finalDecisionMade mustAcceptOrPayBeforeDecision : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reviewRequestedWhileProposalValid → ¬ finalDecisionMade → ¬ mustAcceptOrPayBeforeDecision)

/-- R-11, s. 10.2. -/
def priorServiceRedemptionBenefitCap (verifiedApplicableVersion : Prop)
    (redeemedServiceBeforeJanuary1_1990 : Prop) (benefit definedBenefitLimit : Nat) : Prop :=
  verifiedApplicableVersion ∧ (redeemedServiceBeforeJanuary1_1990 → benefit ≤ definedBenefitLimit)

/-- R-11, s. 10.3. -/
def post1991AbsenceCreditLimits (verifiedApplicableVersion : Prop)
    (absenceAfterDecember31_1991 compliesWithLimitsByTypeAndInAggregate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (absenceAfterDecember31_1991 → compliesWithLimitsByTypeAndInAggregate)

/-- R-11, s. 11. -/
def excludeAdditionalBasicSalaryRemuneration (verifiedApplicableVersion : Prop)
    (additionalPay includedByRegulation countedInBasicSalary : Prop) : Prop :=
  verifiedApplicableVersion ∧ (additionalPay → ¬ includedByRegulation → ¬ countedInBasicSalary)

/-- R-11, s. 13. -/
def allocateSalaryAdjustmentLumpSum (verifiedApplicableVersion : Prop)
    (hasCreditedServiceInPaymentYear : Bool) (paymentYear lastPriorCreditedYear assignedYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (assignedYear = (if hasCreditedServiceInPaymentYear then paymentYear else lastPriorCreditedYear))

/-- R-11, s. 13.1. -/
def unionReleasePensionableSalary (verifiedApplicableVersion : Prop)
    (releasedWithPay designatedBodyEffectiveAndContributing : Prop) (employerSalary designatedBodySalary total : Nat) : Prop :=
  verifiedApplicableVersion ∧ (releasedWithPay ∧ designatedBodyEffectiveAndContributing ∧ total = employerSalary + designatedBodySalary)

/-- R-11, s. 14. -/
def pensionableSalaryFloor (verifiedApplicableVersion : Prop)
    (basicSalaryExcludingLaterAdjustment pensionableSalary : Nat) : Prop :=
  verifiedApplicableVersion ∧ (basicSalaryExcludingLaterAdjustment ≤ pensionableSalary)

/-- R-11, s. 14.1. -/
def salaryForUnpaidLeaveRedemption (verifiedApplicableVersion : Prop)
    (redeemedUnder21Or2101 regulatoryAlternativeApplies : Prop) (salaryIfNotAbsent pensionableSalary : Nat) : Prop :=
  verifiedApplicableVersion ∧ (redeemedUnder21Or2101 → ¬ regulatoryAlternativeApplies → pensionableSalary = salaryIfNotAbsent)

/-- R-11, s. 15. -/
def concurrentEmploymentSalaryAggregate (verifiedApplicableVersion : Prop)
    (concurrentQualifyingEmployments serviceNoMoreThanOneYear : Prop) (salaries : List Nat) (total : Nat) : Prop :=
  verifiedApplicableVersion ∧ (concurrentQualifyingEmployments ∧ serviceNoMoreThanOneYear ∧ total = salaries.sum)

/-- R-11, s. 15.1. -/
def fullServiceYearPensionableSalaryCap (verifiedApplicableVersion : Prop)
    (pensionableSalary requiredSalaryAtDefinedBenefitLimit : Nat) : Prop :=
  verifiedApplicableVersion ∧ (pensionableSalary ≤ requiredSalaryAtDefinedBenefitLimit)

/-- R-11, s. 15.2. -/
def salaryCapExcludedBefore1992 (verifiedApplicableVersion : Prop)
    (serviceYear : Nat) (includesSection151InSalaryReference : Prop) : Prop :=
  verifiedApplicableVersion ∧ (serviceYear < 1992 → ¬ includesSection151InSalaryReference)

/-- R-11, s. 16. -/
def ordinaryServiceCreditEligibility (verifiedApplicableVersion : Prop)
    (contributionsPaid notReimbursed otherwiseCredited : Prop) (creditedYearsAlready : Nat) : Prop :=
  verifiedApplicableVersion ∧ ((contributionsPaid ∧ notReimbursed) ∨ otherwiseCredited ∨ 40 ≤ creditedYearsAlready)

/-- R-11, s. 17. -/
def concurrentEmploymentServiceLimit (verifiedApplicableVersion : Prop)
    (creditedServiceUnits oneYearUnits : Nat) : Prop :=
  verifiedApplicableVersion ∧ (creditedServiceUnits ≤ oneYearUnits)

/-- R-11, s. 18. -/
def insuredAbsenceServiceCredit (verifiedApplicableVersion : Prop)
    (qualifyingSalaryInsuranceOrButForEntitlement grandfatheredLimitException : Prop) (creditedYears : Nat) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingSalaryInsuranceOrButForEntitlement ∧ (grandfatheredLimitException ∨ creditedYears ≤ 3))

/-- R-11, s. 18.1. -/
def postInsuranceContinuationYear (verifiedApplicableVersion : Prop)
    (twoYearMaximum disabledOnLastCoveredDay noPensionableEmploymentInFollowingYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (twoYearMaximum ∧ disabledOnLastCoveredDay ∧ noPensionableEmploymentInFollowingYear)

/-- R-11, s. 19. -/
def post1988MaternityCreditCap (verifiedApplicableVersion : Prop)
    (leaveStartedAfterDecember31_1988 : Prop) (creditedDays : Nat) : Prop :=
  verifiedApplicableVersion ∧ (leaveStartedAfterDecember31_1988 ∧ creditedDays ≤ 135)

/-- R-11, s. 20. -/
def sickLeaveCompensationServiceCredit (verifiedApplicableVersion : Prop)
    (fullyCompensatedFromAccumulatedSickLeave contributionsPaid : Prop) (alreadyCreditedYears : Nat) : Prop :=
  verifiedApplicableVersion ∧ (fullyCompensatedFromAccumulatedSickLeave ∧ (contributionsPaid ∨ 40 ≤ alreadyCreditedYears))

/-- R-11, s. 21. -/
def ordinaryUnpaidAbsenceRedemptionThreshold (verifiedApplicableVersion : Prop)
    (duringPensionableEmployment applied partTime : Prop) (consecutiveDays partTimePercent : Nat) : Prop :=
  verifiedApplicableVersion ∧ (duringPensionableEmployment ∧ applied ∧ ((partTime ∧ 20 < partTimePercent) ∨ (¬ partTime ∧ 30 < consecutiveDays)))

/-- R-11, s. 21.0.1. -/
def historicalUnpaidAbsenceRedemptionWindow (verifiedApplicableVersion : Prop)
    (specializedStudies : Prop) (absenceStart absenceEnd : Nat) : Prop :=
  verifiedApplicableVersion ∧ ((specializedStudies ∧ 19650701 ≤ absenceStart ∧ absenceEnd < 19730701) ∨ (19700716 ≤ absenceStart ∧ absenceStart < 20020101))

/-- R-11, s. 21.1. -/
def transferredOfficerServiceRedemption (verifiedApplicableVersion : Prop)
    (leftCivilServicePlan joinedTeachersPlan satisfiesR12Section661 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (leftCivilServicePlan ∧ joinedTeachersPlan ∧ satisfiesR12Section661)

/-- R-11, s. 22. -/
def ordinaryAbsenceRedemptionCost (verifiedApplicableVersion : Prop)
    (receivedWithinSixMonths : Prop) (counterfactualContribution redemptionCost : Nat) : Prop :=
  verifiedApplicableVersion ∧ (receivedWithinSixMonths → redemptionCost = counterfactualContribution)

/-- R-11, s. 23. -/
def recognizedMarriageOrMaternityService (verifiedApplicableVersion : Prop)
    (recognizedForSeniorityUnder1979To1985Agreement forcedResignationOrDismissalForMarriageOrMaternity qualifyingTeacher : Prop) : Prop :=
  verifiedApplicableVersion ∧ (recognizedForSeniorityUnder1979To1985Agreement ∧ forcedResignationOrDismissalForMarriageOrMaternity ∧ qualifyingTeacher)

/-- R-11, s. 23.1. -/
def supervisoryTeacherCreditScope (verifiedApplicableVersion : Prop)
    (coveredSupervisor dismissalOrForcedResignationForMarriageOrMaternity pursuantToWrittenBoardPolicyOrBylaw : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredSupervisor ∧ dismissalOrForcedResignationForMarriageOrMaternity ∧ pursuantToWrittenBoardPolicyOrBylaw)

/-- R-11, s. 24. -/
def civilServiceCreditTransfer (verifiedApplicableVersion : Prop)
    (priorContributionsNotRefunded notCivilServicePensioner noContraryWrittenNotice : Prop) : Prop :=
  verifiedApplicableVersion ∧ (priorContributionsNotRefunded ∧ notCivilServicePensioner ∧ noContraryWrittenNotice)

/-- R-11, s. 25. -/
def assemblyServiceRedemptionEligibility (verifiedApplicableVersion : Prop)
    (serviceUnderPre1992AssemblyPlan contributionsRefunded redeemedElsewhere : Prop) : Prop :=
  verifiedApplicableVersion ∧ (serviceUnderPre1992AssemblyPlan ∧ contributionsRefunded ∧ ¬ redeemedElsewhere)

/-- R-11, s. 26. -/
def assemblyServiceRedemptionInstalments (verifiedApplicableVersion : Prop)
    (redeemedYears instalmentYears : Nat) (equalConsecutiveAnnualInstalments : Prop) : Prop :=
  verifiedApplicableVersion ∧ (2 ≤ redeemedYears ∧ instalmentYears ≤ 5 ∧ equalConsecutiveAnnualInstalments)

/-- R-11, s. 27. -/
def outsideAuthorityServiceCredit (verifiedApplicableVersion : Prop)
    (noTransferAgreement appliedBeforeTeachingPeriodEnds paidDoubleContributions resumedQualifyingEmploymentOrStatutoryException : Prop) (teachingYears : Nat) : Prop :=
  verifiedApplicableVersion ∧ (noTransferAgreement ∧ appliedBeforeTeachingPeriodEnds ∧ paidDoubleContributions ∧ resumedQualifyingEmploymentOrStatutoryException ∧ teachingYears ≤ 5)

/-- R-11, s. 28. -/
def priorEducationPensionCredit (verifiedApplicableVersion : Prop)
    (creditEntitledJuly1_1965 contributionsRefunded : Prop) : Prop :=
  verifiedApplicableVersion ∧ (creditEntitledJuly1_1965 ∧ ¬ contributionsRefunded)

/-- R-11, s. 28.0.1. -/
def reducedPensionServiceRedemption (verifiedApplicableVersion : Prop)
    (creditedServiceReduced eligibleWhenParticipationCeased : Prop) (daysAfterReductionDecision requestedUnits reductionUnits : Nat) : Prop :=
  verifiedApplicableVersion ∧ (creditedServiceReduced ∧ eligibleWhenParticipationCeased ∧ daysAfterReductionDecision ≤ 180 ∧ requestedUnits ≤ reductionUnits)

/-- R-11, s. 28.1. -/
def historicalMaternityServiceCreditCeilings (verifiedApplicableVersion : Prop)
    (coveredHistoricalPeriod earlierStatutoryPeriod meets95PercentCompletion : Prop) (creditedDays : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredHistoricalPeriod ∧ (earlierStatutoryPeriod → meets95PercentCompletion ∧ creditedDays ≤ 90) ∧ (¬ earlierStatutoryPeriod → creditedDays ≤ 120))

/-- R-11, s. 28.2. -/
def specialMaternityPensionIndexationAmount (verifiedApplicableVersion : Prop)
    (pensionIndexRateBasisPoints excessBasisPoints : Nat) : Prop :=
  verifiedApplicableVersion ∧ (excessBasisPoints = pensionIndexRateBasisPoints - 300)

/-- R-11, s. 28.3. -/
def historicMarriagePregnancyAdoptionCredit (verifiedApplicableVersion : Prop)
    (eligibleParticipationCessation refundsForEarlierTeaching qualifyingEventWithinStatutoryWindow : Prop) : Prop :=
  verifiedApplicableVersion ∧ (eligibleParticipationCessation ∧ refundsForEarlierTeaching ∧ qualifyingEventWithinStatutoryWindow)

/-- R-11, s. 28.4. -/
def historicRedemptionCostIndexation (verifiedApplicableVersion : Prop)
    (adjustedDecember31 atRateInScheduleSixOfR10 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (adjustedDecember31 ∧ atRateInScheduleSixOfR10)

/-- R-11, s. 28.5. -/
def historicalRedemptionSpecialIndexation (verifiedApplicableVersion : Prop)
    (serviceUnder283 neededForFortyYearMaximum : Prop) (pensionIndexRateBasisPoints excessBasisPoints : Nat) : Prop :=
  verifiedApplicableVersion ∧ (serviceUnder283 ∧ neededForFortyYearMaximum ∧ excessBasisPoints = pensionIndexRateBasisPoints - 300)

/-- R-11, s. 28.5.1. -/
def initialPhasedRetirementAgreement (verifiedApplicableVersion : Prop)
    (notCasual neverUsedDivision agreementAndRetirementAtEnd : Prop) (years workPercent : Nat) : Prop :=
  verifiedApplicableVersion ∧ (notCasual ∧ neverUsedDivision ∧ agreementAndRetirementAtEnd ∧ 1 ≤ years ∧ years ≤ 5 ∧ 40 ≤ workPercent ∧ workPercent < 100)

/-- R-11, s. 28.5.2. -/
def phasedRetirementContributionDeduction (verifiedApplicableVersion : Prop)
    (ordinaryDeduction actualDeduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (actualDeduction = ordinaryDeduction)

/-- R-11, s. 28.5.3. -/
def phasedRetirementCreditPreservation (verifiedApplicableVersion : Prop)
    (wouldHaveCredited actualCredit : Nat) : Prop :=
  verifiedApplicableVersion ∧ (actualCredit = wouldHaveCredited)

/-- R-11, s. 28.5.4. -/
def invalidPhasedRetirementAgreementTreatment (verifiedApplicableVersion : Prop)
    (regulatoryNullityOrTermination figuresDeterminedUnderRegulation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (regulatoryNullityOrTermination → figuresDeterminedUnderRegulation)

/-- R-11, s. 28.5.5. -/
def phasedRetirementRegulationRetroactivity (verifiedApplicableVersion : Prop)
    (monthsBeforeAdoption : Nat) : Prop :=
  verifiedApplicableVersion ∧ (monthsBeforeAdoption ≤ 12)

/-- R-11, s. 28.5.6. -/
def paidTraineeServiceApplicationCutoff (verifiedApplicableVersion : Prop)
    (qualifiedPastPaidTraineeService : Prop) (receiptDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (qualifiedPastPaidTraineeService ∧ receiptDate < 20110701)

/-- R-11, s. 28.5.7. -/
def paidTraineeServiceForEligibilityOnly (verifiedApplicableVersion : Prop)
    (creditUnderDivision addedForEligibility appliesToAmount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (creditUnderDivision → addedForEligibility ∧ ¬ appliesToAmount)

/-- R-11, s. 28.5.8. -/
def paidTraineeCreditIncorporation (verifiedApplicableVersion : Prop)
    (s88OrS90To93OrS95ParagraphTwo appliesWithModifications : Prop) : Prop :=
  verifiedApplicableVersion ∧ (s88OrS90To93OrS95ParagraphTwo → appliesWithModifications)

end QuebecLaw.TeachersPension.Provisions001To067
