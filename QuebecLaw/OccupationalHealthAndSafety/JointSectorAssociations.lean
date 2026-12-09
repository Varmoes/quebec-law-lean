namespace QuebecLaw.OccupationalHealthAndSafety

inductive JointSectorAgreementParties where
  | employersAndUnionAssociations
  | employerAndWorkerRepresentatives (noAssociationAgreement : Bool)
  | other

/-- Section 98. The classified parties represent the sectors proposed for coverage. -/
def jointSectorAssociationAgreementEffective
    (parties : JointSectorAgreementParties)
    (coveredSectorsBelongToParties regulatoryComponentsIncluded commissionApproved
      noSectorAlreadyCoveredByAnotherJointAssociation : Bool) : Bool :=
  coveredSectorsBelongToParties && regulatoryComponentsIncluded && commissionApproved &&
    noSectorAlreadyCoveredByAnotherJointAssociation && match parties with
    | .employersAndUnionAssociations => true
    | .employerAndWorkerRepresentatives noAgreement => noAgreement
    | .other => false

def jointSectorAssociationBoardMeetsSection98
    (jointBoard membershipIncludesEachCoveredSector : Bool) : Bool :=
  jointBoard && membershipIncludesEachCoveredSector

/-- Section 98.1. -/
def sectorAssociationMayAgreeToExchangeTrainingAndServices
    (counterpartiesAreSectorAssociations exchangeConcernsTrainingAndServices : Bool) : Bool :=
  counterpartiesAreSectorAssociations && exchangeConcernsTrainingAndServices

/-- Section 98.2. -/
def sectorAssociationActivityProgramMeetsSection98_2
    (compliesWithCommissionPriorities considersPreventionObjectives considersEachSectorsNeeds :
      Bool) : Bool :=
  compliesWithCommissionPriorities && considersPreventionObjectives && considersEachSectorsNeeds

/-- Section 99. The named employer association and representative associations under R-20
    conclude the agreement. The disagreement procedure is among the prescribed components. -/
def jointConstructionAssociationAgreementEffective
    (madeByStatutoryAssociations regulatoryComponentsIncluded includesDisagreementProcedure
      commissionApproved : Bool) : Bool :=
  madeByStatutoryAssociations && regulatoryComponentsIncluded && includesDisagreementProcedure &&
    commissionApproved

def jointConstructionBoardHasEqualRepresentation
    (statutoryEmployerRepresentatives statutoryRepresentativeAssociationRepresentatives : Nat) :
    Bool :=
  decide (0 < statutoryEmployerRepresentatives ∧
    statutoryEmployerRepresentatives = statutoryRepresentativeAssociationRepresentatives)

def commissionMustEstablishConstructionAssociationTermsAndComposition
    (noAgreementByStatutoryAssociations : Bool) : Bool :=
  noAgreementByStatutoryAssociations

/-- Section 99.1. -/
def sectorAssociationIsLegalPerson : Bool := true

/-- Section 100. -/
def commissionMustGrantAnnualSectorAssociationSubsidy
    (sectorAssociation regulatorySubsidyConditionsAndCriteriaMet : Bool) : Bool :=
  sectorAssociation && regulatorySubsidyConditionsAndCriteriaMet

def commissionMayRequireSectorAssociationSubsidyUseInformation
    (sectorAssociation informationNecessaryOnUseOfAmountsGranted : Bool) : Bool :=
  sectorAssociation && informationNecessaryOnUseOfAmountsGranted

def commissionMustFurnishSectorAssociationTechnicalAssistance : Bool := true

inductive SectorAssociationNoncomplianceMeasure where
  | revokeSection98Approval (section98ApprovalExists : Bool)
  | reduceSection100Subsidy (section100SubsidyGranted : Bool)

/-- Section 100.1. The sanction is discretionary after a failure of obligation. -/
def commissionMayTakeSectorAssociationNoncomplianceMeasure
    (measure : SectorAssociationNoncomplianceMeasure) (associationFailedObligation : Bool) :
    Bool :=
  associationFailedObligation && match measure with
    | .revokeSection98Approval applies | .reduceSection100Subsidy applies => applies

inductive SectorAssociationStatutoryService where
  | training | information | research | counselling

/-- Section 101. Core services serve employers and workers in the represented sector. -/
def sectorAssociationServiceWithinStatutoryObject
    (_service : SectorAssociationStatutoryService)
    (recipientIsEmployerOrWorkerInRepresentedSector : Bool) : Bool :=
  recipientIsEmployerOrWorkerInRepresentedSector

inductive SectorAssociationEnumeratedActivity where
  | helpFormAndOperateHealthSafetyAndJobSiteCommittees
  | developTrainingForCommitteesRepresentativesAndCoordinators
  | cooperateOnMemberEstablishmentPreventionProgramsOrActionPlans
  | recommendStandardsAndRegulations
  | cooperateOnHealthAndRiskStudies
  | cooperateOnInjuryPreventionWorkingCommittees
  | prepareEstablishmentPreventionGuides
  | adviseOnInspectorQualifications
  | adoptInternalBylaws
  | acquireOrLeaseNecessaryPropertyAndEquipment
  | arrangeUseOrExchangeOfPremisesEquipmentOrServices
  | formCommitteesAndDetermineFunctions
  | hireRequiredAdministrativeAndSkilledStaff
  | other

/-- Section 101. The list of activities is non-exhaustive. -/
def SectorAssociationEnumeratedActivity.listedInSection101 :
    SectorAssociationEnumeratedActivity → Bool
  | .other => false
  | _ => true

/-- Section 102. -/
def sectorAssociationReportingMeetsSection102
    (requiredInformationSent annualActivityReportSent compliesWithRegulations : Bool) : Bool :=
  requiredInformationSent && annualActivityReportSent && compliesWithRegulations

inductive SectorAssociationExcludedPower where
  | labourRelationsIntervention
  | labourRelationsConsultation
  | levyAssessments

/-- Section 103. -/
def sectorAssociationHoldsExcludedPower (_power : SectorAssociationExcludedPower) : Bool := false

inductive UnionOrEmployerAssociationSubsidyPurpose where
  | annualMemberHealthAndSafetyTrainingAndInformation
  | formingOrOperatingSectorAssociation
  | participatingInCommissionWork
  | other

/-- Sections 104–105. Both subsidies are discretionary. -/
def commissionMaySubsidizeUnionOrEmployersAssociation
    (purpose : UnionOrEmployerAssociationSubsidyPurpose)
    (recipientIsUnionOrEmployersAssociation : Bool) : Bool :=
  recipientIsUnionOrEmployersAssociation && match purpose with
    | .other => false
    | _ => true

/-- Section 106. The Commission may request the information at any time. -/
def commissionMayAskUnionOrEmployerAssociationHowSubsidyWasUsed
    (recipientIsUnionOrEmployersAssociation concernsAmountsGranted : Bool) : Bool :=
  recipientIsUnionOrEmployersAssociation && concernsAmountsGranted

end QuebecLaw.OccupationalHealthAndSafety
