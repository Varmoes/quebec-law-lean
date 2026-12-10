namespace QuebecLaw.CivilServiceSuperannuation.Provisions185To274

/-- Verify the applicable edition, any transition, and applicable supplementary rules. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- R-12, s. 96. Prior Québec service credit subject to application, notice and payment. -/
def priorQuebecServiceCredit (law : Applicability)
    (officerSubjectToAct coveredServiceBeforeApplication electionAndTimelyNotice paymentConditionsMet : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (officerSubjectToAct ∧ coveredServiceBeforeApplication ∧ electionAndTimelyNotice ∧ paymentConditionsMet)

/-- R-12, s. 97. Surviving spouse can give the §96 notice when officer dies before deadline. -/
def spousePriorServiceNotice (law : Applicability)
    (officerDiesBefore96NoticeDeadline spouseProvidesRequiredNotice : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (officerDiesBefore96NoticeDeadline ∧ spouseProvidesRequiredNotice)

/-- R-12, s. 99. Eight-year service and §69 contribution conditions for covered government transfer. -/
def governmentTransferContinuesOfficerStatus (law : Applicability)
    (completedYears : Nat)
    (acceptedOutsidePlanGovernmentOffice section69ContributionPaid : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (8 ≤ completedYears ∧ acceptedOutsidePlanGovernmentOffice ∧ section69ContributionPaid)

/-- R-12, s. 99.1. Continued participation after designated institution transfer on request and government authorization. -/
def designatedInstitutionContinuedParticipation (law : Applicability)
    (coveredStateAdministratorOrAgencyHead designatedInstitutionQualifiedPosition requested continuationAuthorizedWithConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredStateAdministratorOrAgencyHead ∧ designatedInstitutionQualifiedPosition ∧ requested ∧ continuationAuthorizedWithConditions)

/-- R-12, s. 99.2. Continued participation for named August 9, 1981 transfer class. -/
def ciaqTransferContinuation (law : Applicability)
    (coveredAgricultureOfficer becameFullTimeCiaqMemberOrEmployeeOn19810809 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredAgricultureOfficer ∧ becameFullTimeCiaqMemberOrEmployeeOn19810809)

/-- R-12, s. 99.3. Continued participation for qualifying Vaudreuil employees. -/
def vaudreuilTransferContinuation (law : Applicability)
    (villeDeVaudreuilEmployee experimentalStationEmployeeOn19810531 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (villeDeVaudreuilEmployee ∧ experimentalStationEmployeeOn19810531)

/-- R-12, s. 99.4. Continued membership after specified education-network transfer. -/
def educationDataNetworkTransferContinuation (law : Applicability)
    (educationPublicServant transferredUnder1984Agreement becameNetworkCompanyEmployee : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (educationPublicServant ∧ transferredUnder1984Agreement ∧ becameNetworkCompanyEmployee)

/-- R-12, s. 99.4.1. Continued membership for named pre-1991 forest company transfer. -/
def forestCompanyTransferContinuation (law : Applicability)
    (officer becameNamedCompanyEmployeeBefore1991 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (officer ∧ becameNamedCompanyEmployeeBefore1991)

/-- R-12, s. 99.5. 90/120 contributory-day caps for classified leave cohorts without contributions. -/
def maternityLeaveCreditCap (law : Applicability)
    (historicalLeaveWindow : Bool)
    (classifiedEligibilityAndContributionWindows : Prop)
    (contributoryDays : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (classifiedEligibilityAndContributionWindows ∧ contributoryDays ≤ (if historicalLeaveWindow then 90 else 120))

/-- R-12, s. 99.6. Positive excess of index growth over three percentage points for qualifying maternity-service component. -/
def maternityServicePensionIndexRate (law : Applicability)
    (qualifiedPartOfPensionWithinServiceLimit : Prop)
    (indexIncreaseBasisPoints pensionIncreaseBasisPoints : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedPartOfPensionWithinServiceLimit ∧ pensionIncreaseBasisPoints = indexIncreaseBasisPoints - 300)

/-- R-12, s. 99.7. Historical teaching credit eligibility after cessation for named reason with timing and refund. -/
def historicalTeachingCreditGate (law : Applicability)
    (eligibleTeacherOrEducationPlanMember stoppedForQualifiedMarriagePregnancyOrAdoption refundedTeachingServiceBefore1968 qualifyingEventWithinStatutoryWindow : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleTeacherOrEducationPlanMember ∧ stoppedForQualifiedMarriagePregnancyOrAdoption ∧ refundedTeachingServiceBefore1968 ∧ qualifyingEventWithinStatutoryWindow)

/-- R-12, s. 99.8. Annual adjustment to §99.7 base on December 31 under R-10 Schedule VI. -/
def annualTeachingCreditBaseAdjustment (law : Applicability)
    (atDecember31 appliedScheduleVIInterestRateInForce : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (atDecember31 ∧ appliedScheduleVIInterestRateInForce)

/-- R-12, s. 99.9. Positive excess over three percentage points for eligible credited service. -/
def redeemedTeachingServiceIndexation (law : Applicability)
    (withinFortyYearServiceCap : Prop)
    (indexIncreaseBasisPoints pensionIncreaseBasisPoints : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (withinFortyYearServiceCap ∧ pensionIncreaseBasisPoints = indexIncreaseBasisPoints - 300)

/-- R-12, s. 99.9.1. Ordinary one-to-five-year phased retirement with reduced work at least forty percent and eligibility verification. -/
def phasedRetirementOrdinaryAgreement (law : Applicability)
    (notSeasonalOrCasual firstUse agreedRetirementAtEnd priorEligibilityEstimateRequested : Prop)
    (durationYears workPercentage : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (notSeasonalOrCasual ∧ firstUse ∧ agreedRetirementAtEnd ∧ priorEligibilityEstimateRequested ∧ 1 ≤ durationYears ∧ durationYears ≤ 5 ∧ 40 ≤ workPercentage ∧ workPercentage < 100)

/-- R-12, s. 99.9.2. Pensionable salary deduction remains at counterfactual normal level. -/
def phasedRetirementDeduction (law : Applicability)
    (ordinaryHypotheticalDeduction actualDeduction : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (ordinaryHypotheticalDeduction = actualDeduction)

/-- R-12, s. 99.9.3. Use salary the officer would have received absent agreement. -/
def phasedRetirementPensionSalary (law : Applicability)
    (notionalSalaryWithoutAgreement pensionSalaryForAgreementPeriod : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (notionalSalaryWithoutAgreement = pensionSalaryForAgreementPeriod)

/-- R-12, s. 99.9.4. Regulated effects of nullity or termination on plan records. -/
def phasedRetirementTerminationRule (law : Applicability)
    (qualifiedNullityOrTerminationCause salaryAnnualizationServiceAndContributionsFollowRegulation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedNullityOrTerminationCause ∧ salaryAnnualizationServiceAndContributionsFollowRegulation)

/-- R-12, s. 99.9.5. Regulation may have up to twelve months' retroactivity. -/
def phasedRetirementRegulationRetroactivity (law : Applicability)
    (monthsBeforeAdoption : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (monthsBeforeAdoption ≤ 12)

/-- R-12, s. 99.10. Age 62 up to 65 and ten years in plan or qualified 1989 commencement, subject to exclusions. -/
def historicalSupplementEligibility (law : Applicability)
    (divisionIIMember transitionalPensionStart usesExcludedR10EarlyRetirementMeasure : Prop)
    (age creditedYears : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ usesExcludedR10EarlyRetirementMeasure ∧ ((divisionIIMember ∧ 62 ≤ age ∧ age < 65 ∧ 10 ≤ creditedYears) ∨ transitionalPensionStart))

/-- R-12, s. 99.11. Lesser of pension amounts attributable to age gap to 65 and service gap to 35 years. -/
def historicalSupplementFirstBranchAmount (law : Applicability)
    (ageGapPensionAmount serviceGapPensionAmount supplement : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (supplement = min ageGapPensionAmount serviceGapPensionAmount)

/-- R-12, s. 99.12. July 1, 1991 entitlement cutoff and continuation tied to QPP adjustment. -/
def historicalQppSupplementCutoff (law : Applicability)
    (verifiedBeginsByJuly1_1991 stillEntitledToQppAdjustment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (verifiedBeginsByJuly1_1991 ∧ stillEntitledToQppAdjustment)

/-- R-12, s. 99.13. R-10 Title IV Chapter IV limited to annual Old Age Security pension regardless of agreement. -/
def oldAgeSecurityRelatedMeasure (law : Applicability)
    (coveredRetiringOfficerOrHistoricalPensioner sectionApplies onlyAnnualOldAgeSecurityAmount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredRetiringOfficerOrHistoricalPensioner ∧ sectionApplies ∧ onlyAnnualOldAgeSecurityAmount)

/-- R-12, s. 99.14. Positive excess over three percentage points for annual indexation. -/
def historicalSupplementAnnualIndexation (law : Applicability)
    (annualIndexIncreaseBasisPoints applicableIncreaseBasisPoints : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (applicableIncreaseBasisPoints = annualIndexIncreaseBasisPoints - 300)

/-- R-12, s. 99.15. Division II pension plus specified supplement capped at 70% of average pensionable salary. -/
def supplementedPensionCeiling (law : Applicability)
    (basePension supplement averagePensionableSalary : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (100 * (basePension + supplement) ≤ 70 * averagePensionableSalary)

/-- R-12, s. 99.17. Survivor computation excludes §99.11 additions on pre-payability death. -/
def survivorPensionExcludesSupplement (law : Applicability)
    (officerDiedBeforePensionPayable recipientUnder76Or78 supplementsOmitted : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (officerDiedBeforePensionPayable ∧ recipientUnder76Or78 ∧ supplementsOmitted)

/-- R-12, s. 99.17.1. Received-before deadline and classified paid trainee service. -/
def pastPaidTraineeCreditGate (law : Applicability)
    (applicationReceivedBeforeJuly1_2011 qualifiedPaidTraineeService : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (applicationReceivedBeforeJuly1_2011 ∧ qualifiedPaidTraineeService)

/-- R-12, s. 99.17.2. Credit added solely for pension eligibility. -/
def traineeCreditEligibilityOnly (law : Applicability)
    (traineeCredit addedTo58ServiceOnlyForEligibility : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (traineeCredit ∧ addedTo58ServiceOnlyForEligibility)

/-- R-12, s. 99.17.3. Applies adapted R-10 redemption provisions to trainee credit. -/
def traineeCreditImportedRedemptionRules (law : Applicability)
    (correctHistoricalR10Reference necessaryModificationsApplied : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (correctHistoricalR10Reference ∧ necessaryModificationsApplied)

/-- R-12, s. 99.17.4. Tariff-based payment remitted to consolidated revenue. -/
def traineeCreditPayment (law : Applicability)
    (costFromR10Section95Tariff paidIntoConsolidatedRevenueFund : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (costFromR10Section95Tariff ∧ paidIntoConsolidatedRevenueFund)

/-- R-12, s. 99.17.5. Trainee credit included in survivor eligibility despite unpaid installments. -/
def traineeCreditForSpouseEligibility (law : Applicability)
    (officerDied spousePensionEligibilityDeterminedWithTraineeCredit : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (officerDied ∧ spousePensionEligibilityDeterminedWithTraineeCredit)

/-- R-12, s. 99.17.6. R-10 §§73.1–73.7 apply with substituted references. -/
def traineeCreditImportedPartitionRules (law : Applicability)
    (sectionTenths : Nat)
    (traineeCreditAcquired correspondingReferencesSubstituted : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (traineeCreditAcquired ∧ 731 ≤ sectionTenths ∧ sectionTenths ≤ 737 ∧ correspondingReferencesSubstituted)

/-- R-12, s. 99.17.7. Historical management plan transferee's trainee credit paid under R-12. -/
def traineeCreditManagementPlanTransfer (law : Applicability)
    (coveredTransferToManagementPlan creditPaidUnderThisAct : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredTransferToManagementPlan ∧ creditPaidUnderThisAct)

/-- R-12, s. 99.18. Subdivision 3 sunset June 30, 1991 with prior-beneficiary preservation. -/
def historicalSupplementSavings (law : Applicability)
    (personAlreadyAvailedSelfOfMeasure : Prop)
    (beforeSubdivisionSunset : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (personAlreadyAvailedSelfOfMeasure ∨ beforeSubdivisionSunset)

/-- R-12, s. 99.22. Initial 1997 temporary retirement eligibility and dates. -/
def temporaryRetirementOrdinaryEligibility (law : Applicability)
    (applicationReceivedByJuly11_1997 noExcludedRetirementMeasure qualifyingAgreementStatus retiredAndCeasedCoverageBeforeJuly3_1997 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (applicationReceivedByJuly11_1997 ∧ noExcludedRetirementMeasure ∧ qualifyingAgreementStatus ∧ retiredAndCeasedCoverageBeforeJuly3_1997)

/-- R-12, s. 99.23. Ordinary or later benefit-estimate deadline for qualifying officer. -/
def temporaryRetirementExtendedDeadline (law : Applicability)
    (qualifiedUnder99_22Paragraphs1And2 eligibleBeforeJuly2_1997 : Prop)
    (ordinaryDeadline estimateBasedDeadline : Nat)
    (qualifyingTimelyEstimateRequest : Bool)
    (actualDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedUnder99_22Paragraphs1And2 ∧ eligibleBeforeJuly2_1997 ∧ actualDate ≤ (if qualifyingTimelyEstimateRequest then max ordinaryDeadline estimateBasedDeadline else ordinaryDeadline))

/-- R-12, s. 99.24. July 2, 1997 sunset with savings and qualifications. -/
def temporaryRetirementSunset (law : Applicability)
    (priorBeneficiary : Prop)
    (byJuly2_1997 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (priorBeneficiary ∨ byJuly2_1997)

/-- R-12, s. 99.25. Temporary four-branch pension rules including 80-point and disability tests. -/
def temporaryRetirementPensionEligibility (law : Applicability)
    (participatingAtRetirement disabledFromRegularFunctions : Prop)
    (age serviceYears : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (participatingAtRetirement ∧ ((50 ≤ age ∧ 80 ≤ age + serviceYears) ∨ 60 ≤ age ∨ disabledFromRegularFunctions ∨ (50 ≤ age ∧ 10 ≤ serviceYears)))

/-- R-12, s. 99.26. Lifetime reduction of a quarter-percent per month to nearest unreduced date. -/
def temporaryRetirementMonthlyReduction (law : Applicability)
    (section99_25FourthBranch : Prop)
    (monthsToNearestUnreducedDate rateBasisPoints : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (section99_25FourthBranch ∧ rateBasisPoints = 25 * monthsToNearestUnreducedDate)

/-- R-12, s. 99.27. Survivor pension includes deemed retirement on death for eligible officer. -/
def temporaryRetirementSurvivorComputation (law : Applicability)
    (eligibleOfficerDiedBeforeMeasuresCeased pensionAsIfRetiredOnDeath : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleOfficerDiedBeforeMeasuresCeased ∧ pensionAsIfRetiredOnDeath)

/-- R-12, s. 99.28. Historical valuation request by statutory date for qualified additional costs. -/
def temporaryRetirementActuarialValuation (law : Applicability)
    (committeeRequestedValuation byOct31_1998 designatedActuariesAndCoveredCommitments : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (committeeRequestedValuation ∧ byOct31_1998 ∧ designatedActuariesAndCoveredCommitments)

/-- R-12, s. 100. Officer defined for additional pension division by scope. -/
def additionalPensionOfficerDefinition (law : Applicability)
    (personToWhomDivisionApplies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (personToWhomDivisionApplies)

/-- R-12, s. 101. Additional pension division applies if Division II first applicable after dated cutoff. -/
def additionalPensionDivisionScope (law : Applicability)
    (divisionIIBecameApplicableAfterDec8_1960 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (divisionIIBecameApplicableAfterDec8_1960)

/-- R-12, s. 102. Prior membership amount transferable within one year. -/
def additionalPensionContributionTransfer (law : Applicability)
    (withinOneYearAfterDivisionApplication eligiblePriorMembershipAmount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (withinOneYearAfterDivisionApplication ∧ eligiblePriorMembershipAmount)

/-- R-12, s. 104. Exact Schedule VI base multiplier per $1,000 transferred. -/
def scheduleVIAdditionalPensionBase (law : Applicability)
    (factorCents transferredCents basePensionCents : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (100000 * basePensionCents = factorCents * transferredCents)

/-- R-12, s. 105. Imports §68 and §§74–80 for additional pension. -/
def additionalPensionImportedRules (law : Applicability)
    (sectionNumber : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (sectionNumber = 68 ∨ (74 ≤ sectionNumber ∧ sectionNumber ≤ 80))

/-- R-12, s. 106. Refund qualifying separation unless elected additional deferred pension before refund. -/
def additionalPensionTransferReimbursement (law : Applicability)
    (qualifiedResignationDismissalOrAbolition beforeNondeferredPensionPayable deferredElectionMadeBeforeRefund : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedResignationDismissalOrAbolition ∧ beforeNondeferredPensionPayable ∧ ¬ deferredElectionMadeBeforeRefund)

/-- R-12, s. 107. Transfer refund where death precedes payout and no survivor entitlement. -/
def transferredContributionRefundOnDeath (law : Applicability)
    (diedBeforeAdditionalPensionPayable noAdditionalPensionForSpouseOrChildren : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (diedBeforeAdditionalPensionPayable ∧ noAdditionalPensionForSpouseOrChildren)

/-- R-12, s. 108. Only named cases permit refund. -/
def additionalPensionRefundExclusivity (law : Applicability)
    (caseUnder106Or107 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (caseUnder106Or107)

/-- R-12, s. 108.1. Officer/former officer and spouse entitled to valuation statement in qualifying proceeding. -/
def retirementBenefitsPartitionStatement (law : Applicability)
    (qualifyingProceedingStarted prescribedApplicationToRetraiteQuebec : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingProceedingStarted ∧ prescribedApplicationToRetraiteQuebec)

/-- R-12, s. 108.1.1. Agreement within 12 months of separation, qualifying relationship and no more than half to spouse. -/
def deFactoSpousePartitionAgreement (law : Applicability)
    (neitherMarriedNorInCivilUnionAtCessation threeYearPublicConjugalRelationship qualifyingOneYearRelationshipWithChild : Prop)
    (monthsSinceCessation spousePercentage : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (neitherMarriedNorInCivilUnionAtCessation ∧ (threeYearPublicConjugalRelationship ∨ qualifyingOneYearRelationshipWithChild) ∧ monthsSinceCessation ≤ 12 ∧ spousePercentage ≤ 50)

/-- R-12, s. 108.2. Regulated assessment on applicable cohabitation end, proceeding institution or notarized civil-union settlement date. -/
def partitionEvaluationStartDate (law : Applicability)
    (dateIsApplicableCohabitationEndFilingOrNotarizedCivilUnionSettlementDate prescribedActuarialAndBenefitRules : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (dateIsApplicableCohabitationEndFilingOrNotarizedCivilUnionSettlementDate ∧ prescribedActuarialAndBenefitRules)

/-- R-12, s. 108.3. Retraite Québec pays spouse award on application. -/
def partitionAwardPayment (law : Applicability)
    (prescribedApplicationToRetraiteQuebec amountsAwardedToSpouse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (prescribedApplicationToRetraiteQuebec ∧ amountsAwardedToSpouse)

/-- R-12, s. 108.4. Protected from alienation and seizure. -/
def partitionAwardProtection (law : Applicability)
    (paymentToSpouseYieldedInterestOrResultingBenefit : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (paymentToSpouseYieldedInterestOrResultingBenefit)

/-- R-12, s. 108.5. Reduce post-award pension/plan amounts including §§10 and 65. -/
def benefitsReducedAfterPartition (law : Applicability)
    (spouseAwardPaid allRelevantMemberAmountsReducedUnderRegulatedMethods : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (spouseAwardPaid ∧ allRelevantMemberAmountsReducedUnderRegulatedMethods)

/-- R-12, s. 108.6. Qualified partition extinguishes spousal claims subject to resumed cohabitation. -/
def partitionExtinguishesOtherSpouseClaims (law : Applicability)
    (equivalentBenefitsIncludedInPartitionAfterSeparation spousesResumedCohabitation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (equivalentBenefitsIncludedInPartitionAfterSeparation ∧ ¬ spousesResumedCohabitation)

/-- R-12, s. 108.7. Ordinary statutory contestation route for other division decisions, excluding assessment and establishment. -/
def partitionDecisionReview (law : Applicability)
    (divisionDecisionOfRetraiteQuebec establishmentOrAssessmentDecision : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (divisionDecisionOfRetraiteQuebec ∧ ¬ establishmentOrAssessmentDecision)

/-- R-12, s. 109. Regulation after consultation for classified active subject. -/
def governmentPensionRegulationPower (law : Applicability)
    (retirementQuebecConsultedPensionCommittee subjectEnumeratedAndInForce : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (retirementQuebecConsultedPensionCommittee ∧ subjectEnumeratedAndInForce)

/-- The archive marks the text in s. 109(8.1.1) and (8.1.2) in force
from 1990-07-01. The date argument is a verified calendar date in YYYYMMDD form. -/
def phasedRetirementRegulationCommencement (law : Applicability)
    (isOneOfTwoMarkedParagraphs : Prop) (validEncodedDate : Prop) (date : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ isOneOfTwoMarkedParagraphs ∧
    validEncodedDate ∧ 19900701 ≤ date

/-- R-12, s. 111. Mandatory payment despite no application by end of age-69 year or from retirement if still employed. -/
def pensionPaymentWithoutApplication (law : Applicability)
    (benefitPayable : Prop)
    (pensionableEmploymentAtEndOfAge69Year : Bool)
    (paidByEndOfAge69Year paidFromRetirement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (benefitPayable ∧ (if pensionableEmploymentAtEndOfAge69Year then paidFromRetirement else paidByEndOfAge69Year))

/-- R-12, s. 111.0.1. Acceptance in sixty-day validity window or request deemed never made. -/
def redemptionProposalAcceptance (law : Applicability)
    (noticeReceivedByRetraiteQuebecBeforeExpiry : Prop)
    (daysSinceProposal : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (noticeReceivedByRetraiteQuebecBeforeExpiry ∧ daysSinceProposal ≤ 60)

/-- R-12, s. 111.0.1.1. Timely review suspends acceptance/payment until final decision. -/
def redemptionReviewSuspendsAcceptance (law : Applicability)
    (reviewRequestedWithinProposalValidity finalDecisionAlreadyMade : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (reviewRequestedWithinProposalValidity ∧ ¬ finalDecisionAlreadyMade)

/-- R-12, s. 111.0.2. Federal defined benefit cap for pre-1990 service redemption. -/
def taxDefinedBenefitLimit (law : Applicability)
    (pre1990Redemption : Prop)
    (resultingBenefit incomeTaxActDefinedBenefitLimit : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (pre1990Redemption ∧ resultingBenefit ≤ incomeTaxActDefinedBenefitLimit)

/-- R-12, s. 111.0.3. Regulation determines types and totals after 1991. -/
def creditedAbsenceRegulation (law : Applicability)
    (absenceAfterDec31_1991 typeAndTotalCreditControlledByRegulation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (absenceAfterDec31_1991 ∧ typeAndTotalCreditControlledByRegulation)

/-- R-12, s. 111.1. Order may amend Schedules I–II with up to 12 months retroactivity. -/
def scheduleAmendmentOrderRetroactivity (law : Applicability)
    (amendsScheduleIOrII : Prop)
    (monthsBeforeAdoption : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (amendsScheduleIOrII ∧ monthsBeforeAdoption ≤ 12)

/-- R-12, s. 111.2. Government may add minimum pension benefits or qualifying disability benefit. -/
def supplementaryBenefitsScope (law : Applicability)
    (minimumPensionBenefit otherQualifyingDisabilityBenefit : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (minimumPensionBenefit ∨ otherQualifyingDisabilityBenefit)

/-- R-12, s. 112.2. Ninety-day or 130-day credit for classified leave windows. -/
def specialMaternityLeaveCredit (law : Applicability)
    (earlierLeaveWindow : Bool)
    (qualifiedLeaveAndApplicableContributionHistory : Prop)
    (creditedContributoryDays : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedLeaveAndApplicableContributionHistory ∧ creditedContributoryDays ≤ (if earlierLeaveWindow then 90 else 130))

/-- R-12, s. 113. Payments and refunds under plan are protected from alienation and seizure. -/
def planMoneyProtection (law : Applicability)
    (sumPaidOrRefundedUnderAct : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (sumPaidOrRefundedUnderAct)

/-- R-12, s. 114. Collections deposited to, and implementation draws from, consolidated revenue fund. -/
def consolidatedRevenueFundFlows (law : Applicability)
    (retirementQuebecDepositsCollections implementationAmountsDrawnFromFund : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (retirementQuebecDepositsCollections ∧ implementationAmountsDrawnFromFund)

/-- R-12, s. 114.1. Named provisions covered by Québec Charter §10 override text. -/
def charterTenOverrideScope (law : Applicability)
    (sectionNumber : Nat)
    (paragraph : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (sectionNumber ∈ [56, 84] ∨ (sectionNumber = 90 ∧ paragraph = 1) ∨ (sectionNumber = 96 ∧ paragraph = 9))

/-- R-12, s. 115. Named second paragraphs limited to duration wording effective June 13, 1969. -/
def retroactiveDurationWording (law : Applicability)
    (sectionNumber paragraph : Nat)
    (qualifyingDurationWording : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (sectionNumber ∈ [2, 56] ∧ paragraph = 2 ∧ qualifyingDurationWording)

/-- R-12, s. 116.1. Preserves named redemption provisions as of May 31, 2001 under qualifying conditions. -/
def legacyRedemptionTransition (law : Applicability)
    (acceptedBeforeJune1_2001 : Prop)
    (historical111_0_1ThirdParagraphApplies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (acceptedBeforeJune1_2001 ∧ historical111_0_1ThirdParagraphApplies)

/-- R-12, s. 117. Preserves pre-2010 versions for classified officer event in historical window. -/
def historicPensionCalculationScope (law : Applicability)
    (pensionGrantedAfterJune30_1983 qualifyingOfficerEventBeforeJan1_2010 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (pensionGrantedAfterJune30_1983 ∧ qualifyingOfficerEventBeforeJan1_2010)

/-- R-12, s. 118. §25’s §§78–79 references and §§78–79 disapplied for pensions payable after cutoff. -/
def obsoleteSurvivorReferencesExcluded (law : Applicability)
    (pensionPayableAfterJune30_1983 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (pensionPayableAfterJune30_1983)

/-- R-12, s. 119.1. Earlier cessation deemed for qualified historical nonpensionable period. -/
def historicalParticipationEndDeeming (law : Applicability)
    (noPensionableEmployment ceasedParticipationBefore1989 participationDeemedEndedWhenCeasedBeingOfficer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (noPensionableEmployment ∧ ceasedParticipationBefore1989 ∧ participationDeemedEndedWhenCeasedBeingOfficer)

/-- R-12, s. 120. Government designates minister responsible. -/
def responsibleMinisterDesignation (law : Applicability)
    (ministerDesignatedByGovernment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerDesignatedByGovernment)

end QuebecLaw.CivilServiceSuperannuation.Provisions185To274
