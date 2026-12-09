namespace QuebecLaw.OccupationalHealthAndSafety

def section207MeetingIntervalComplies (customIntervalUnderRegulations : Option Nat)
    (daysBetweenMeetings : Nat) : Bool :=
  decide (daysBetweenMeetings ≤ customIntervalUnderRegulations.getD 14)

inductive JobSiteCommitteeCoordinator where
  | healthAndSafetyCoordinator
  | anotherMemberDesignatedByPrincipalContractor

def section207CommitteeCoordinatorQualifies (_coordinator : JobSiteCommitteeCoordinator) : Bool :=
  true

def section207MeetingHoursComply
    (duringRegularWorkingHours committeeDecidedOtherwise : Bool) : Bool :=
  duringRegularWorkingHours || committeeDecidedOtherwise

def section207RegulatoryRulesApply (committeeEstablishedOwnRules : Bool) : Bool :=
  !committeeEstablishedOwnRules

inductive ConstructionTrainingRole where
  | jobSiteCommitteeMember
  | healthAndSafetyRepresentative
  | healthAndSafetyCoordinator

/-- Sections 207.1, 211 and 215.3 impose the regulated training requirement. -/
def constructionTrainingRequired (_role : ConstructionTrainingRole)
    (programContentAndDurationDeterminedByRegulation : Bool) : Bool :=
  programContentAndDurationDeterminedByRegulation

def constructionTrainingTimeOffWithoutLossOfPay (_role : ConstructionTrainingRole)
    (timeNecessaryToAttendRequiredTraining : Bool) : Bool :=
  timeNecessaryToAttendRequiredTraining

inductive ConstructionTrainingExpense where
  | registration
  | travel
  | accommodation

def constructionTrainingExpenseBorneByCommission (_role : ConstructionTrainingRole)
    (_expense : ConstructionTrainingExpense) (regulatoryRequirementsSatisfied : Bool) : Bool :=
  regulatoryRequirementsSatisfied

inductive JobSiteCommitteeProtectedMember where
  | healthAndSafetyRepresentative
  | representativeOfRepresentativeAssociation

def section208AdaptedProvisionApplies (_member : JobSiteCommitteeProtectedMember)
    (sitsOnJobSiteCommittee : Bool) (sectionNumber : Nat) : Bool :=
  sitsOnJobSiteCommittee && decide (sectionNumber = 76 ∨ sectionNumber = 77 ∨ sectionNumber = 81)

def section209RepresentativeRequiredAtStart (foreseenSimultaneousConstructionWorkers : Nat) :
    Bool :=
  decide (10 ≤ foreseenSimultaneousConstructionWorkers)

def section209WorkerDesignationRequirements
    (workBeginning : Bool) (numberDesignated workerVotes workersPresent : Nat) : Bool :=
  workBeginning && decide (0 < numberDesignated ∧ workerVotes ≤ workersPresent ∧
    workersPresent < 2 * workerVotes)

def section209AssociationDesignationFallback
    (workerMajorityDesignationFailed associationHasMostAffiliatedWorkersPresent : Bool) : Bool :=
  workerMajorityDesignationFailed && associationHasMostAffiliatedWorkersPresent

inductive ConstructionRepresentativeFunction where
  | inspectWorkplaces
  | receiveAccidentNoticesAndInvestigateActualOrPotentialAccidents
  | identifyPotentialDangers
  | makeRecommendationsIncludingPsychosocialRisks
  | assistWorkersInExercisingRights
  | accompanyInspector
  | interveneInWorkRefusal
  | submitComplaintsToCommission
  deriving DecidableEq

def section210RepresentativeFunctionRecognized (_function : ConstructionRepresentativeFunction) :
    Bool := true

def section210RecommendationRecipientsComply
    (jobSiteCommitteeExists committeeReceived workersOrRepresentativeAssociationReceived
      employerReceived coordinatorOrPrincipalContractorReceived : Bool) : Bool :=
  if jobSiteCommitteeExists then committeeReceived
  else workersOrRepresentativeAssociationReceived && employerReceived &&
    coordinatorOrPrincipalContractorReceived

inductive ConstructionRepresentativeTimeOffBasis where
  | timeAsNecessary
  | categorySpecificRegulatedTime
  deriving DecidableEq

def section212TimeOffBasis : ConstructionRepresentativeFunction → ConstructionRepresentativeTimeOffBasis
  | .receiveAccidentNoticesAndInvestigateActualOrPotentialAccidents
  | .accompanyInspector | .interveneInWorkRefusal => .timeAsNecessary
  | _ => .categorySpecificRegulatedTime

def constructionStaffingBaseCostThresholdDollars : Nat := 12000000

/-- Shared threshold in sections 212.1 and 215.1. The applicable dollar
threshold must account for the statutory five-year revalorization. -/
def constructionFullTimeStaffingRequired (foreseenSimultaneousWorkers foreseenTotalCostDollars
    applicableCostThresholdDollars : Nat) : Bool :=
  decide (100 ≤ foreseenSimultaneousWorkers ∨ applicableCostThresholdDollars < foreseenTotalCostDollars)

def section212_1FullTimeRepresentativesDesignated
    (designatedByAllRepresentativeAssociations assignedFullTime : Bool)
    (count regulatoryMinimum : Nat) : Bool :=
  designatedByAllRepresentativeAssociations && assignedFullTime &&
    decide (0 < count ∧ regulatoryMinimum ≤ count)

def section212_1CostBorneByPrincipalContractor (costOfSection210Function : Bool) : Bool :=
  costOfSection210Function

def constructionStaffingThresholdRevalorizationComplies
    (januaryFirstOfFiveYearRevalorizationCycle methodUnderSections119Through123OfInjuryAct : Bool) :
    Bool :=
  januaryFirstOfFiveYearRevalorizationCycle && methodUnderSections119Through123OfInjuryAct

def section213AdaptedProvisionApplies (personIsRepresentative : Bool) (sectionNumber : Nat) : Bool :=
  personIsRepresentative && decide (sectionNumber = 93 ∨ sectionNumber = 94 ∨ sectionNumber = 97)

def section214RepresentativeDeemedAtWork (exercisingRepresentativeFunctions : Bool) : Bool :=
  exercisingRepresentativeFunctions

def section215ConstructionIndustryActSection26Applies (personIsRepresentative : Bool) : Bool :=
  personIsRepresentative

def section215_1CoordinatorDesignationComplies
    (principalContractorDesignatedAtStart assignedFullTime
      managerialStaffUnderPrincipalContractorResponsibility : Bool)
    (count regulatoryMinimum : Nat) : Bool :=
  principalContractorDesignatedAtStart && assignedFullTime &&
    managerialStaffUnderPrincipalContractorResponsibility &&
    decide (0 < count ∧ regulatoryMinimum ≤ count)

inductive ConstructionCoordinatorFunction where
  | helpPrepareAndUpdatePreventionProgram
  | overseeMechanismsForCoordinatingSimultaneousEmployers
  | identifyPotentialDangers
  | inspectWorkplaces
  | ensureWorkersKnowTheirWorkRisks
  | receiveAccidentNoticesAndInvestigateActualOrPotentialAccidents
  | accompanyInspector

def section215_2CoordinatorFunctionRecognized (_function : ConstructionCoordinatorFunction) :
    Bool := true

def section216InspectionDutiesComply (performedUnderRegulatedTermsAndConditions : Bool) :
    Bool :=
  performedUnderRegulatedTermsAndConditions

def section216FullTimeInspectorCoverageComplies (numberOfFullTimeInspectors
    regulatoryMinimumForSiteCategory : Nat) : Bool :=
  decide (regulatoryMinimumForSiteCategory ≤ numberOfFullTimeInspectors)

def section217InspectorMustOrderCorrectiveMeasures
    (inspectorFoundSiteOrEquipmentNoncompliance resultingDangerToConstructionWorker : Bool) : Bool :=
  inspectorFoundSiteOrEquipmentNoncompliance && resultingDangerToConstructionWorker

inductive ConstructionInspectionStoppage where
  | designatedDeviceOrMachine
  | allWork

def section218InspectorMayOrderStoppage (_scope : ConstructionInspectionStoppage)
    (qualifyingNoncomplianceAndDanger : Bool) : Bool :=
  qualifyingNoncomplianceAndDanger

def section218InspectorOrderExecutory (inspectorIssuedStoppageOrder : Bool) : Bool :=
  inspectorIssuedStoppageOrder

def section219InspectorMayAuthorizeResumption (correctedToInspectorsSatisfaction : Bool) : Bool :=
  correctedToInspectorsSatisfaction

def section220OpeningNoticeRequirementMet
    (apparentlyMajorSiteUnderRegulations commissionNotifiedInWriting : Bool)
    (noticeLeadDays : Nat) : Bool :=
  !apparentlyMajorSiteUnderRegulations ||
    (commissionNotifiedInWriting && decide (180 ≤ noticeLeadDays))

def section220CommissionMeetingRequired (informedOfQualifyingOpening : Bool) : Bool :=
  informedOfQualifyingOpening

def section220CommissionMeetingComplies
    (convenedAndMetPrincipalContractor convenedAndMetEachRepresentativeAssociation : Bool) : Bool :=
  convenedAndMetPrincipalContractor && convenedAndMetEachRepresentativeAssociation

def section220PrincipalContractorMustFurnishInformation
    (commissionRequestedInformationOnIntendedSite : Bool) : Bool :=
  commissionRequestedInformationOnIntendedSite

inductive MajorConstructionSiteHealthAndSafetyRole where
  | principalContractor
  | employers
  | representativeAssociations
  | jobSiteCommittee
  | coordinator
  | representative
  | constructionWorkers

def section221ProvisionsMustDetermineRole (_role : MajorConstructionSiteHealthAndSafetyRole)
    (commissionAdoptsProvisionsForWorkOnCoveredSite : Bool) : Bool :=
  commissionAdoptsProvisionsForWorkOnCoveredSite

def section222CommunicationComplies
    (commissionCommunicatedApplicableContent principalContractorReceived
      representativeAssociationsReceived : Bool) : Bool :=
  commissionCommunicatedApplicableContent && principalContractorReceived &&
    representativeAssociationsReceived

end QuebecLaw.OccupationalHealthAndSafety
