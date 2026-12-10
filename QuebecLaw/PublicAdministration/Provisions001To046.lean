namespace QuebecLaw.PublicAdministration.Provisions001To046


/-- Section 1. Framework prioritizes public service quality, results and transparency. -/
def resultsBasedGovernancePurpose
    (prioritizesServiceQuality resultBasedManagement transparency : Prop) : Prop :=
  prioritizesServiceQuality ∧ resultBasedManagement ∧ transparency

/-- Section 2. Core focus of government management framework. -/
def frameworkCoreFocus
    (respondsToPublicWithinResources assessesResultsAgainstObjectives adaptsRulesToSituations : Prop) : Prop :=
  respondsToPublicWithinResources ∧ assessesResultsAgainstObjectives ∧ adaptsRulesToSituations

/-- Section 3. Budget-funded body has expenditures tabled otherwise than under transferred appropriation. -/
def budgetFundedBodyGate
    (fundingInTabledEstimates includedOnlyThroughTransferredAppropriation : Prop) : Prop :=
  fundingInTabledEstimates ∧ ¬ includedOnlyThroughTransferredAppropriation

/-- Section 4. Assembly and related actors and courts subject only to legally specified extent. -/
def specialInstitutionCoverage
    (coveredAssemblyOrCourtActor lawExpresslySetsExtent : Prop) : Prop :=
  coveredAssemblyOrCourtActor ∧ lawExpresslySetsExtent

/-- Section 5. Ordinary chapter scope and published designation pathway. -/
def ordinaryChapterScope
    (departmentOrBudgetFundedBody otherAdministrationBody ministerDesignates coveredExtent gazettePublication : Prop) : Prop :=
  departmentOrBudgetFundedBody ∨ (otherAdministrationBody ∧ ministerDesignates ∧ coveredExtent ∧ gazettePublication)

/-- Section 6. Direct public service providers publish quality/level objectives, timing, nature and access. -/
def directServiceStatementDuty
    (directPublicServices publishedStatement setsQualityLevelTimeNatureAndAccess : Prop) : Prop :=
  directPublicServices → publishedStatement ∧ setsQualityLevelTimeNatureAndAccess

/-- Section 7. Operational duties to remain responsive, simplify processes and encourage quality/results. -/
def directServiceOperationalDuties
    (directPublicServices receptive simplifiesRules encouragesQualityAndCollaboration : Prop) : Prop :=
  directPublicServices → receptive ∧ simplifiesRules ∧ encouragesQualityAndCollaboration

/-- Section 8. Strategic plan must cover more than one year. -/
def strategicPlanPeriod
    (months : Nat) : Prop :=
  12 < months

/-- Section 9. Core strategic plan contents in items 1–5. -/
def strategicPlanCoreContents
    (mission contextAndChallenges directionsObjectivesInterventions targetedResults performanceIndicators : Prop) : Prop :=
  mission ∧ contextAndChallenges ∧ directionsObjectivesInterventions ∧ targetedResults ∧ performanceIndicators

/-- Section 10. Responsible minister forwards strategic plan at least sixty days before Assembly tabling. -/
def strategicPlanForwardingGate
    (ministerForwardsToGovernment : Prop) (daysBeforeTabling : Nat) : Prop :=
  ministerForwardsToGovernment ∧ 60 ≤ daysBeforeTabling

/-- Section 11. Responsible minister tables plan in National Assembly. -/
def strategicPlanTablingDuty
    (responsibleMinisterTablesInAssembly : Prop) : Prop :=
  responsibleMinisterTablesInAssembly

/-- Section 12. Performance agreement includes minister, covered unit director and deputy/CEO. -/
def performanceAgreementParties
    (responsibleMinister unitDirector deputyOrChiefExecutive : Prop) : Prop :=
  responsibleMinister ∧ unitDirector ∧ deputyOrChiefExecutive

/-- Section 13. Core agreement terms include mission, directions, director duties and first-year plan. -/
def performanceAgreementCoreContents
    (missionAndDirections directorResponsibilities firstYearActionPlan : Prop) : Prop :=
  missionAndDirections ∧ directorResponsibilities ∧ firstYearActionPlan

/-- Section 14. Both agreements are public and tabled by responsible minister. -/
def publicAgreementTabling
    (performanceOrManagementAgreement tabledByResponsibleMinister : Prop) : Prop :=
  performanceOrManagementAgreement → tabledByResponsibleMinister

/-- Section 15. Covered unit plan goes to responsible minister for approval. -/
def unitAnnualActionPlanApprovalSubmission
    (unitCoveredByAgreement departmentOrBodySubmitsToResponsibleMinister : Prop) : Prop :=
  unitCoveredByAgreement → departmentOrBodySubmitsToResponsibleMinister

/-- Section 16. Director ensures mission, direction and annual objectives within allocated framework/resources. -/
def directorPerformanceResponsibility
    (coveredUnit followsMissionAndDirection achievesAnnualObjectives withinFrameworkAndResources : Prop) : Prop :=
  coveredUnit → followsMissionAndDirection ∧ achievesAnnualObjectives ∧ withinFrameworkAndResources

/-- Section 17. Minister and responsible deputy/CEO supervise objectives after agreement. -/
def performanceAgreementSupervisionAuthority
    (agreementEntered ministerOrResponsibleDeputyOrChiefExecutive : Prop) : Prop :=
  agreementEntered ∧ ministerOrResponsibleDeputyOrChiefExecutive

/-- Section 18. Supervisor may replace director or recommend replacement within authority. -/
def directorReplacementTrigger
    (supervisingPerson unmetAnnualObjectives agreementBreach : Prop) : Prop :=
  supervisingPerson ∧ (unmetAnnualObjectives ∨ agreementBreach)

/-- Section 19. Defined agreement between responsible minister and Treasury Board sets unit-specific resource framework. -/
def managementAgreementPartiesAndFramework
    (responsibleMinister treasuryBoard coveredUnit unitSpecificResourceFramework : Prop) : Prop :=
  responsibleMinister ∧ treasuryBoard ∧ coveredUnit ∧ unitSpecificResourceFramework

/-- Section 20. Only nonregulatory powers may be delegated in management agreement. -/
def treasuryBoardManagementAgreementDelegationGate
    (managementAgreement powerConferredOnBoardOrChair regulatoryPower : Prop) : Prop :=
  managementAgreement ∧ powerConferredOnBoardOrChair ∧ ¬ regulatoryPower

/-- Section 21. Centre may intervene on request for C-7.01 powers otherwise nondelegable. -/
def governmentProcurementCentreInterventionGate
    (ministerOrBodyRequests managementAgreement coveredOtherwiseNondelegablePower : Prop) : Prop :=
  ministerOrBodyRequests ∧ managementAgreement ∧ coveredOtherwiseNondelegablePower

/-- Section 22. Management agreement may add procedural, reporting and supplementary measures. -/
def suppletoryAgreementMeasuresGate
    (managementAgreement concernsSupplementaryProcedureOrReporting : Prop) : Prop :=
  managementAgreement ∧ concernsSupplementaryProcedureOrReporting

/-- Section 23. Treasury Board may recommend ministerial suspension or cancellation of performance agreement. -/
def treasuryBoardRecommendationGate
    (boardConsidersManagementAgreementBreached : Prop) : Prop :=
  boardConsidersManagementAgreementBreached

/-- Section 24. Core annual report content; item 1.1 repealed. -/
def annualManagementReportCoreContents
    (resultsAgainstObjectives reliabilityStatement otherBoardRequiredInformation : Prop) : Prop :=
  resultsAgainstObjectives ∧ reliabilityStatement ∧ otherBoardRequiredInformation

/-- Section 25. Body report and covered unit reports sent at least fifteen days before section 26 four-month deadline. -/
def bodyReportTransmissionGate
    (bodyAndCoveredUnitReportsSentToResponsibleMinister : Prop) (daysBeforeFourMonthDeadline : Nat) : Prop :=
  bodyAndCoveredUnitReportsSentToResponsibleMinister ∧ 15 ≤ daysBeforeFourMonthDeadline

/-- Section 26. Tabling within four months of fiscal year-end, or 15 days after resumption when Assembly not sitting. -/
def annualReportTablingDeadline
    (assemblySitting : Bool) (monthsAfterFiscalYear daysAfterResumption : Nat) : Prop :=
  if assemblySitting then monthsAfterFiscalYear ≤ 4 else daysAfterResumption ≤ 15

/-- Section 27. Report substitutes for statutory activities report if all required information included. -/
def annualReportSubstitution
    (annualManagementReport includesRequiredAnnualActivitiesInformation : Prop) : Prop :=
  annualManagementReport ∧ includesRequiredAnnualActivitiesInformation

/-- Section 28. Treasury Board Chair publishes administrative information on website annually. -/
def annualAdministrationPublication
    (chairPublishes annually postedOnTreasuryBoardSecretariatWebsite : Prop) : Prop :=
  chairPublishes ∧ annually ∧ postedOnTreasuryBoardSecretariatWebsite

/-- Section 29. Identifies deputy/equivalent and chief executive management responsibility classes even absent section 5 designation. -/
def deputyOrExecutiveManagementResponsibility
    (deputyMinisterOrEquivalent chiefExecutiveOfAdministrationBody : Prop) : Prop :=
  deputyMinisterOrEquivalent ∨ chiefExecutiveOfAdministrationBody

/-- Section 30. Treasury Board involves departments and qualifying bodies in framework development. -/
def managementFrameworkInvolvementDuty
    (staffAppointedUnderPublicServiceAct involvedInFrameworkDevelopment : Prop) : Prop :=
  staffAppointedUnderPublicServiceAct → involvedInFrameworkDevelopment

/-- Section 31. Treasury Board human resources policies align with Public Service Act objectives. -/
def publicServiceHrPolicyConsistencyGate
    (treasuryBoardPolicies alignWithPublicServiceActObjectives : Prop) : Prop :=
  treasuryBoardPolicies ∧ alignWithPublicServiceActObjectives

/-- Section 32. Three core Treasury Board public service functions. -/
def publicServiceClassificationAndStaffing
    (classificationAndMinimumEligibility staffingPracticeDefined remunerationAndConditionsDetermined : Prop) : Prop :=
  classificationAndMinimumEligibility ∧ staffingPracticeDefined ∧ remunerationAndConditionsDetermined

/-- Section 32.1. Chair may authorize selection using additional board-established equivalency. -/
def additionalEquivalencyProcessGate
    (chairAuthorizes deputyOrChiefExecutive equivalencyEstablishedByTreasuryBoard termsMet : Prop) : Prop :=
  chairAuthorizes ∧ deputyOrChiefExecutive ∧ equivalencyEstablishedByTreasuryBoard ∧ termsMet

/-- Section 32.2. Exceptional appointment through completed authorized development program providing required skills. -/
def developmentProgramAppointmentException
    (publicServant lacksMinimumOrEquivalency approvedProgram successfulCompletion acquiresRequiredSkills : Prop) : Prop :=
  publicServant ∧ lacksMinimumOrEquivalency ∧ approvedProgram ∧ successfulCompletion ∧ acquiresRequiredSkills

/-- Section 32.3. Five exceptional selection participation grounds where applicant lacks required eligibility at application. -/
def provisionalSelectionParticipationGate
    (awaitsImmigrationEvidence pursuingProfessionalOrder completingFinalTrainingYear awaitingQualificationOrPermit otherTreasuryBoardSituation : Prop) : Prop :=
  awaitsImmigrationEvidence ∨ pursuingProfessionalOrder ∨ completingFinalTrainingYear ∨ awaitingQualificationOrPermit ∨ otherTreasuryBoardSituation

/-- Section 33. No extra remuneration absent Treasury Board decision. -/
def extraPublicServantPayGate
    (payAbovePositionSalary authorizedTreasuryBoardDecision : Prop) : Prop :=
  payAbovePositionSalary → authorizedTreasuryBoardDecision

/-- Section 34. Treasury Board fixes terms for class integration and surplus tenured staff. -/
def integrationAndSurplusStaffRules
    (integratingIntoClass identifiesReservesOrAssignsSurplusTenuredStaff : Prop) : Prop :=
  integratingIntoClass ∨ identifiesReservesOrAssignsSurplusTenuredStaff

/-- Section 35. Board sets affirmative action programs for groups discriminated against in public service employment. -/
def publicServiceAffirmativeActionProgramDuty
    (programSetByTreasuryBoard remediesEmploymentDiscrimination : Prop) : Prop :=
  programSetByTreasuryBoard ∧ remediesEmploymentDiscrimination

/-- Section 36. Treasury Board negotiates and Chair signs, supervises and coordinates implementation. -/
def publicServiceCollectiveBargainingRoles
    (treasuryBoardNegotiatesWithCertifiedAssociations chairSignsAndCoordinates : Prop) : Prop :=
  treasuryBoardNegotiatesWithCertifiedAssociations ∧ chairSignsAndCoordinates

/-- Section 37. Treasury Board exercises conferred Government powers setting body staff compensation conditions. -/
def nonPublicServiceBodyCompensationPowersGate
    (staffNotAppointedUnderPublicServiceAct governmentPowerConferredByLaw compensationBenefitsOrEmploymentConditions : Prop) : Prop :=
  staffNotAppointedUnderPublicServiceAct ∧ governmentPowerConferredByLaw ∧ compensationBenefitsOrEmploymentConditions

/-- Section 38. May consult associations for staff without certified association on appropriate employment terms. -/
def unrepresentedStaffConsultationGate
    (associationsRepresentUncertifiedStaff employmentTerms consultationConsideredAppropriateAcrossSectors : Prop) : Prop :=
  associationsRepresentUncertifiedStaff ∧ employmentTerms ∧ consultationConsideredAppropriateAcrossSectors

/-- Section 39. Treasury Board may establish group insurance, terms and agreements for covered personnel. -/
def groupInsurancePlanAuthority
    (publicOrParapublicOrDesignatedBody treasuryBoardActs : Prop) : Prop :=
  publicOrParapublicOrDesignatedBody ∧ treasuryBoardActs

/-- Section 40. Treasury Board exercises qualifying pension powers after Finance consultation, excluding reserved powers. Items 1 and 3 are repealed. -/
def pensionPowerExerciseGate
    (publicOrParapublicPensionStatute governmentPowerConferred financeMinisterConsulted listedException : Prop) : Prop :=
  publicOrParapublicPensionStatute ∧ governmentPowerConferred ∧ financeMinisterConsulted ∧ ¬ listedException

/-- Section 41. Chapter applies to Administration departments and budget-funded bodies. -/
def expenditureChapterScope
    (administrationDepartment administrationBudgetFundedBody : Prop) : Prop :=
  administrationDepartment ∨ administrationBudgetFundedBody

/-- Section 42. Current expenditure rules and I-8.3 Chapter II Division I apply to capital expenditures. -/
def currentExpenditureRulesExtendToCapital
    (departmentOrBody capitalExpenditure : Prop) : Prop :=
  departmentOrBody ∧ capitalExpenditure

/-- Section 43. Expected results, control and allocated resource envelope constrain departments/bodies. -/
def departmentExpenditureManagementDuties
    (managementBasedOnExpectedResults controlsExpenditure compliesWithResourceEnvelope : Prop) : Prop :=
  managementBasedOnExpectedResults ∧ controlsExpenditure ∧ compliesWithResourceEnvelope

/-- Section 32.3. Candidates in the final-training or pending-qualification routes
    may be appointed only if completion is in progress and falls within a period
    shorter than probation and no longer than one year. Calendar conversions are supplied. -/
def exceptionalAppointmentCompletionGate (finalTrainingOrPendingQualification inProcess : Prop)
    (completionDays probationDays oneYearDays : Nat) : Prop :=
  finalTrainingOrPendingQualification ∧ inProcess ∧ completionDays < probationDays ∧
    completionDays ≤ oneYearDays

end QuebecLaw.PublicAdministration.Provisions001To046
