namespace QuebecLaw.ConstructionLabour

/-- R-20, s. 3.12.1. The board answers to Government and its chair to the Minister. -/
def constructionCommissionBoardStrategicDutiesMet
    (setsDirections seesToImplementation inquiresIntoImportantMatters
      boardAccountableToGovernment chairAnswerableToMinister : Bool) : Bool :=
  setsDirections && seesToImplementation && inquiresIntoImportantMatters &&
    boardAccountableToGovernment && chairAnswerableToMinister

/-- R-20, s. 3.12.2. Each field corresponds to a statutory board function. -/
structure ConstructionBoardFunctions where
  strategicPlanAdopted : Bool
  capitalOperatingAndFinancialDocumentsApproved : Bool
  governanceRulesApproved : Bool
  requiredEthicsCodesApprovedSubjectToRegulation : Bool
  independentMemberProfilesApproved : Bool
  memberEvaluationCriteriaApprovedExceptForCEO : Bool
  boardPerformanceCriteriaApproved : Bool
  riskManagementPoliciesEstablished : Bool
  properAuditCommitteeFunctionEnsured : Bool
  authorityDelegationsDetermined : Bool
  lawfulHumanResourcesPayAndEmploymentRulesApproved : Bool
  officerSuccessionProgramApproved : Bool
  nonCEOOfficerAppointmentsApproved : Bool

def ConstructionBoardFunctions.satisfied (f : ConstructionBoardFunctions) : Bool :=
  f.strategicPlanAdopted && f.capitalOperatingAndFinancialDocumentsApproved &&
    f.governanceRulesApproved && f.requiredEthicsCodesApprovedSubjectToRegulation &&
    f.independentMemberProfilesApproved && f.memberEvaluationCriteriaApprovedExceptForCEO &&
    f.boardPerformanceCriteriaApproved && f.riskManagementPoliciesEstablished &&
    f.properAuditCommitteeFunctionEnsured && f.authorityDelegationsDetermined &&
    f.lawfulHumanResourcesPayAndEmploymentRulesApproved && f.officerSuccessionProgramApproved &&
    f.nonCEOOfficerAppointmentsApproved

/-- R-20, ss. 3.12.3–3.12.4. -/
def constructionBoardControlAndDisclosureDutiesMet
    (internalControlsAppraised disclosureControlsAppraised informationSystemsAppraised
      financialDisclosurePolicyApproved : Bool) : Bool :=
  internalControlsAppraised && disclosureControlsAppraised && informationSystemsAppraised &&
    financialDisclosurePolicyApproved

def constructionBoardTrainingDutiesMet (initiationImplemented ongoingTrainingImplemented : Bool) :
    Bool :=
  initiationImplemented && ongoingTrainingImplemented

/-- R-20, s. 3.13. -/
def constructionBoardRequiredCommitteesEstablished (governanceAndEthics humanResources audit : Bool) :
    Bool :=
  governanceAndEthics && humanResources && audit

def constructionBoardMayEstablishOtherCommittee
    (examinesSpecificIssuesOrFacilitatesCommissionOperations : Bool) : Bool :=
  examinesSpecificIssuesOrFacilitatesCommissionOperations

/-- R-20, s. 3.14. -/
structure ConstructionGovernanceCommitteeFunctions where
  governanceAndOperationsEthicsRulesFormulated : Bool
  applicablePersonalEthicsCodesFormulatedSubjectToRegulation : Bool
  independentMemberProfilesIncludeRelevantManagementExperience : Bool
  nonCEOMemberEvaluationCriteriaFormulated : Bool
  boardPerformanceCriteriaFormulated : Bool
  initiationAndOngoingTrainingDeveloped : Bool
  boardAssessmentFollowsApprovedCriteria : Bool

def ConstructionGovernanceCommitteeFunctions.satisfied
    (f : ConstructionGovernanceCommitteeFunctions) : Bool :=
  f.governanceAndOperationsEthicsRulesFormulated &&
    f.applicablePersonalEthicsCodesFormulatedSubjectToRegulation &&
    f.independentMemberProfilesIncludeRelevantManagementExperience &&
    f.nonCEOMemberEvaluationCriteriaFormulated && f.boardPerformanceCriteriaFormulated &&
    f.initiationAndOngoingTrainingDeveloped && f.boardAssessmentFollowsApprovedCriteria

inductive ConstructionBoardCommitteeKind where
  | governanceAndEthics | humanResources | audit
  deriving DecidableEq, Repr

/-- R-20, ss. 3.15 and 3.17. All appointees are selected from the board. -/
def constructionBoardCommitteeCompositionCompliant (committee : ConstructionBoardCommitteeKind)
    (independent employerOrContractor representativeAssociation : Nat)
    (allFromBoard independentChair independentAuditMemberIsProfessionalAccountant : Bool) : Bool :=
  allFromBoard && independentChair && (employerOrContractor == 1) &&
    (representativeAssociation == 1) &&
    (independent == if committee == .governanceAndEthics then 3 else 2) &&
    (committee != .audit || independentAuditMemberIsProfessionalAccountant)

/-- R-20, s. 3.16. -/
structure ConstructionAuditCommitteeFunctions where
  annualInternalAuditPlanApproved : Bool
  optimalResourcePlanImplementedAndFollowedUp : Bool
  internalControlsEffective : Bool
  riskManagementProcessImplemented : Bool
  reviewedPotentiallyHarmfulActivitiesReferredByInternalAuditorOrOfficer : Bool
  financialStatementsExaminedWithAuditorGeneral : Bool
  boardApprovalOfFinancialStatementsRecommended : Bool

def ConstructionAuditCommitteeFunctions.satisfied (f : ConstructionAuditCommitteeFunctions) : Bool :=
  f.annualInternalAuditPlanApproved && f.optimalResourcePlanImplementedAndFollowedUp &&
    f.internalControlsEffective && f.riskManagementProcessImplemented &&
    f.reviewedPotentiallyHarmfulActivitiesReferredByInternalAuditorOrOfficer &&
    f.financialStatementsExaminedWithAuditorGeneral &&
    f.boardApprovalOfFinancialStatementsRecommended

def constructionAuditCommitteeWrittenNoticeRequired
    (discoversUnsoundOrNoncompliantOperationsOrPractices : Bool) : Bool :=
  discoversUnsoundOrNoncompliantOperationsOrPractices

/-- R-20, s. 3.16.1. -/
def constructionHumanResourcesCommitteeDutiesMet
    (humanResourcesPoliciesImplemented assistsOfficerSelection officerSuccessionProgramEstablished :
      Bool) : Bool :=
  humanResourcesPoliciesImplemented && assistsOfficerSelection && officerSuccessionProgramEstablished

/-- R-20, s. 3.18. -/
def constructionBoardCommitteeQuorum (membersPresent : Nat) (chairPresent : Bool) : Bool :=
  (3 ≤ membersPresent) && chairPresent

def constructionBoardCommitteeChairHasCastingVote (tieVote : Bool) : Bool := tieVote

/-- R-20, s. 4, first paragraph. The vote obligation can be discharged through a mandate. -/
structure ConstructionCommissionAdministration where
  collectiveAgreementObserved : Bool
  actAndRegulationsSupervisedIncludingHiringAndMobility : Bool
  workerQualificationsVerified : Bool
  affiliationVoteAndAssociationRepresentativenessAddressedDirectlyOrByMandate : Bool
  vocationalTrainingImplementedUnderApprovedPolicies : Bool
  supplementalBenefitsAdministered : Bool
  contractorContributionAndLevyAuditServiceMaintained : Bool
  compensationFundAdministered : Bool
  trainingFundAdministered : Bool
  labourReferralServiceAdministered : Bool

def ConstructionCommissionAdministration.satisfied (f : ConstructionCommissionAdministration) :
    Bool :=
  f.collectiveAgreementObserved && f.actAndRegulationsSupervisedIncludingHiringAndMobility &&
    f.workerQualificationsVerified &&
    f.affiliationVoteAndAssociationRepresentativenessAddressedDirectlyOrByMandate &&
    f.vocationalTrainingImplementedUnderApprovedPolicies && f.supplementalBenefitsAdministered &&
    f.contractorContributionAndLevyAuditServiceMaintained && f.compensationFundAdministered &&
    f.trainingFundAdministered && f.labourReferralServiceAdministered

def constructionCommissionStateCooperationDutiesMet
    (consultsConcernedDepartmentsAndBodies participatesInRelevantPoliciesMeasuresAndProjects
      cooperatesOnWorkforceMeasures promotesWorkforceDevelopment
      improvesSupplyIncludingAttractionAndRetentionOfUnderrepresentedWorkers : Bool) : Bool :=
  consultsConcernedDepartmentsAndBodies && participatesInRelevantPoliciesMeasuresAndProjects &&
    cooperatesOnWorkforceMeasures && promotesWorkforceDevelopment &&
    improvesSupplyIncludingAttractionAndRetentionOfUnderrepresentedWorkers

def constructionCommissionAgreementAndEnforcementCooperationDutiesMet
    (cooperatesOnCoveredIntergovernmentalAndIndigenousCommitments
      worksToEliminateUnreportedOrNoncompliantWork cooperatesToFightCorruptionAsLawRequires
      revenueMinisterRequestsFiscalCooperation fiscalCooperationProvided : Bool) : Bool :=
  cooperatesOnCoveredIntergovernmentalAndIndigenousCommitments &&
    worksToEliminateUnreportedOrNoncompliantWork && cooperatesToFightCorruptionAsLawRequires &&
    (!revenueMinisterRequestsFiscalCooperation || fiscalCooperationProvided)

/-- R-20, s. 4.1. -/
def constructionCommissionPersonnelAppointmentAuthorized
    (personnelNecessaryForFunctions appointmentFollowsRegulatoryStaffingPlan : Bool) : Bool :=
  personnelNecessaryForFunctions && appointmentFollowsRegulatoryStaffingPlan

def constructionCommissionPersonnelTermsDeterminationCompliant
    (powersAndDutiesDetermined remunerationDeterminedSubjectTo5 : Bool) : Bool :=
  powersAndDutiesDetermined && remunerationDeterminedSubjectTo5

/-- R-20, s. 5. -/
def constructionCommissionEmploymentConditionsCompliant
    (determinedProvincially standardsSetByRegulation followsGovernmentConditions
      subjectToApplicableCollectiveAgreement : Bool) : Bool :=
  determinedProvincially && standardsSetByRegulation && followsGovernmentConditions &&
    subjectToApplicableCollectiveAgreement

def constructionCommissionCEOHasPublicServiceAgencyPowers
    (governmentFunctionaryAssignedToCommission : Bool) : Bool :=
  governmentFunctionaryAssignedToCommission

def constructionCommissionFunctionaryHasUnpaidLeave
    (governmentFunctionaryEmployedByCommission : Bool) : Bool :=
  governmentFunctionaryEmployedByCommission

inductive ConstructionCommissionRecordCertifier where
  | boardChair | presidentAndCEO | secretary | other
  deriving DecidableEq, Repr

/-- R-20, s. 6. -/
def constructionCommissionMinutesAuthentic
    (commissionApprovedMinutes : Bool) (certifiedTrueBy : ConstructionCommissionRecordCertifier) :
    Bool :=
  commissionApprovedMinutes && certifiedTrueBy != .other

def constructionCommissionDocumentAuthentic
    (emanatesFromCommissionOrPartOfRecords : Bool) (signedBy : ConstructionCommissionRecordCertifier) :
    Bool :=
  emanatesFromCommissionOrPartOfRecords && signedBy != .other

/-- R-20, s. 7. -/
def constructionCommissionInquiryAuthorized
    (commissionOrDesignee forPerformanceOfFunctions withinCommissionJurisdiction : Bool) : Bool :=
  commissionOrDesignee && forPerformanceOfFunctions && withinCommissionJurisdiction

def constructionCommissionHasPublicInquiryPowersExceptImprisonment
    (commissionInquiry : Bool) : Bool :=
  commissionInquiry

/-- R-20, ss. 7.1–7.2. Distinct powers have distinct statutory predicates. -/
def constructionInspectionEntryAuthorized
    (commissionOrAuthorizedPerson reasonableTime constructionWorkSiteOrEmployerEstablishment :
      Bool) : Bool :=
  commissionOrAuthorizedPerson && reasonableTime && constructionWorkSiteOrEmployerEstablishment

def constructionInspectionInformationDemandAuthorized
    (commissionOrAuthorizedPerson relevantToActOrBuildingQualificationRules : Bool) : Bool :=
  commissionOrAuthorizedPerson && relevantToActOrBuildingQualificationRules

def constructionInspectionRecordingAuthorized
    (commissionOrAuthorizedPerson onConstructionSite : Bool) : Bool :=
  commissionOrAuthorizedPerson && onConstructionSite

def authorizedConstructionInspectorIdentificationRequired
    (authorizedPerson identificationRequested : Bool) : Bool :=
  authorizedPerson && identificationRequested

def constructionInspectionCooperationRequired (personInvolvedInConstructionWork : Bool) : Bool :=
  personInvolvedInConstructionWork

inductive ConstructionPublicContractReferenceDate where
  | tenderSubmissionAfterCallForTenders | awardWithoutCallForTenders
  deriving DecidableEq, Repr

/-- R-20, s. 7.3. Public-contract proof is an additional route for covered contracts. -/
def constructionQualificationProofRequestAuthorized
    (inExerciseOfSection7_1Powers personPerformsOrCausesConstructionWork : Bool) : Bool :=
  inExerciseOfSection7_1Powers && personPerformsOrCausesConstructionWork

def constructionQualificationProofSufficient
    (appropriateBuildingActLicence appropriateOwnCertificateOrExemptionIfApplicable
      allHiredOrAssignedPersonsAppropriatelyCertifiedExemptOrLicensed : Bool) : Bool :=
  appropriateBuildingActLicence && appropriateOwnCertificateOrExemptionIfApplicable &&
    allHiredOrAssignedPersonsAppropriatelyCertifiedExemptOrLicensed

def constructionPublicContractProofRequestAuthorized
    (eligibleConstructionProofRequest contractUnderC65_1Section3OrB1_1Section65_4 : Bool) : Bool :=
  eligibleConstructionProofRequest && contractUnderC65_1Section3OrB1_1Section65_4

def constructionPublicContractLicenceReferenceDate (callForTenders : Bool) :
    ConstructionPublicContractReferenceDate :=
  if callForTenders then .tenderSubmissionAfterCallForTenders else .awardWithoutCallForTenders

def constructionPublicContractProofSufficient
    (authorizationHeldIfRequired licenceUnrestrictedForPublicContractsAtReferenceDate : Bool) :
    Bool :=
  authorizationHeldIfRequired && licenceUnrestrictedForPublicContractsAtReferenceDate

def constructionQualificationProofRequestFormCompliant
    (requestInWriting complianceTimeLimitFixed : Bool) : Bool :=
  requestInWriting && complianceTimeLimitFixed

/-- R-20, s. 7.4. -/
def constructionProofRequestTriggersImmediateClientNotice (requestAddressedUnder7_3 : Bool) :
    Bool :=
  requestAddressedUnder7_3

def commissionMaySuspendConstructionForMissingProof
    (failedToComplyByDeadline informedInterestedPersonsCouldExpressViews : Bool) : Bool :=
  failedToComplyByDeadline && informedInterestedPersonsCouldExpressViews

def constructionSuspensionDecisionCommunicationCompliant
    (decisionWritten copiesSentToAllInterestedPersonsWhoExpressedViews
      copyPostedConspicuouslyAtWorkSite : Bool) : Bool :=
  decisionWritten && copiesSentToAllInterestedPersonsWhoExpressedViews &&
    copyPostedConspicuouslyAtWorkSite

/-- R-20, s. 7.4.1. -/
def constructionWorkContraryToSuspensionProhibited
    (performsOrCausesConstructionWork contraryToSection7_4Decision : Bool) : Bool :=
  performsOrCausesConstructionWork && contraryToSection7_4Decision

end QuebecLaw.ConstructionLabour
