namespace QuebecLaw.WorkforceSkills.Provisions001To046

/-- D-8.3, s. 1. -/
def skillsActTrainingPurpose (verifiedEditionApplicability : Prop) (improvesPresentOrFutureWorkforceQualificationsAndSkills : Prop) : Prop :=
  verifiedEditionApplicability ∧ (improvesPresentOrFutureWorkforceQualificationsAndSkills)

/-- D-8.3, s. 2. -/
def workforceSkillsActBindsInstitution
    (verifiedEditionApplicability : Prop) (governmentDepartmentOrStateMandatary nationalAssemblyOrCoveredAppointee : Prop) : Prop :=
  verifiedEditionApplicability ∧ (governmentDepartmentOrStateMandatary ∨ nationalAssemblyOrCoveredAppointee)

/-- D-8.3, s. 3. -/
def trainingParticipationMinimumSatisfied
    (verifiedEditionApplicability : Prop) (annualPayroll threshold eligibleTrainingSpend : Nat) : Prop :=
  verifiedEditionApplicability ∧ (threshold < annualPayroll → annualPayroll ≤ 100 * eligibleTrainingSpend)

/-- D-8.3, s. 4. -/
def coveredPayrollCalculationMatches
    (verifiedEditionApplicability : Prop) (payrollCalculatedUnderSchedule exemptEnterpriseWagesExcluded : Prop) : Prop :=
  verifiedEditionApplicability ∧ (payrollCalculatedUnderSchedule ∧ exemptEnterpriseWagesExcluded)

/-- D-8.3, s. 5. -/
def eligibleTrainingExpenditureBeneficiaryGate
    (verifiedEditionApplicability : Prop) (incurredByEmployer benefitsPersonnelOrQualifyingTraineeOrTeacher regulatoryEligibilityMet : Prop) : Prop :=
  verifiedEditionApplicability ∧ (incurredByEmployer ∧ benefitsPersonnelOrQualifyingTraineeOrTeacher ∧ regulatoryEligibilityMet)

/-- D-8.3, s. 6. -/
def enterpriseTrainingPlanRouteQualified
    (verifiedEditionApplicability : Prop) (trainingUnderEnterpriseDepartmentOrPublicBodyPlan qualifyingInternalCommitteeConsulted : Prop) : Prop :=
  verifiedEditionApplicability ∧ (trainingUnderEnterpriseDepartmentOrPublicBodyPlan ∧ qualifyingInternalCommitteeConsulted)

/-- D-8.3, s. 7. -/
def privateInstitutionTrainingRecognized
    (verifiedEditionApplicability : Prop) (institutionGovernedByPrivateEducationAct servicesRequirePermitUnderThatAct : Prop) : Prop :=
  verifiedEditionApplicability ∧ (institutionGovernedByPrivateEducationAct ∧ servicesRequirePermitUnderThatAct)

/-- D-8.3, s. 8. -/
def trainingMutualPaymentEligible
    (verifiedEditionApplicability : Prop) (employerIncurredExpenseOrPayment recognizedMutual regulatoryConditionsMet : Prop) : Prop :=
  verifiedEditionApplicability ∧ (employerIncurredExpenseOrPayment ∧ recognizedMutual ∧ regulatoryConditionsMet)

/-- D-8.3, s. 9. -/
def agreedTrainingPlanExpenseEligible
    (verifiedEditionApplicability : Prop) (expenseImplementsTrainingPlan agreedByEmployerAndCertifiedRepresentative : Prop) : Prop :=
  verifiedEditionApplicability ∧ (expenseImplementsTrainingPlan ∧ agreedByEmployerAndCertifiedRepresentative)

/-- D-8.3, s. 11. -/
def ordinaryTrainingExcessCarriedForward
    (verifiedEditionApplicability : Prop) (eligible minimumParticipation amountTakenIntoAccountForTax totalCarriedForward : Nat) : Prop :=
  verifiedEditionApplicability ∧ (minimumParticipation + amountTakenIntoAccountForTax < eligible ∧
    totalCarriedForward = eligible - (minimumParticipation + amountTakenIntoAccountForTax))

/-- D-8.3, s. 12. -/
def constructionTrainingFundContributionEligible
    (verifiedEditionApplicability : Prop) (constructionEmployerPaidCoveredFundContribution ccqAttestedSameYearFundOutlays : Prop) : Prop :=
  verifiedEditionApplicability ∧ (constructionEmployerPaidCoveredFundContribution ∧ ccqAttestedSameYearFundOutlays)

/-- D-8.3, s. 13. -/
def trainingAllocationFinancialStatementNotePermitted (verifiedEditionApplicability : Prop) (employerCoveredByDivisionOne : Prop) : Prop :=
  verifiedEditionApplicability ∧ (employerCoveredByDivisionOne)

/-- D-8.3, s. 14. -/
def trainingShortfallContributionMatches
    (verifiedEditionApplicability : Prop) (employerCoveredByDivisionOne : Prop) (minimumParticipation eligibleTraining contribution : Nat) : Prop :=
  verifiedEditionApplicability ∧ (employerCoveredByDivisionOne ∧
    eligibleTraining < minimumParticipation ∧ contribution = minimumParticipation - eligibleTraining)

/-- D-8.3, s. 15. -/
def fundContributionPaymentTimely (verifiedEditionApplicability : Prop) (paidToMinisterOfRevenue byApplicableReturnDeadline : Prop) : Prop :=
  verifiedEditionApplicability ∧ (paidToMinisterOfRevenue ∧ byApplicableReturnDeadline)

/-- D-8.3, s. 16. -/
def annualTrainingReturnCompliant
    (verifiedEditionApplicability : Prop) (filedAnnually prescribedForm payrollAndEligibleExpendituresReported : Prop) : Prop :=
  verifiedEditionApplicability ∧ (filedAnnually ∧ prescribedForm ∧ payrollAndEligibleExpendituresReported)

/-- D-8.3, s. 18. -/
def annualCollectionRemittanceMatches
    (verifiedEditionApplicability : Prop) (amountCollected agreedCollectionCosts netRemitted : Nat) (netPaidIntoFund : Prop) : Prop :=
  verifiedEditionApplicability ∧ (agreedCollectionCosts ≤ amountCollected ∧
    netRemitted = amountCollected - agreedCollectionCosts ∧ netPaidIntoFund)

/-- D-8.3, s. 19. -/
def trainingContributionDivisionIsFiscalLaw (verifiedEditionApplicability : Prop) (withinRelevantDivision : Prop) : Prop :=
  verifiedEditionApplicability ∧ (withinRelevantDivision)

/-- D-8.3, s. 20. -/
def commissionTrainingExpenditureDefinitionRegulationAvailable
    (verifiedEditionApplicability : Prop) (regulationDefinesEligibleTrainingExpenditureWithClassifications : Prop) : Prop :=
  verifiedEditionApplicability ∧ (regulationDefinesEligibleTrainingExpenditureWithClassifications)

/-- D-8.3, s. 21. -/
def nonSectionSixTrainingAccreditationRegulationAvailable
    (verifiedEditionApplicability : Prop) (underSection20ParagraphOne activityOutsideSectionSix appropriateAccreditationOrRecognitionRoute : Prop) : Prop :=
  verifiedEditionApplicability ∧ (underSection20ParagraphOne ∧
    activityOutsideSectionSix ∧ appropriateAccreditationOrRecognitionRoute)

/-- D-8.3, s. 21.1. -/
def trainingProfessionalConductRegulationAvailable
    (verifiedEditionApplicability : Prop) (madeUnderSection20ParagraphFour concernsAccreditedOrRecognizedActors : Prop) : Prop :=
  verifiedEditionApplicability ∧ (madeUnderSection20ParagraphFour ∧ concernsAccreditedOrRecognizedActors)

/-- D-8.3, s. 21.1.1. -/
def ministerMayProposeTrainingRegulationAmendment
    (verifiedEditionApplicability : Prop) (regulationMadeUnderSection20 amendmentConsideredNecessary : Prop) : Prop :=
  verifiedEditionApplicability ∧ (regulationMadeUnderSection20 ∧ amendmentConsideredNecessary)

/-- D-8.3, s. 22. -/
def commissionTrainingRegulationApprovalGate
    (verifiedEditionApplicability : Prop) (governmentApproved underSection20ParagraphOneThroughThree onlySection21Matters revenueOpinionObtainedAndAttachedBeforeRecommendation : Prop) : Prop :=
  verifiedEditionApplicability ∧ (governmentApproved ∧
    ((underSection20ParagraphOneThroughThree ∧ ¬ onlySection21Matters) → revenueOpinionObtainedAndAttachedBeforeRecommendation))

/-- D-8.3, s. 23.1. -/
def skillsAccreditationDecisionContestTimely
    (verifiedEditionApplicability : Prop) (eligibleAdverseDecision contestBeforeAdministrativeTribunalOfQuebec : Prop) (daysSinceNotification : Nat) : Prop :=
  verifiedEditionApplicability ∧ (eligibleAdverseDecision ∧
    contestBeforeAdministrativeTribunalOfQuebec ∧ daysSinceNotification ≤ 30)

/-- D-8.3, s. 24. -/
def employerParticipationAnnualReportDutySatisfied
    (verifiedEditionApplicability : Prop) (requiredMinisterialAnnualReport includesEmployerParticipation : Prop) : Prop :=
  verifiedEditionApplicability ∧ (requiredMinisterialAnnualReport ∧ includesEmployerParticipation)

/-- D-8.3, s. 25.1. -/
def workplaceSkillsFrameworkPurpose
    (verifiedEditionApplicability : Prop) (promotesWorkplaceSkillsAcquisitionMasteryAndRecognition : Prop) : Prop :=
  verifiedEditionApplicability ∧ (promotesWorkplaceSkillsAcquisitionMasteryAndRecognition)

/-- D-8.3, s. 25.2. -/
def occupationalStandardBenchmarkApplies
    (verifiedEditionApplicability : Prop) (frameworkTrainingOrWorkplaceSkillsRecognition : Prop) : Prop :=
  verifiedEditionApplicability ∧ (frameworkTrainingOrWorkplaceSkillsRecognition)

/-- D-8.3, s. 25.3. -/
def occupationalStandardContentSatisfied
    (verifiedEditionApplicability : Prop) (tradeDescribed skillsNeededForAutonomousPracticeAndMasteryEnumerated : Prop) : Prop :=
  verifiedEditionApplicability ∧ (tradeDescribed ∧ skillsNeededForAutonomousPracticeAndMasteryEnumerated)

/-- D-8.3, s. 25.4. -/
def occupationalStandardApprovalRequired
    (verifiedEditionApplicability : Prop) (qualifyingDeveloper meetsMarketNeed sectorConsensus statutoryFormalities commissionRecommended : Prop) : Prop :=
  verifiedEditionApplicability ∧ (qualifyingDeveloper ∧
    meetsMarketNeed ∧ sectorConsensus ∧ statutoryFormalities ∧ commissionRecommended)

/-- D-8.3, s. 25.5. -/
def occupationalStandardPublicNoticeRequired (verifiedEditionApplicability : Prop) (standardApprovedOrAmendedOrDisallowed : Prop) : Prop :=
  verifiedEditionApplicability ∧ (standardApprovedOrAmendedOrDisallowed)

/-- D-8.3, s. 25.6. -/
def workplaceStrategyDevelopmentAvailable
    (verifiedEditionApplicability : Prop) (coveredOccupationalStandard strategyAimsAtTradeMastery : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredOccupationalStandard ∧ strategyAimsAtTradeMastery)

/-- D-8.3, s. 25.7. -/
def occupationalQualificationCertificateIssuanceRequired
    (verifiedEditionApplicability : Prop) (applicationReceived tradeDescribedInStandard workplaceStrategyRequirementsMet recognizedTradePracticeAndFullSkillMastery validOutsideQuebecCredential : Prop) : Prop :=
  verifiedEditionApplicability ∧ (applicationReceived ∧
    tradeDescribedInStandard ∧ (workplaceStrategyRequirementsMet ∨ recognizedTradePracticeAndFullSkillMastery ∨ validOutsideQuebecCredential))

/-- D-8.3, s. 26. -/
def fundAllocationWithinPurpose
    (verifiedEditionApplicability : Prop) (initiativeMeetsPlanPrioritiesAndCriteria advancesActPurpose isFutureWorkforceInitiative consideredCurrentWorkerTrainingAccess : Prop) : Prop :=
  verifiedEditionApplicability ∧ (initiativeMeetsPlanPrioritiesAndCriteria ∧
    advancesActPurpose ∧ (isFutureWorkforceInitiative → consideredCurrentWorkerTrainingAccess))

/-- D-8.3, s. 27. -/
def employerContributionsFormPartOfFund
    (verifiedEditionApplicability : Prop) (amountRemittedByRevenueAsEmployerContributionOrAccruedInterest : Prop) : Prop :=
  verifiedEditionApplicability ∧ (amountRemittedByRevenueAsEmployerContributionOrAccruedInterest)

/-- D-8.3, s. 27(5). The archived paragraph bears commencement dated January 1, 2008. -/
def administrativePenaltyReceiptsFormPartOfFund
    (verifiedEditionApplicability paragraphCommencementReached
      collectedUnderRegulationMadePursuantToSection20ParagraphThree : Prop) : Prop :=
  verifiedEditionApplicability ∧ paragraphCommencementReached ∧
    collectedUnderRegulationMadePursuantToSection20ParagraphThree

/-- D-8.3, s. 28. -/
def administrationExpensesChargeableToFund
    (verifiedEditionApplicability : Prop) (coveredTrainingAdministrationOrImplementationCosts : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredTrainingAdministrationOrImplementationCosts)

/-- D-8.3, s. 29. -/
def fundAssetSegregationCompliant (verifiedEditionApplicability : Prop) (heldInMinisterName separateFromStateProperty : Prop) : Prop :=
  verifiedEditionApplicability ∧ (heldInMinisterName ∧ separateFromStateProperty)

/-- D-8.3, s. 30. -/
def fundAnnualAllocationPlanCompliant
    (verifiedEditionApplicability : Prop) (submittedAnnuallyOnMinisterDate compliesWithMinisterFormAndInformation ministerApproved : Prop) : Prop :=
  verifiedEditionApplicability ∧ (submittedAnnuallyOnMinisterDate ∧ compliesWithMinisterFormAndInformation ∧ ministerApproved)

/-- D-8.3, s. 30.1. -/
def transferredAppropriationAllocationPlanCompliant
    (verifiedEditionApplicability : Prop) (preparedAnnually concernsSection27ParagraphOnePointOne prescribedFormAndManner jointlySubmittedForApproval : Prop) : Prop :=
  verifiedEditionApplicability ∧ (preparedAnnually ∧
    concernsSection27ParagraphOnePointOne ∧ prescribedFormAndManner ∧ jointlySubmittedForApproval)

/-- D-8.3, s. 31. -/
def regionalCouncilAllocationAdviceWithinMandate
    (verifiedEditionApplicability : Prop) (section37RegionalCouncil issueRelatesToAllocationPlan : Prop) : Prop :=
  verifiedEditionApplicability ∧ (section37RegionalCouncil ∧ issueRelatesToAllocationPlan)

/-- D-8.3, s. 32. -/
def delegatedAllocationPlanImplementationAvailable
    (verifiedEditionApplicability : Prop) (employerAssociationOrBodyAccredited ministerConditionsMet planPartToImplement : Prop) : Prop :=
  verifiedEditionApplicability ∧ (employerAssociationOrBodyAccredited ∧ ministerConditionsMet ∧ planPartToImplement)

/-- D-8.3, s. 33. -/
def workforceSkillsSubsidyAvailable
    (verifiedEditionApplicability : Prop) (ministerOrSection32Body withinAllocationPlanAndPrograms applicableConditionsSatisfied : Prop) : Prop :=
  verifiedEditionApplicability ∧ (ministerOrSection32Body ∧ withinAllocationPlanAndPrograms ∧ applicableConditionsSatisfied)

end QuebecLaw.WorkforceSkills.Provisions001To046
