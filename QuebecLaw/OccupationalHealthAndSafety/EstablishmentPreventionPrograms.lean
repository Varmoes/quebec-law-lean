namespace QuebecLaw.OccupationalHealthAndSafety

def section52RegisterComplies
    (prescribedCase drawnUp current satisfiesPrescribedContentsAndTransmission : Bool) : Bool :=
  !prescribedCase || (drawnUp && current && satisfiesPrescribedContentsAndTransmission)

def section53WorkPermitted
    (meetsApplicableAgeLimit withinApplicableDailyAndWeeklyMaximum
      requiredHealthExamCompleted requiredCertificateHeld : Bool) : Bool :=
  meetsApplicableAgeLimit && withinApplicableDailyAndWeeklyMaximum && requiredHealthExamCompleted &&
    requiredCertificateHeld

def section54ConstructionOrAlterationMayProceed
    (prescribedCase priorTimelyCompliantTransmissionToCommission architectOrEngineerAttested :
      Bool) : Bool :=
  !prescribedCase || (priorTimelyCompliantTransmissionToCommission && architectOrEngineerAttested)

def section54CopyTransmissionComplies
    (prescribedCase committeeExists sentToCommittee sentToRepresentative : Bool) : Bool :=
  !prescribedCase || (if committeeExists then sentToCommittee else sentToRepresentative)

inductive EstablishmentNotice where
  | opening
  | closing
  deriving DecidableEq

inductive Section55Text where
  | french
  | english

def section55NoticeRequired (version : Section55Text)
    (takesPossession leavesEstablishment closesEstablishment : Bool) : EstablishmentNotice → Bool
  | .opening => takesPossession
  | .closing =>
    match version with
    | .french => leavesEstablishment
    | .english => closesEstablishment

def section55NoticeComplies (required sentToCommissionWithinPrescribedTimeAndManner : Bool) :
    Bool :=
  !required || sentToCommissionWithinPrescribedTimeAndManner

def section56OwnerMeasuresRequired
    (buildingUsedByAtLeastOneEmployer areaOutsideEmployerAuthority : Bool) : Bool :=
  buildingUsedByAtLeastOneEmployer && areaOutsideEmployerAuthority

def section57RegulatedLivingConditionsRequired (remoteEstablishmentOrConstructionSite : Bool) :
    Bool :=
  remoteEstablishmentOrConstructionSite

def section58WorkerCount (workersApartFromLentOrHired lentOrHiredWorkers : Nat) : Nat :=
  workersApartFromLentOrHired + lentOrHiredWorkers

def section58EstablishmentProgramRequired
    (reachedTwentyWorkersDuringYear regulationRequires commissionRequires : Bool) : Bool :=
  reachedTwentyWorkersDuringYear || regulationRequires || commissionRequires

def section58MeetsWorkforceThreshold (workerCount : Nat) : Bool :=
  decide (20 ≤ workerCount)

def section58MaintenanceRequiredThroughDecember31OfYear (fellBelowTwentyDuringYear : Bool)
    (yearOfFall : Nat) : Option Nat :=
  if fellBelowTwentyDuringYear then some (yearOfFall + 1) else none

def section58CommissionMayRequireProgram (considersAdvisableForWorkerProtection : Bool) : Bool :=
  considersAdvisableForWorkerProtection

def section58PreparationImplementationAndUpdatesComply
    (programRequired prepared implemented updated withinPrescribedMannerAndTime
      compliedWithAnyCommissionDeadline : Bool) : Bool :=
  !programRequired || (prepared && implemented && updated && withinPrescribedMannerAndTime &&
    compliedWithAnyCommissionDeadline)

structure MultiEstablishmentPreventionFacts where
  employingWorkersAtMoreThanOneEstablishment : Bool
  selectedEstablishmentActivitiesOfSameNature : Bool
  comparableFunctionsConditionsAndCommissionGuideConsidered : Bool
  coversApplicableEstablishmentsWithFewerThanTwentyWorkers : Bool
  functionsUnder78And90CanBeExercisedAdequately : Bool
  allActivitiesInCoveredEstablishmentsConsidered : Bool
  durationYears : Nat

def section58_1SharedProgramPermitted (facts : MultiEstablishmentPreventionFacts) : Bool :=
  facts.employingWorkersAtMoreThanOneEstablishment && facts.selectedEstablishmentActivitiesOfSameNature &&
    facts.comparableFunctionsConditionsAndCommissionGuideConsidered &&
    facts.coversApplicableEstablishmentsWithFewerThanTwentyWorkers &&
    facts.functionsUnder78And90CanBeExercisedAdequately &&
    facts.allActivitiesInCoveredEstablishmentsConsidered && decide (3 ≤ facts.durationYears)

def section58_1EstablishmentProgramsRequiredPromptly (ceasedSharedProgram : Bool) : Bool :=
  ceasedSharedProgram

def section58_1CommissionMayRequireDesignatedEstablishmentPrograms
    (considersAdvisableForWorkerProtection : Bool) : Bool :=
  considersAdvisableForWorkerProtection

/-- Risk-classification and planning obligations shared across the two statutory instruments. -/
structure CoreEstablishmentPreventionContents where
  sourceEliminationObjective : Bool
  applicableSection107ProgramsAndRegulationsConsidered : Bool
  identifiesApplicableRisksIncludingPsychosocialSexualViolenceAndRisksToWorkersAtMost16 : Bool
  measuresPrioritiesHierarchyAndSchedules : Bool
  supervisionAndMaintenance : Bool
  appropriateCompliantIndividualProtection : Bool
  healthAndSafetyTrainingAndInformation : Bool
  section81_19HarassmentPolicy : Bool

def CoreEstablishmentPreventionContents.complies (contents : CoreEstablishmentPreventionContents) :
    Bool :=
  contents.sourceEliminationObjective && contents.applicableSection107ProgramsAndRegulationsConsidered &&
    contents.identifiesApplicableRisksIncludingPsychosocialSexualViolenceAndRisksToWorkersAtMost16 &&
    contents.measuresPrioritiesHierarchyAndSchedules && contents.supervisionAndMaintenance &&
    contents.appropriateCompliantIndividualProtection && contents.healthAndSafetyTrainingAndInformation &&
    contents.section81_19HarassmentPolicy

structure EstablishmentPreventionProgramContents where
  core : CoreEstablishmentPreventionContents
  applicableCommitteeRecommendationsConsidered : Bool
  analyzesIdentifiedRisks : Bool
  evaluatesAndFollowsUpMeasures : Bool
  statesRequiredPreEmploymentAndEmploymentExams : Bool
  establishesAndUpdatesDangerousSubstanceAndContaminantList : Bool
  adequateFirstAid : Bool
  committeeDeterminedProtectionAndTrainingIfAny : Bool

def section59ProgramContentsComply (contents : EstablishmentPreventionProgramContents) : Bool :=
  contents.core.complies && contents.applicableCommitteeRecommendationsConsidered &&
    contents.analyzesIdentifiedRisks && contents.evaluatesAndFollowsUpMeasures &&
    contents.statesRequiredPreEmploymentAndEmploymentExams &&
    contents.establishesAndUpdatesDangerousSubstanceAndContaminantList && contents.adequateFirstAid &&
    contents.committeeDeterminedProtectionAndTrainingIfAny

def section60CommitteeTransmissionComplies
    (committeeExists sentProgramAndAllUpdates : Bool) : Bool :=
  !committeeExists || sentProgramAndAllUpdates

def section60CommissionReportDueAtAnniversary (yearsSinceImplementation : Nat) : Bool :=
  decide (0 < yearsSinceImplementation ∧ yearsSinceImplementation % 3 = 0)

def section60CommissionReportComplies
    (reportDue sentOnPrescribedForm statesPriorities progress followUp : Bool) : Bool :=
  !reportDue || (sentOnPrescribedForm && statesPriorities && progress && followUp)

inductive PreventionProgramOrder where
  | transmitToCommission
  | amendContents

def section61CommissionMayOrder (_order : PreventionProgramOrder) : Bool :=
  true

def section61AmendedProgramTransmissionComplies
    (sentToCommittee sentToCertifiedAssociation sentToRepresentative : Bool) : Bool :=
  sentToCommittee && sentToCertifiedAssociation && sentToRepresentative

def section61_1EstablishmentActionPlanRequired (preventionProgramRequired : Bool) : Bool :=
  !preventionProgramRequired

def section61_1ActionPlanCompliance
    (required specificToEstablishment prepared implemented updated withinPrescribedMannerAndTime :
      Bool) : Bool :=
  !required || (specificToEstablishment && prepared && implemented && updated &&
    withinPrescribedMannerAndTime)

def section61_2HealthComponentsRequired (applicableSection107ProgramExists : Bool) : Bool :=
  applicableSection107ProgramExists

/-- The core inputs reflect the obligation's scope after applying the health-components rule. -/
def section61_2ActionPlanContentsComply (core : CoreEstablishmentPreventionContents)
    (applicableSection107ProgramExists includesRequiredHealthComponents : Bool) : Bool :=
  core.complies && (!applicableSection107ProgramExists || includesRequiredHealthComponents)

end QuebecLaw.OccupationalHealthAndSafety
