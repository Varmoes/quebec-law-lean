namespace QuebecLaw.OccupationalHealthAndSafety

structure WorkerSafetyDuties where
  familiarWithApplicableProgramOrPlan : Bool
  takesMeasuresForOwnProtection : Bool
  avoidsEndangeringOthersNearby : Bool
  undergoesRequiredMedicalExams : Bool
  participatesInRiskIdentificationAndElimination : Bool
  cooperatesWithApplicableCommitteesAndOfficials : Bool

def section49DutiesMet (facts : WorkerSafetyDuties) : Bool :=
  facts.familiarWithApplicableProgramOrPlan && facts.takesMeasuresForOwnProtection &&
    facts.avoidsEndangeringOthersNearby && facts.undergoesRequiredMedicalExams &&
    facts.participatesInRiskIdentificationAndElimination &&
    facts.cooperatesWithApplicableCommitteesAndOfficials

structure WorkerConditionFacts where
  conditionRisksHealthSafetyOrWellBeing : Bool
  atConstructionSite : Bool
  impairedByAlcoholDrugOrSimilarSubstance : Bool

def section49_1WorkProhibited (facts : WorkerConditionFacts) : Bool :=
  facts.conditionRisksHealthSafetyOrWellBeing ||
    (facts.atConstructionSite && facts.impairedByAlcoholDrugOrSimilarSubstance)

inductive EmployerSafetyService where
  | training
  | information
  | counselling
  deriving DecidableEq, Repr

def section50EnumeratedServices : List EmployerSafetyService :=
  [.training, .information, .counselling]

/-- Each named constructor corresponds to a subject in section 51, first paragraph. -/
inductive EmployerSafetyRequirement where
  | safePremises
  | designateAndPostResponsiblePersonnel
  | safeWorkOrganizationAndTechniques
  | workplaceMaintenanceAndSanitation
  | identifyControlAndEliminateRisks
  | prescribedFireSafety
  | safeAndMaintainedEquipment
  | safeContaminantAndSubstanceUse
  | workerRiskInformationTrainingAndSupervision
  | postAndMakeOccupationalHealthInformationAvailable
  | freeProtectiveEquipmentAndUse
  | allowRequiredMedicalExams
  | discloseDangerousMaterialsAndContaminants
  | cooperateAndProvideNecessaryInformation
  | supportHealthAndSafetyCommittee
  | protectAgainstWorkplaceViolence
  deriving DecidableEq, Repr

inductive WorkplaceViolenceKind where
  | spousalOrFamily
  | sexual
  | otherPhysicalOrPsychological
  deriving DecidableEq, Repr

def section51ViolenceProtectionRequired
    (kind : WorkplaceViolenceKind) (exposedAtWork employerKnowsOrOughtToKnow : Bool) : Bool :=
  exposedAtWork && (kind != .spousalOrFamily || employerKnowsOrOughtToKnow)

def section51_1EmployerDutiesExtend
    (personIsEmployer usesWorkersServicesForOwnEstablishment : Bool) : Bool :=
  !personIsEmployer && usesWorkersServicesForOwnEstablishment

def section51_1_1LimitationOrTransferClauseIneffective
    (coveredStatutoryDuties limitsOrTransfersDuties : Bool) : Bool :=
  coveredStatutoryDuties && limitsOrTransfersDuties

def section51_2EmployerMustPreventWork (facts : WorkerConditionFacts) : Bool :=
  section49_1WorkProhibited facts

end QuebecLaw.OccupationalHealthAndSafety
